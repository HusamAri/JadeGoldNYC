-- 0205: Sipariş takibi (üretim aşaması + üretici), ürün grupları (altın/gümüş),
--       kalem başına gümüş maliyeti ve aylık reklamın satışlara paylaştırılması
-- ---------------------------------------------------------------------------
-- Sahip talebi (2026-12-11): satılan her kalem üretim sürecinde izlensin,
-- üreticiye atansın, mağaza içinde gruplara (altın, gümüş) göre süzülsün;
-- her satışa altın, gümüş, işçilik vb. maliyet girilebilsin; aylık reklam
-- harcaması o ayın satışlarına maliyet olarak bölünsün (gelir payıyla).
--
-- Kurallar (docs/siparis-takibi.md):
--  * Para YALNIZ görünümde hesaplanır. `sale_item_pnl` aynı kolonlarla yerinde
--    değiştirilir, yeni kolonlar sona eklenir. `net_profit_cents` anlamını
--    korur (reklam ÖNCESİ); reklam sonrası `net_profit_after_ads_cents`.
--  * Reklam paylaştırması TÜRETİLİR, costs'a satır yazılmaz: aylık "reklam"
--    satırları ve İşletme Kârı RPC'si aynen çalışır, çift sayım olmaz.
--    Havuz = Etsy Ads (ledger prolist + prolist_refund) + elle girilen aylık
--    reklam (kategori reklam, source manual, siparişe bağlı değil).
--    Offsite Ads siparişin kendi ücretindedir (etsy_fees_cents), havuza girmez.
--  * Üretim verisi ayrı tabloda (`sale_item_production`): Etsy senkronu
--    sale_items'a yazarken aşama, üretici ve not silinemez.
--  * Aşama ve grup elle verilmemişse türetilir: 11.693 geçmiş kalem için
--    geri doldurma yok, audit gürültüsü yok.
--  * Üreticiler yalnız isimdir (giriş yapmazlar).

-- ── 1) costs.cost_kind: gümüş ─────────────────────────────────────────────
alter table public.costs drop constraint if exists costs_cost_kind_check;
alter table public.costs add constraint costs_cost_kind_check
  check (cost_kind in (
    'gold', 'silver', 'labor', 'gem', 'packaging',
    'shipping_label', 'return_label', 'other'
  ));

comment on column public.costs.cost_kind is
  'Kalem-başı maliyet türü: gold | silver | labor | gem | packaging | shipping_label | return_label | other. NULL = türsüz (aylık özet vb.).';

-- ── 2) Üreticiler (yalnız isim) ───────────────────────────────────────────
create table if not exists public.producers (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  role text not null default 'maker' check (role in ('maker', 'shipper', 'both')),
  phone text,
  note text,
  active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists producers_org_name_uq
  on public.producers (org_id, lower(name));

drop trigger if exists set_updated_at on public.producers;
create trigger set_updated_at before update on public.producers
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.producers;
create trigger audit after insert or update or delete on public.producers
  for each row execute function public.audit_trigger();

-- ── 3) Üretim aşamaları (mağaza başına düzenlenebilir) ────────────────────
create table if not exists public.production_stages (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  key text not null,
  label text not null check (length(trim(label)) > 0),
  kind text not null check (kind in ('todo', 'doing', 'done', 'cancelled')),
  sort_order integer not null default 0,
  color text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (org_id, key)
);
create index if not exists production_stages_org_kind_idx
  on public.production_stages (org_id, kind, sort_order);

drop trigger if exists set_updated_at on public.production_stages;
create trigger set_updated_at before update on public.production_stages
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.production_stages;
create trigger audit after insert or update or delete on public.production_stages
  for each row execute function public.audit_trigger();

