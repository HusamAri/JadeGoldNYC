-- 0209: İade edilen ödeme işleme ücretini siparişe bağla.
--
-- 0208'den sonra order_fee_gap hâlâ 40,44 fark veriyordu: REFUND_PROCESSING_FEE
-- satırlarının reference_id'si ödeme id'si değil iade ayarlama id'si, bu yüzden
-- hiçbiri siparişe bağlanmıyor ve tam iade edilen sipariş işleme ücretini
-- taşımaya devam ediyordu. Bağ: aynı reference_id'li REFUND_GROSS → tutarı ve
-- anı tutan sale_refunds satırı (canlıda 5/5 satır, fark 0 ile 2 sn).
-- Sonuç (by Artifact Studio Jewelry): sipariş ücretleri toplamı = ledger 575,43;
-- order_fee_gap yeşil.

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
  -- İade edilen işleme ücreti: reference_id ödeme id'si DEĞİL iade ayarlama
  -- id'sidir. Aynı reference_id'li REFUND_GROSS satırı üzerinden, tutarı ve anı
  -- (±60 sn) tutan TEK sale_refunds satırına bağlanır. Ödeme ücreti siparişe
  -- yazılmamışsa (etsy_payment_id yok) iadesi de yazılmaz: yoksa ücret eksiye düşer.
  refund_fee_candidates as (
    select f.entry_id, f.amount_cents, r.sale_id,
           count(*) over (partition by f.entry_id) as matches
    from public.etsy_ledger_entries f
    join public.etsy_ledger_entries g
      on g.org_id = f.org_id
     and g.ledger_type = 'REFUND_GROSS'
     and g.reference_id = f.reference_id
    join public.sale_refunds r
      on r.org_id = f.org_id
     and r.amount_cents = -g.amount_cents
     and abs(extract(epoch from r.refunded_at)::bigint - g.created_timestamp) <= 60
    join public.sales s
      on s.id = r.sale_id
     and s.etsy_payment_id is not null
    where f.org_id = p_org_id
      and f.ledger_type = 'REFUND_PROCESSING_FEE'
      and f.amount_cents is not null
      and not exists (
        select 1 from public.sales p
        where p.org_id = p_org_id and p.etsy_payment_id::text = f.reference_id
      )
  ),
  per_refund_processing as (
    select sale_id, sum(-amount_cents) as fee_cents
    from refund_fee_candidates
    where matches = 1
    group by sale_id
  ),
  totals as (
    select sale_id, sum(fee_cents)::integer as fee_cents
    from (
      select * from per_transaction
      union all
      select * from per_receipt
      union all
      select * from per_payment_processing
      union all
      select * from per_refund_processing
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
