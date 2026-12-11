comment on view public.sale_item_pnl is
  'Kalem-başı K/Z: gelir (vergi hariç) − iade − Etsy ücreti − etiketler − COGS (altın+gümüş+işçilik+taş+paketleme−geri kazanım). net_profit_cents reklam ÖNCESİ; ads_alloc_cents = ayın reklam havuzundan brüt gelir payı; net_profit_after_ads_cents reklam sonrası.';
grant select on public.sale_item_pnl to authenticated, service_role;

-- ── 9) Aylık reklam özeti: havuz, dağıtılan, dağıtılamayan ────────────────
create or replace view public.ads_month_summary
with (security_invoker = on) as
select
  p.org_id,
  p.currency,
  p.month,
  p.pool_cents,
  p.etsy_ads_cents,
  p.manual_cents,
  coalesce(a.allocated_cents, 0)::bigint                  as allocated_cents,
  (p.pool_cents - coalesce(a.allocated_cents, 0))::bigint as unallocated_cents,
  coalesce(a.items, 0)::bigint                            as items,
  (p.month = date_trunc('month', now() at time zone 'America/New_York')::date) as provisional
from public.ads_month_pool p
left join (
  select
    org_id,
    currency,
    date_trunc('month', order_date at time zone 'America/New_York')::date as month,
    sum(ads_alloc_cents)::bigint as allocated_cents,
    count(*) filter (where status <> 'cancelled' and gross_revenue_cents > 0) as items
  from public.sale_item_pnl
  group by 1, 2, 3
) a on a.org_id = p.org_id and a.currency = p.currency and a.month = p.month;

comment on view public.ads_month_summary is
  'Ay başına reklam: havuz, satışlara dağıtılan, dağıtılamayan (o ay satış yoksa). provisional = içinde bulunulan ay (harcama sürüyor).';
grant select on public.ads_month_summary to authenticated, service_role;

-- ── 10) sale_item_ops: K/Z + üretim + grup (1:1, yayılma yok) ─────────────
-- Etkin aşama: elle seçilen; ancak Etsy kargolandı/iptal diyorsa ve elle
-- aşama hâlâ açık türdeyse (todo/doing) Etsy'nin durumu geçerli olur
-- (stage_auto = true). Elle aşama yoksa durumdan türetilir.
-- Etkin grup: kalem grubu → ürün grubu → anahtar kelime → yedek grup.
create or replace view public.sale_item_ops
with (security_invoker = on) as
select
  pnl.*,
  s.source                as sale_source,
  s.message_from_buyer,
  si.expected_ship_date,
  p.image_url,
  sp.producer_id,
  pr.name                 as producer_name,
  sp.shipper_id,
  shp.name                as shipper_name,
  sp.note                 as production_note,
  sp.updated_at           as production_updated_at,
  st.id                   as stage_id,
  st.label                as stage_label,
  coalesce(st.kind, ek.kind) as stage_kind,
  st.color                as stage_color,
  st.sort_order           as stage_sort,
  (hs.id is null or (ek.kind in ('done', 'cancelled') and hs.kind in ('todo', 'doing'))) as stage_auto,
  g.id                    as group_id,
  g.name                  as group_name,
  g.color                 as group_color,
  (si.group_id is not null or p.group_id is not null) as group_manual,
  coalesce(sp.due_date, si.expected_ship_date) as due_date,
  (coalesce(st.kind, ek.kind) in ('todo', 'doing')
     and coalesce(sp.due_date, si.expected_ship_date)
         < (now() at time zone 'America/New_York')::date) as is_late