-- ── 4) Ürün grupları (altın, gümüş, ...) ──────────────────────────────────
create table if not exists public.product_groups (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  color text,
  include_keywords text[] not null default '{}',
  exclude_keywords text[] not null default '{}',
  is_fallback boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists product_groups_org_name_uq
  on public.product_groups (org_id, lower(name));
-- Mağaza başına TEK yedek grup: eşleşmeyen her kalem oraya düşer, böylece
-- grup toplamları her zaman mağaza toplamına eşittir.
create unique index if not exists product_groups_one_fallback_uq
  on public.product_groups (org_id) where is_fallback;

drop trigger if exists set_updated_at on public.product_groups;
create trigger set_updated_at before update on public.product_groups
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.product_groups;
create trigger audit after insert or update or delete on public.product_groups
  for each row execute function public.audit_trigger();

alter table public.products
  add column if not exists group_id uuid references public.product_groups(id) on delete set null;
alter table public.sale_items
  add column if not exists group_id uuid references public.product_groups(id) on delete set null;

comment on column public.products.group_id is
  'Elle atanmış ürün grubu. NULL = anahtar kelime kuralıyla türetilir (sale_item_ops).';
comment on column public.sale_items.group_id is
  'Kalem için elle grup (ürüne bağlı olmayan ya da ürününden farklı gruplanan kalem). Ürün grubunu ezer.';

-- ── 5) Kalem başına üretim durumu ─────────────────────────────────────────
create table if not exists public.sale_item_production (
  sale_item_id uuid primary key references public.sale_items(id) on delete cascade,
  org_id uuid not null references public.organizations(id) on delete cascade,
  stage_id uuid references public.production_stages(id) on delete set null,
  producer_id uuid references public.producers(id) on delete set null,
  shipper_id uuid references public.producers(id) on delete set null,
  due_date date,
  note text,
  updated_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists sale_item_production_org_stage_idx
  on public.sale_item_production (org_id, stage_id);
create index if not exists sale_item_production_producer_idx
  on public.sale_item_production (producer_id) where producer_id is not null;

-- Aşama / üretici geçmişi: yalnız ekleme. Süre ölçümleri buradan okunur.
-- sale_item_production'da genel audit trigger'ı BİLEREK yok (audit_log
-- şişmesi, 2026-10 dersi); şirket hafızası bu tablodur.
create table if not exists public.sale_item_stage_events (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  sale_item_id uuid not null references public.sale_items(id) on delete cascade,
  from_stage_id uuid references public.production_stages(id) on delete set null,
  to_stage_id uuid references public.production_stages(id) on delete set null,
  from_producer_id uuid references public.producers(id) on delete set null,
  to_producer_id uuid references public.producers(id) on delete set null,
  changed_by uuid references auth.users(id) on delete set null,
  changed_at timestamptz not null default now()
);
create index if not exists sale_item_stage_events_item_idx
  on public.sale_item_stage_events (sale_item_id, changed_at);
create index if not exists sale_item_stage_events_org_idx
  on public.sale_item_stage_events (org_id, changed_at desc);

-- ── 6) RLS ────────────────────────────────────────────────────────────────
alter table public.producers enable row level security;
alter table public.production_stages enable row level security;
alter table public.product_groups enable row level security;
alter table public.sale_item_production enable row level security;
alter table public.sale_item_stage_events enable row level security;

do $$
declare t text;
begin
  foreach t in array array['producers', 'production_stages', 'product_groups'] loop
    execute format('drop policy if exists %I on public.%I', t || '_select', t);
    execute format('create policy %I on public.%I for select to authenticated using (org_id = public.current_org_id())', t || '_select', t);
    execute format('drop policy if exists %I on public.%I', t || '_insert', t);
    execute format('create policy %I on public.%I for insert to authenticated with check (org_id = public.current_org_id())', t || '_insert', t);
    execute format('drop policy if exists %I on public.%I', t || '_update', t);
    execute format('create policy %I on public.%I for update to authenticated using (org_id = public.current_org_id()) with check (org_id = public.current_org_id())', t || '_update', t);
    execute format('drop policy if exists %I on public.%I', t || '_delete', t);
    execute format('create policy %I on public.%I for delete to authenticated using (org_id = public.current_org_id() and public.current_org_role() in (''owner'', ''admin''))', t || '_delete', t);
  end loop;
end $$;

drop policy if exists sale_item_production_select on public.sale_item_production;
create policy sale_item_production_select on public.sale_item_production
  for select to authenticated using (org_id = public.current_org_id());
