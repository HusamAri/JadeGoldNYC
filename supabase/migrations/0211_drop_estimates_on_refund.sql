-- 0211: tam iade ve iptalde otomatik maliyet tahmini KAYNAĞINDA kalkar.
--
-- 0210 kuralı yalnız sale_item_pnl görünümünde uyguladı; ana paneldeki kâr
-- kartı ve Maliyetler sayfası costs tablosunu doğrudan topluyor, yani iade
-- edilen siparişin gold_auto tahmini orada hâlâ gider sayılıyordu (iki ekran
-- iki farklı kâr). Burada kural veriye iner:
--   * sipariş 'refunded' ya da 'cancelled' durumuna geçince gold_auto satırları
--     silinir (denetim trigger'ı silineni audit_log'a yazar);
--   * elle girilen, faturadan gelen ve Etsy ledger'ından gelen maliyet kalır;
--   * mevcut veride aynı temizlik bir kez yapılır.
-- Motor tarafı (lib/gold-cost-entry.ts) bu durumlara yeniden tahmin yazmaz.

create or replace function public.drop_estimates_on_refund()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if new.status in ('refunded', 'cancelled')
     and new.status is distinct from old.status then
    delete from public.costs
     where sale_id = new.id and source = 'gold_auto';
  end if;
  return new;
end $$;

revoke all on function public.drop_estimates_on_refund() from public, anon, authenticated;

drop trigger if exists drop_estimates_on_refund on public.sales;
create trigger drop_estimates_on_refund
  after update of status on public.sales
  for each row execute function public.drop_estimates_on_refund();

delete from public.costs c
 using public.sales s
 where s.id = c.sale_id
   and c.source = 'gold_auto'
   and s.status in ('refunded', 'cancelled');
