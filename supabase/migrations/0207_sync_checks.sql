-- 0207: Etsy senkron doğrulaması. accounting_checks (0178/0181) ücret, ledger
-- zinciri, iade durumu ve etiket bağını ölçer; burası onun bakmadığı dört
-- kimliği ölçer. Satır biçimi aynıdır, Uyarı Merkezi üçünü birlikte okur.
--
--  sync_orders_without_items : Etsy siparişi var, kalemi yok (kârda görünmez)
--  sync_line_identity        : kalem toplamı <> item_total + indirim
--                              (item_total indirim SONRASI nettir; 2026-08-27)
--  sync_refund_sum           : sales.refunded_cents <> sale_refunds toplamı
--  sync_shipped_no_tracking  : Etsy kargolandı diyor, gönderi kaydı yok
--
-- Salt okunur, security invoker: okuduğu tabloların authenticated select
-- politikası vardır (sales, sale_items, sale_refunds, sale_shipments).

create or replace function public.sync_checks(p_org uuid)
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
    select coalesce((select default_currency from public.organizations where id = p_org), 'USD') as c
  ),
  s as (
    select * from public.sales where org_id = p_org and source = 'etsy'
  ),
  lines as (
    select si.sale_id, sum(si.line_total_cents)::bigint as line_sum, count(*) as n
    from public.sale_items si
    where si.org_id = p_org
    group by si.sale_id
  ),
  no_items as (
    select s.id, s.order_no from s left join lines l on l.sale_id = s.id where l.sale_id is null
  ),
  identity as (
    select s.id, s.order_no,
           abs(l.line_sum - (coalesce(s.item_total_cents, 0) + coalesce(s.discount_cents, 0)))::bigint as diff
    from s join lines l on l.sale_id = s.id
    where abs(l.line_sum - (coalesce(s.item_total_cents, 0) + coalesce(s.discount_cents, 0))) > 1
  ),
  refunds as (
    select r.sale_id, sum(r.amount_cents)::bigint as refund_sum
    from public.sale_refunds r
    where r.org_id = p_org
    group by r.sale_id
  ),
  refund_gap as (
    select s.id, s.order_no,
           abs(coalesce(s.refunded_cents, 0) - coalesce(r.refund_sum, 0))::bigint as diff
    from s left join refunds r on r.sale_id = s.id
    where s.refunds_synced_at is not null
      and abs(coalesce(s.refunded_cents, 0) - coalesce(r.refund_sum, 0)) > 1
  ),
  shipped_gap as (
    select s.id, s.order_no
    from s
    where s.is_shipped is true
      and s.status <> 'cancelled'
      and not exists (select 1 from public.sale_shipments sh where sh.sale_id = s.id)
  )
  select 'sync_orders_without_items', 'kritik',
         (select count(*) from no_items) = 0,
         'Kalemi olmayan Etsy siparişi',
         'Bu siparişler kâr hesabına ve sipariş takibine girmez. Etsy senkronunu yeniden çalıştırın; sürerse kalem çekimi hata veriyordur.',
         (select count(*) from no_items), null::bigint, (select c from cur),
         '/satislar', 'Siparişleri gör',
         (select coalesce(jsonb_agg(order_no), '[]'::jsonb) from (select order_no from no_items order by order_no limit 20) x)
  union all
  select 'sync_line_identity', 'onemli',
         (select count(*) from identity) = 0,
         'Kalem toplamı sipariş toplamını tutmuyor',
         'Kalemlerin toplamı, sipariş tutarı + indirime eşit olmalı. Tutmayan siparişte gelir ve indirim payı yanlış bölünür.',
         (select count(*) from identity), (select coalesce(sum(diff), 0)::bigint from identity), (select c from cur),
         '/satislar/maliyet', 'Kalemleri gör',
         (select coalesce(jsonb_agg(jsonb_build_object('order_no', order_no, 'diff_cents', diff)), '[]'::jsonb)
            from (select order_no, diff from identity order by diff desc limit 20) x)
  union all
  select 'sync_refund_sum', 'onemli',
         (select count(*) from refund_gap) = 0,
         'İade tutarı iade kayıtlarını tutmuyor',
         'Siparişteki iade tutarı, Etsy''den okunan iade satırlarının toplamına eşit olmalı. İadeleri Etsy''den yeniden çekin.',
         (select count(*) from refund_gap), (select coalesce(sum(diff), 0)::bigint from refund_gap), (select c from cur),
         '/satislar/maliyet?flag=iade', 'İadeleri gör',
         (select coalesce(jsonb_agg(jsonb_build_object('order_no', order_no, 'diff_cents', diff)), '[]'::jsonb)
            from (select order_no, diff from refund_gap order by diff desc limit 20) x)
  union all
  select 'sync_shipped_no_tracking', 'bilgi',
         (select count(*) from shipped_gap) = 0,
         'Kargolandı ama gönderi kaydı yok',
         'Etsy siparişi kargolandı sayıyor, taşıyıcı ve takip numarası panele gelmemiş. Kargo etiketi bu siparişe otomatik bağlanamaz.',
         (select count(*) from shipped_gap), null::bigint, (select c from cur),
         '/siparisler?view=tumu', 'Siparişleri gör',
         (select coalesce(jsonb_agg(order_no), '[]'::jsonb) from (select order_no from shipped_gap order by order_no limit 20) x);
$$;

revoke all on function public.sync_checks(uuid) from public, anon;
grant execute on function public.sync_checks(uuid) to authenticated, service_role;

comment on function public.sync_checks(uuid) is
  'Etsy senkron doğrulaması: kalemsiz sipariş, kalem toplamı kimliği, iade toplamı, kargolanmış ama gönderi kaydı olmayan sipariş. accounting_checks ile aynı satır biçimi.';
