-- 0208: İade ve iptal muhasebesi düzeltmesi (sahip bildirimi 2026-12-17:
-- "iadelerde gelir gösteriyor").
--
-- Canlı veride üç hata ölçüldü (by Artifact Studio Jewelry, ilk senkron):
--  1) Tam iade edilen siparişte net gelir = −vergi çıkıyordu (4203830541: −52,73;
--     4252282576: −9,89). Sebep: gelir vergi hariç, Etsy iade tutarı vergi dahil.
--  2) İptal edilen sipariş gelir ve kâr gösteriyordu (4285264682 ödenmeden iptal:
--     1.391,25 gelir). İptal = gelir yok.
--  3) İade edilen Offsite Ads ücreti siparişin ücretinden düşülmüyordu
--     (offsite_ads_fee_refund +100,00) ve kargo işlem ücreti (shipping_transaction)
--     siparişe yazılmıyordu; accounting_checks.order_fee_gap bunu 134,65 farkla
--     yakalamıştı.
--
-- sale_item_pnl 0205 gövdesidir; değişen TEK yer item_base içindeki
-- refunded_cents ifadesidir (kolon adı ve sırası aynı, sale_item_ops etkilenmez).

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
    -- Gelirden düşülen iade (0208). Gelir vergi HARİÇ tutulduğu için iadenin
    -- vergi payı da çıkarılır: Etsy iadesi vergiyi içerir, oran = vergi / sipariş
    -- toplamı (ledger sales_tax_refund ile 3 siparişte birebir: 5273, 989, 224).
    -- İptal edilen sipariş hiç gelir üretmez: gelirinin tamamı iade sayılır.
    -- İade hiçbir zaman siparişin vergi hariç gelirini aşamaz.
    (case
       when s.status = 'cancelled' then
         greatest(coalesce(s.item_total_cents, 0) + coalesce(s.shipping_cents, 0), 0)
       else
         least(
           greatest(
             coalesce(s.refunded_cents, 0)
             - case when coalesce(s.grand_total_cents, 0) > 0
                    then round(coalesce(s.refunded_cents, 0)::numeric
                               * coalesce(s.tax_cents, 0) / s.grand_total_cents)
                    else 0 end,
             0),
           greatest(coalesce(s.item_total_cents, 0) + coalesce(s.shipping_cents, 0), 0))
     end)::integer as refunded_cents,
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

-- Canlıda görünüm, pg_get_viewdef çıktısındaki tek `s.refunded_cents,` eşleşmesi
-- yukarıdaki ifadeyle değiştirilerek kuruldu (15 KB metni elle taşımamak için);
-- bu dosya aynı sonucu sıfırdan kurar.

-- Sipariş ücretleri: receipt'e bağlı tüm ücret türleri ve iadeleri (0178 sözlüğünde
-- "sipariş ücreti kapsamında" işaretli olanlar).
create or replace function public.rebuild_sales_etsy_fees(p_org_id uuid)
returns integer
language plpgsql
security definer
set search_path = public
as $$
declare
  n integer;
begin
  with
  per_transaction as (
    select si.sale_id, sum(-le.amount_cents) as fee_cents
    from public.etsy_ledger_entries le
    join public.sale_items si
      on si.org_id = p_org_id
     and si.etsy_transaction_id::text = le.reference_id
    where le.org_id = p_org_id
      and le.ledger_type in ('transaction', 'transaction_refund',
                             'transaction_quantity', 'transaction_quantity_refund')
      and le.amount_cents is not null
    group by si.sale_id
  ),
  per_receipt as (
    select s.id as sale_id, sum(-le.amount_cents) as fee_cents
    from public.etsy_ledger_entries le
    join public.sales s
      on s.org_id = p_org_id
     and s.etsy_receipt_id::text = le.reference_id
    where le.org_id = p_org_id
      and le.ledger_type in ('offsite_ads_fee', 'offsite_ads_fee_refund',
                             'shipping_transaction', 'shipping_transaction_refund',
                             'buyer_fee', 'buyer_fee_refund')
      and le.amount_cents is not null
    group by s.id
  ),
  per_payment_processing as (
    select s.id as sale_id, sum(-le.amount_cents) as fee_cents
    from public.etsy_ledger_entries le
    join public.sales s
      on s.org_id = p_org_id
     and s.etsy_payment_id is not null
     and s.etsy_payment_id::text = le.reference_id
    where le.org_id = p_org_id
      and le.ledger_type in ('PAYMENT_PROCESSING_FEE', 'REFUND_PROCESSING_FEE')
      and le.amount_cents is not null
    group by s.id
  ),
  totals as (
    select sale_id, sum(fee_cents)::integer as fee_cents
    from (
      select * from per_transaction
      union all
      select * from per_receipt
      union all
      select * from per_payment_processing
    ) x
    group by sale_id
  )
  update public.sales s
  set etsy_fees_cents = t.fee_cents
  from totals t
  where s.id = t.sale_id
    and s.org_id = p_org_id
    and s.etsy_fees_cents is distinct from t.fee_cents;

  get diagnostics n = row_count;
  return n;
end;
$$;