drop policy if exists sale_item_production_write on public.sale_item_production;
create policy sale_item_production_write on public.sale_item_production
  for all to authenticated
  using (org_id = public.current_org_id())
  with check (
    org_id = public.current_org_id()
    and exists (
      select 1 from public.sale_items si
      where si.id = sale_item_id and si.org_id = public.current_org_id()
    )
  );

drop policy if exists sale_item_stage_events_select on public.sale_item_stage_events;
create policy sale_item_stage_events_select on public.sale_item_stage_events
  for select to authenticated using (org_id = public.current_org_id());
drop policy if exists sale_item_stage_events_insert on public.sale_item_stage_events;
create policy sale_item_stage_events_insert on public.sale_item_stage_events
  for insert to authenticated with check (org_id = public.current_org_id());

grant select, insert, update, delete on
  public.producers, public.production_stages, public.product_groups,
  public.sale_item_production to authenticated;
grant select, insert on public.sale_item_stage_events to authenticated;
grant all on
  public.producers, public.production_stages, public.product_groups,
  public.sale_item_production, public.sale_item_stage_events to service_role;

-- ── 7) Aylık reklam havuzu ────────────────────────────────────────────────
-- Ay = mağaza takvimi (America/New_York; panelin dayKeyNY çerçevesi).
-- Etsy Ads harcaması ledger'da eksi tutardır; havuzda artı gösterilir.
create or replace view public.ads_month_pool
with (security_invoker = on) as
select
  x.org_id,
  x.currency,
  x.month,
  sum(x.cents)::bigint                                   as pool_cents,
  coalesce(sum(x.cents) filter (where x.src = 'etsy_ads'), 0)::bigint as etsy_ads_cents,
  coalesce(sum(x.cents) filter (where x.src = 'manual'), 0)::bigint   as manual_cents
from (
  select
    le.org_id,
    coalesce(le.currency, 'USD') as currency,
    date_trunc('month',
      coalesce(le.entry_date, to_timestamp(le.created_timestamp)) at time zone 'America/New_York'
    )::date as month,
    (-le.amount_cents)::bigint as cents,
    'etsy_ads'::text as src
  from public.etsy_ledger_entries le
  where le.ledger_type in ('prolist', 'prolist_refund')
  union all
  select
    c.org_id,
    c.currency,
    date_trunc('month', c.cost_date)::date as month,
    c.amount_cents::bigint as cents,
    'manual'::text as src
  from public.costs c
  join public.cost_categories cc on cc.id = c.category_id
  where cc.key = 'reklam'
    and c.source = 'manual'
    and c.sale_id is null
    and c.sale_item_id is null
) x
group by x.org_id, x.currency, x.month;

comment on view public.ads_month_pool is
  'Mağaza × ay reklam havuzu: Etsy Ads (ledger prolist + iadesi) + elle girilen aylık reklam. Offsite Ads dahil DEĞİL (siparişin kendi ücretinde).';
grant select on public.ads_month_pool to authenticated, service_role;

-- ── 8) sale_item_pnl: gümüş + reklam payı (0174 gövdesi, yerinde) ─────────
-- Üretim: scratchpad üreteci 0174'teki görünümü okur ve yalnız şu noktalara
-- dokunur: gümüş türü, kalem seviyesinde "diğer", COGS/toplam/net ifadelerine
-- gümüş, sona eklenen kolonlar ve reklam paylaştırma CTE'leri.

