-- 0212: ledger gider okumasında üç düzeltme (Leander denetimi, 2026-12-17).
--
-- 1) İptal edilen kargo etiketinin iadesi kayboluyordu. Aylık özet yalnız net
--    gideri pozitif olan ayı yazıyordu (having > 0); etiket Ekim'de alınıp
--    iadesi Kasım'da gelince Kasım'ın -5,70'i düşüyor, panel 5,70 fazla gider
--    gösteriyordu. Artık net tutar sıfır değilse yazılır: iade, o ayda eksi
--    tutarlı (alacak) satır olur ve ay ay ledger ile tutar.
-- 2) seller_onboarding_fee (mağaza açılış ücreti, 29,00) hiçbir kategoriye
--    eşlenmiyordu; Etsy ücretlerine yazılır. Onu kapatan
--    seller_onboarding_fee_payment bir ödemedir, gider değildir, eşlenmez.
-- 3) 0210'dan sonra tek siparişi tam iade olan ayda (Ekim) reklam havuzu
--    dağıtılamaz; ads_month_summary bu ayı "satışı var" saydığı için
--    ads_alloc_tieout KRİTİK yanıyordu. "Satış" artık net geliri olan kalemdir;
--    ay ads_unallocated (bilgi) altına düşer.

do $$
declare
  f text := pg_get_functiondef('public.rebuild_etsy_ledger_costs(uuid)'::regprocedure);
  k1 text := 'having -sum(amount_cents) > 0';
  k2 text := $k$or ledger_type ilike 'tier_%subscription%' then 'etsy_ucretleri'$k$;
  o record;
begin
  if position('seller_onboarding_fee' in f) > 0 then
    raise notice '0212 zaten uygulanmış';
  elsif position(k1 in f) = 0 or position(k2 in f) = 0 then
    raise exception '0212: rebuild_etsy_ledger_costs beklenen metni taşımıyor';
  else
    f := replace(f, k1, 'having sum(amount_cents) <> 0');
    f := replace(f, k2, $k$or ledger_type ilike 'tier_%subscription%'
          or ledger_type = 'seller_onboarding_fee' then 'etsy_ucretleri'$k$);
    execute f;
  end if;
  for o in select distinct org_id from public.etsy_ledger_entries loop
    perform public.rebuild_etsy_ledger_costs(o.org_id);
  end loop;
end $$;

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
    count(*) filter (where status <> 'cancelled' and net_revenue_cents > 0) as items
  from public.sale_item_pnl
  group by 1, 2, 3
) a on a.org_id = p.org_id and a.currency = p.currency and a.month = p.month;;