from public.sale_item_pnl pnl
join public.sale_items si on si.id = pnl.sale_item_id
join public.sales s on s.id = pnl.sale_id
left join public.products p on p.id = pnl.product_id
left join public.sale_item_production sp on sp.sale_item_id = pnl.sale_item_id
left join public.production_stages hs on hs.id = sp.stage_id
left join public.producers pr on pr.id = sp.producer_id
left join public.producers shp on shp.id = sp.shipper_id
cross join lateral (
  select case
    when pnl.status in ('cancelled', 'refunded') then 'cancelled'
    when pnl.shipped_at is not null or pnl.status in ('shipped', 'completed') then 'done'
    else 'todo'
  end as kind
) ek
left join lateral (
  select ps.id
  from public.production_stages ps
  where ps.org_id = pnl.org_id and ps.kind = ek.kind
  order by ps.sort_order, ps.created_at
  limit 1
) ds on true
left join public.production_stages st
  on st.id = case
    when hs.id is not null
     and not (ek.kind in ('done', 'cancelled') and hs.kind in ('todo', 'doing'))
      then hs.id
    else ds.id
  end
left join lateral (
  select pg.id
  from public.product_groups pg
  where pg.org_id = pnl.org_id
    and not pg.is_fallback
    and exists (
      select 1 from unnest(pg.include_keywords) k
      where length(trim(k)) > 0
        and (' ' || lower(coalesce(p.title, '') || ' ' || coalesce(pnl.title, '') || ' '
              || coalesce(pnl.sku, '') || ' ' || coalesce(array_to_string(p.materials, ' '), '')))
            like '%' || lower(k) || '%'
    )
    and not exists (
      select 1 from unnest(pg.exclude_keywords) k
      where length(trim(k)) > 0
        and (' ' || lower(coalesce(p.title, '') || ' ' || coalesce(pnl.title, '') || ' '
              || coalesce(pnl.sku, '') || ' ' || coalesce(array_to_string(p.materials, ' '), '')))
            like '%' || lower(k) || '%'
    )
  order by pg.sort_order, pg.created_at
  limit 1
) gm on true
left join lateral (
  select pg.id from public.product_groups pg
  where pg.org_id = pnl.org_id and pg.is_fallback
  limit 1
) fb on true
left join public.product_groups g
  on g.id = coalesce(si.group_id, p.group_id, gm.id, fb.id);

comment on view public.sale_item_ops is
  'Sipariş takibi: sale_item_pnl + üretim aşaması/üretici + ürün grubu. Tüm birleşimler birincil anahtar üzerinden (satır sayısı sale_item_pnl ile aynı).';
grant select on public.sale_item_ops to authenticated, service_role;

-- ── 11) Varsayılan aşamalar ve gruplar ────────────────────────────────────
create or replace function public.ensure_production_defaults(p_org uuid)
returns void
language plpgsql
security invoker
set search_path = public
as $$
begin
  if not exists (select 1 from public.production_stages where org_id = p_org) then
    insert into public.production_stages (org_id, key, label, kind, sort_order, color) values
      (p_org, 'yeni',       'Yeni',          'todo',      10, 'neon'),
      (p_org, 'uretimde',   'Üretimde',      'doing',     20, 'blue'),
      (p_org, 'hazir',      'Hazır',         'doing',     30, 'blue'),
      (p_org, 'beklemede',  'Beklemede',     'doing',     40, 'clay'),
      (p_org, 'kargolandi', 'Kargolandı',    'done',      50, 'ink'),
      (p_org, 'teslim',     'Teslim edildi', 'done',      60, 'ink'),
      (p_org, 'iptal',      'İptal',         'cancelled', 70, 'mute');
  end if;
  if not exists (select 1 from public.product_groups where org_id = p_org) then
    insert into public.product_groups
      (org_id, name, color, include_keywords, exclude_keywords, is_fallback, sort_order) values
      (p_org, 'Altın', 'neon',
        array['10k', '14k', '18k', '22k', '24k', 'solid gold', 'real gold', ' gold'],
        array['plated', 'filled', 'vermeil', 'sterling', '925', 'silver'], false, 10),
      (p_org, 'Gümüş', 'blue',
        array['sterling', '925', 'silver'], array[]::text[], false, 20),
      (p_org, 'Diğer', 'mute', array[]::text[], array[]::text[], true, 90);
  end if;