create or replace view public.sale_item_pnl
with (security_invoker = on) as
with item_base as (
  select
    si.id as sale_item_id,
    si.sale_id,
    si.org_id,
    si.product_id,
    si.etsy_listing_id,
    si.etsy_transaction_id,
    si.title,
    si.sku,
    si.variations,
    si.quantity,
    si.unit_price_cents,
    si.line_total_cents,
    si.shipping_cost_cents,
    si.shipped_at,
    si.returned_at,
    si.recovered_cents,
    si.currency,
    s.order_no,
    s.etsy_receipt_id,
    s.order_date,
    s.status,
    s.buyer_name,
    s.ship_country,
    s.discount_cents,
    s.shipping_cents,
    s.tax_cents,
    s.etsy_fees_cents,
    s.refunded_cents,
    s.refund_count,
    s.refunds_synced_at,
    s.grand_total_cents,
    sum(si.line_total_cents) over (partition by si.sale_id) as sale_line_sum,
    count(*) over (partition by si.sale_id) as sale_item_count
  from public.sale_items si
  join public.sales s on s.id = si.sale_id
),
shares as (
  select
    b.*,
    case
      when b.sale_line_sum > 0 then b.line_total_cents::numeric / b.sale_line_sum
      else 1.0 / greatest(b.sale_item_count, 1)
    end as share
  from item_base b
),
item_costs as (
  select
    x.sale_item_id,
    x.cost_kind,
    sum(x.amount_cents) filter (where x.source = 'manual')  as manual_cents,
    sum(x.amount_cents) filter (where x.source <> 'manual') as auto_cents,
    bool_or(x.source = 'manual') as has_manual,
    max(x.cost_date) filter (where x.source = 'manual') as manual_date
  from (
    select
      c.sale_item_id, c.source, c.amount_cents, c.cost_date,
      -- Eski motor satırlarında (0174 öncesi) cost_kind boş: kategoriden türet.
      coalesce(
        c.cost_kind,
        case
          when c.source = 'gold_auto' and cc.key = 'malzeme' then 'gold'
          when c.source = 'gold_auto' and cc.key = 'iscilik' then 'labor'
        end
      ) as cost_kind
    from public.costs c
    left join public.cost_categories cc on cc.id = c.category_id
    where c.sale_item_id is not null
  ) x
  where x.cost_kind is not null
  group by x.sale_item_id, x.cost_kind
),
item_kinds as (
  select
    sale_item_id,
    coalesce(max(case when cost_kind = 'gold' then coalesce(manual_cents, auto_cents) end), 0) as gold_cents,
    coalesce(max(case when cost_kind = 'silver' then coalesce(manual_cents, auto_cents) end), 0) as silver_cents,
    coalesce(max(case when cost_kind = 'labor' then coalesce(manual_cents, auto_cents) end), 0) as labor_cents,
    coalesce(max(case when cost_kind = 'gem' then coalesce(manual_cents, auto_cents) end), 0) as gem_cents,
    coalesce(max(case when cost_kind = 'packaging' then coalesce(manual_cents, auto_cents) end), 0) as packaging_cents,
    coalesce(max(case when cost_kind = 'other' then coalesce(manual_cents, auto_cents) end), 0) as other_item_cents,
    coalesce(max(case when cost_kind = 'shipping_label' then coalesce(manual_cents, auto_cents) end), 0) as item_shipping_label_cents,
    coalesce(max(case when cost_kind = 'return_label' then coalesce(manual_cents, auto_cents) end), 0) as item_return_label_cents,
    bool_or(cost_kind = 'gold' and has_manual) as gold_manual,
    bool_or(cost_kind = 'silver' and has_manual) as silver_manual,
    bool_or(cost_kind = 'other' and has_manual) as other_manual,
    bool_or(cost_kind = 'labor' and has_manual) as labor_manual,
    bool_or(cost_kind = 'gem' and has_manual) as gem_manual,
    bool_or(cost_kind = 'packaging' and has_manual) as packaging_manual,
    bool_or(cost_kind = 'gold') as has_gold,
    bool_or(cost_kind = 'silver') as has_silver,
    bool_or(cost_kind = 'labor') as has_labor,
    bool_or(cost_kind = 'gem') as has_gem,
    bool_or(cost_kind = 'packaging') as has_packaging
  from item_costs
  group by sale_item_id
),
sale_costs as (
  -- Sipariş seviyesinde (kaleme bağlanmamış) maliyetler: etiketler + diğer.
  select
    c.sale_id,
    coalesce(sum(c.amount_cents) filter (where c.cost_kind = 'shipping_label'), 0) as sale_shipping_label_cents,
    coalesce(sum(c.amount_cents) filter (where c.cost_kind = 'return_label'), 0) as sale_return_label_cents,
    coalesce(sum(c.amount_cents) filter (where c.cost_kind is null or c.cost_kind = 'other'), 0) as sale_other_cents
  from public.costs c
  where c.sale_id is not null and c.sale_item_id is null
  group by c.sale_id
),
base as (
select
  sh.sale_item_id,
  sh.sale_id,
  sh.org_id,
  sh.product_id,
  sh.etsy_listing_id,
  sh.etsy_transaction_id,
  sh.order_no,
  sh.etsy_receipt_id,
  sh.order_date,
  sh.status,
  sh.buyer_name,
  sh.ship_country,
  sh.title,
  sh.sku,
  sh.variations,
  sh.quantity,
  sh.unit_price_cents,
  sh.line_total_cents,
  sh.currency,
  sh.shipped_at,
  sh.returned_at,
  sh.recovered_cents,
  sh.refunds_synced_at,
  sh.refund_count,
  round(sh.share, 6) as share,
  -- Gelir tarafı (vergi HARİÇ — gelir değildir)
  round(sh.discount_cents * sh.share)::integer                                as discount_alloc_cents,
  round(sh.shipping_cents * sh.share)::integer                                as shipping_income_alloc_cents,
  round(sh.tax_cents * sh.share)::integer                                     as tax_alloc_cents,
  round(sh.refunded_cents * sh.share)::integer                                as refund_alloc_cents,
  (sh.line_total_cents
     - round(sh.discount_cents * sh.share)
     + round(sh.shipping_cents * sh.share))::integer                          as gross_revenue_cents,
  (sh.line_total_cents
     - round(sh.discount_cents * sh.share)
     + round(sh.shipping_cents * sh.share)
     - round(sh.refunded_cents * sh.share))::integer                          as net_revenue_cents,
  -- Satış giderleri
  round(sh.etsy_fees_cents * sh.share)::integer                               as etsy_fees_alloc_cents,
  (coalesce(ik.item_shipping_label_cents, 0)
     + round(coalesce(sc.sale_shipping_label_cents, 0) * sh.share))::integer  as shipping_label_cents,
  (coalesce(ik.item_return_label_cents, 0)
     + round(coalesce(sc.sale_return_label_cents, 0) * sh.share))::integer    as return_label_cents,
  (coalesce(ik.other_item_cents, 0)
     + round(coalesce(sc.sale_other_cents, 0) * sh.share))::integer           as other_cost_cents,
  -- COGS
  coalesce(ik.gold_cents, 0)::integer                                         as gold_cents,
  coalesce(ik.labor_cents, 0)::integer                                        as labor_cents,
  coalesce(ik.gem_cents, 0)::integer                                          as gem_cents,
  coalesce(ik.packaging_cents, 0)::integer                                    as packaging_cents,
  (coalesce(ik.gold_cents, 0) + coalesce(ik.silver_cents, 0) + coalesce(ik.labor_cents, 0)
     + coalesce(ik.gem_cents, 0) + coalesce(ik.packaging_cents, 0)
     - sh.recovered_cents)::integer                                           as cogs_cents,
  -- Toplam maliyet + net kâr
  (round(sh.etsy_fees_cents * sh.share)
     + coalesce(ik.item_shipping_label_cents, 0)
     + round(coalesce(sc.sale_shipping_label_cents, 0) * sh.share)
     + coalesce(ik.item_return_label_cents, 0)
     + round(coalesce(sc.sale_return_label_cents, 0) * sh.share)
     + coalesce(ik.other_item_cents, 0)
     + round(coalesce(sc.sale_other_cents, 0) * sh.share)
     + coalesce(ik.gold_cents, 0) + coalesce(ik.silver_cents, 0) + coalesce(ik.labor_cents, 0)
     + coalesce(ik.gem_cents, 0) + coalesce(ik.packaging_cents, 0)
     - sh.recovered_cents)::integer                                           as total_cost_cents,
  (sh.line_total_cents
     - round(sh.discount_cents * sh.share)
     + round(sh.shipping_cents * sh.share)
     - round(sh.refunded_cents * sh.share)
     - (round(sh.etsy_fees_cents * sh.share)
        + coalesce(ik.item_shipping_label_cents, 0)
        + round(coalesce(sc.sale_shipping_label_cents, 0) * sh.share)
        + coalesce(ik.item_return_label_cents, 0)
        + round(coalesce(sc.sale_return_label_cents, 0) * sh.share)
        + coalesce(ik.other_item_cents, 0)
        + round(coalesce(sc.sale_other_cents, 0) * sh.share)
        + coalesce(ik.gold_cents, 0) + coalesce(ik.silver_cents, 0) + coalesce(ik.labor_cents, 0)
        + coalesce(ik.gem_cents, 0) + coalesce(ik.packaging_cents, 0)
        - sh.recovered_cents))::integer                                       as net_profit_cents,
  -- Kapsam bayrakları (bilinmeyen maliyet sessizce 0 sayılmaz; UI "eksik" der)
  coalesce(ik.has_gold, false)        as has_gold,
  coalesce(ik.has_labor, false)       as has_labor,
  coalesce(ik.has_gem, false)         as has_gem,
  coalesce(ik.has_packaging, false)   as has_packaging,
  coalesce(ik.gold_manual, false)     as gold_manual,
  coalesce(ik.labor_manual, false)    as labor_manual,
  coalesce(ik.gem_manual, false)      as gem_manual,
  coalesce(ik.packaging_manual, false) as packaging_manual,
  (sh.status in ('refunded', 'partially_refunded') and sh.refunds_synced_at is null) as refund_unknown,
  -- 0205: gümüş + kalem seviyesinde 'diğer' (yeni kolonlar SONA eklenir)
  coalesce(ik.silver_cents, 0)::integer   as silver_cents,
  coalesce(ik.has_silver, false)          as has_silver,
  coalesce(ik.silver_manual, false)       as silver_manual,
  coalesce(ik.other_item_cents, 0)::integer as other_item_cents,
  coalesce(ik.other_manual, false)        as other_manual
from shares sh
left join item_kinds ik on ik.sale_item_id = sh.sale_item_id
left join sale_costs sc on sc.sale_id = sh.sale_id
),
-- Aylık reklam paylaştırması: ağırlık = kalemin brüt geliri (iptal hariç).
ads_w as (
  select
    b.sale_item_id, b.org_id, b.currency,
    date_trunc('month', b.order_date at time zone 'America/New_York')::date as ads_month,
    (case when b.status = 'cancelled' then 0 else greatest(b.gross_revenue_cents, 0) end)::numeric as w
  from base b
),
ads_wr as (
  select
    w.*, p.pool_cents,
    sum(w.w) over (partition by w.org_id, w.currency, w.ads_month) as wsum
  from ads_w w
  left join public.ads_month_pool p
    on p.org_id = w.org_id and p.currency = w.currency and p.month = w.ads_month
),
ads_fl as (
  select
    r.*,
    case when r.wsum > 0 and r.pool_cents is not null
      then floor(abs(r.pool_cents) * r.w / r.wsum) else 0 end as fl_cents,
    case when r.wsum > 0 and r.pool_cents is not null
      then abs(r.pool_cents) * r.w / r.wsum - floor(abs(r.pool_cents) * r.w / r.wsum) else 0 end as frac
  from ads_wr r
),
ads_rk as (
  -- En büyük kalan yöntemi: taban + artan centler en büyük kesirlere; ayın
  -- paylaştırmaları toplamı havuza cent cent eşittir.
  select
    f.*,
    row_number() over (partition by f.org_id, f.currency, f.ads_month
                       order by f.frac desc, f.sale_item_id) as rn,
    abs(coalesce(f.pool_cents, 0))
      - sum(f.fl_cents) over (partition by f.org_id, f.currency, f.ads_month) as leftover
  from ads_fl f
)
select
  b.*,
  (sign(coalesce(k.pool_cents, 0))
     * (k.fl_cents + case when k.wsum > 0 and k.pool_cents is not null and k.rn <= k.leftover then 1 else 0 end)
  )::integer as ads_alloc_cents,
  (b.net_profit_cents
     - sign(coalesce(k.pool_cents, 0))
       * (k.fl_cents + case when k.wsum > 0 and k.pool_cents is not null and k.rn <= k.leftover then 1 else 0 end)
  )::integer as net_profit_after_ads_cents
from base b
join ads_rk k on k.sale_item_id = b.sale_item_id;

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