end $$;

revoke all on function public.ensure_production_defaults(uuid) from public, anon;
grant execute on function public.ensure_production_defaults(uuid) to authenticated, service_role;

do $$
declare o record;
begin
  for o in select id from public.organizations loop
    perform public.ensure_production_defaults(o.id);
  end loop;
end $$;

-- ── 12) Toplu üretim güncellemesi ─────────────────────────────────────────
-- p_patch anahtarları: stage_id, producer_id, shipper_id, due_date, note.
-- Anahtar VARSA yazılır (boş metin = temizle); yoksa alana dokunulmaz.
create or replace function public.set_item_production(p_ids uuid[], p_patch jsonb)
returns integer
language plpgsql
security invoker
set search_path = public
as $$
declare
  v_org uuid := public.current_org_id();
  v_stage uuid := nullif(p_patch->>'stage_id', '')::uuid;
  v_producer uuid := nullif(p_patch->>'producer_id', '')::uuid;
  v_shipper uuid := nullif(p_patch->>'shipper_id', '')::uuid;
  v_due date := nullif(p_patch->>'due_date', '')::date;
  v_note text := nullif(trim(p_patch->>'note'), '');
  v_old public.sale_item_production%rowtype;
  r record;
  n integer := 0;
begin
  if v_org is null then
    raise exception 'Organizasyon bulunamadı.';
  end if;
  if v_stage is not null and not exists (
    select 1 from public.production_stages where id = v_stage and org_id = v_org
  ) then
    raise exception 'Aşama bu mağazaya ait değil.';
  end if;
  if v_producer is not null and not exists (
    select 1 from public.producers where id = v_producer and org_id = v_org
  ) then
    raise exception 'Üretici bu mağazaya ait değil.';
  end if;
  if v_shipper is not null and not exists (
    select 1 from public.producers where id = v_shipper and org_id = v_org
  ) then
    raise exception 'Gönderici bu mağazaya ait değil.';
  end if;

  for r in
    select si.id from public.sale_items si
    where si.id = any(p_ids) and si.org_id = v_org
  loop
    select * into v_old from public.sale_item_production where sale_item_id = r.id;

    insert into public.sale_item_production as t
      (sale_item_id, org_id, stage_id, producer_id, shipper_id, due_date, note, updated_by)
    values (r.id, v_org,
      case when p_patch ? 'stage_id' then v_stage end,
      case when p_patch ? 'producer_id' then v_producer end,
      case when p_patch ? 'shipper_id' then v_shipper end,
      case when p_patch ? 'due_date' then v_due end,
      case when p_patch ? 'note' then v_note end,
      auth.uid())
    on conflict (sale_item_id) do update set
      stage_id    = case when p_patch ? 'stage_id' then excluded.stage_id else t.stage_id end,
      producer_id = case when p_patch ? 'producer_id' then excluded.producer_id else t.producer_id end,
      shipper_id  = case when p_patch ? 'shipper_id' then excluded.shipper_id else t.shipper_id end,
      due_date    = case when p_patch ? 'due_date' then excluded.due_date else t.due_date end,
      note        = case when p_patch ? 'note' then excluded.note else t.note end,
      updated_by  = auth.uid(),
      updated_at  = now();

    if (p_patch ? 'stage_id' and v_stage is distinct from v_old.stage_id)
       or (p_patch ? 'producer_id' and v_producer is distinct from v_old.producer_id) then
      insert into public.sale_item_stage_events
        (org_id, sale_item_id, from_stage_id, to_stage_id, from_producer_id, to_producer_id, changed_by)
      values (v_org, r.id,
        v_old.stage_id,
        case when p_patch ? 'stage_id' then v_stage else v_old.stage_id end,
        v_old.producer_id,
        case when p_patch ? 'producer_id' then v_producer else v_old.producer_id end,
        auth.uid());
    end if;
    n := n + 1;
  end loop;
  return n;
end $$;

revoke all on function public.set_item_production(uuid[], jsonb) from public, anon;
grant execute on function public.set_item_production(uuid[], jsonb) to authenticated, service_role;

-- ── 13) Kontrol döngüleri: reklam mutabakatı + geciken siparişler ─────────
-- accounting_checks ile aynı satır biçimi; Uyarı Merkezi ikisini birlikte okur.
create or replace function public.ops_checks(p_org uuid)
returns table (
  check_key text,
  severity text,
  ok boolean,
  title text,
  hint text,
  count_n bigint,
  amount_cents bigint,
  currency text,
  href text,
  action_label text,
  detail jsonb
)
language sql
stable
security invoker
set search_path = public
as $$
  with
  cur as (
    select coalesce(
      (select o.default_currency from public.organizations o where o.id = p_org), 'USD'
    ) as currency
  ),
  ads as (
    select * from public.ads_month_summary where org_id = p_org
  ),
  tie as (
    -- Satışı olan ayda dağıtılan toplam havuza cent cent eşit olmalı.
    select count(*) as n, coalesce(sum(abs(unallocated_cents)), 0) as amt,
           jsonb_agg(to_char(month, 'YYYY-MM') order by month) as months
    from ads where items > 0 and unallocated_cents <> 0
  ),
  orphan as (
    -- Reklam harcanmış ama o ay satış yok: tutar hiçbir satışa yazılamadı.
    select count(*) as n, coalesce(sum(unallocated_cents), 0) as amt,
           jsonb_agg(to_char(month, 'YYYY-MM') order by month) as months
    from ads where items = 0 and pool_cents > 0 and not provisional
  ),
  late as (
    select count(*) as n, coalesce(sum(net_revenue_cents), 0) as amt,
           min(due_date) as oldest
    from public.sale_item_ops where org_id = p_org and is_late
  )
  select 'ads_alloc_tieout', 'kritik', tie.n = 0,
    'Reklam paylaştırması havuzla tutmuyor',
    'Bu aylarda satışlara dağıtılan reklam toplamı ayın reklam havuzuna eşit değil: '
      || coalesce(tie.months::text, '[]') || '. Kalem kârları reklam tarafında güvenilmez; görünümü kontrol edin.',
    tie.n, tie.amt, (select currency from cur), '/satislar/maliyet', 'Satış ve maliyeti aç',
    jsonb_build_object('months', coalesce(tie.months, '[]'::jsonb))
  from tie
  union all
  select 'ads_unallocated', 'bilgi', orphan.n = 0,
    'Satışsız ayda reklam harcaması',
    'Bu aylarda reklam harcandı ama satış yok, tutar hiçbir satışa yazılamadı: '
      || coalesce(orphan.months::text, '[]') || '. İşletme kârında gider olarak durur.',
    orphan.n, orphan.amt, (select currency from cur), '/maliyetler', 'Reklam giderini gör',
    jsonb_build_object('months', coalesce(orphan.months, '[]'::jsonb))
  from orphan
  union all
  select 'orders_late', 'onemli', late.n = 0,
    'Kargo tarihi geçmiş sipariş kalemi',
    late.n || ' kalemin kargo tarihi geçti ve hâlâ açık (en eskisi '
      || coalesce(to_char(late.oldest, 'DD.MM.YYYY'), '?')
      || '). Geciken sipariş iptal ve kötü yorum riskidir; üreticiyle durumu netleştirin.',
    late.n, late.amt, (select currency from cur), '/siparisler?flag=gec', 'Geciken siparişleri aç',
    jsonb_build_object('oldest_due', late.oldest)
  from late;
$$;

revoke all on function public.ops_checks(uuid) from public, anon;
grant execute on function public.ops_checks(uuid) to authenticated, service_role;
