-- 0210: tam iade ve iptalde otomatik maliyet TAHMİNİ sayılmaz; reklam payı net gelire göre.
--
-- Sahip kararı (2026-12-17): tam iade edilen #4203830541, panelin otomatik
-- kurduğu altın + işçilik tahmini (gold_auto, 509,04 USD) yüzünden zarar
-- gösteriyordu; ürün için elle girilmiş bir maliyet yoktu. Kural:
--   * durum 'refunded' ya da 'cancelled' ise gold_auto satırı 0 sayılır
--     (satır durur: "maliyet eksik" uyarısı yanmaz);
--   * gerçek ödenen kalemler (Etsy kargo etiketi, elle girilen maliyet) kalır;
--   * aylık reklam havuzu brüt değil NET gelire göre paylaştırılır, yani
--     tam iade edilen sipariş pay almaz, kısmi iade payını küçültür.
-- Görünüm 0208'deki tanımın üstüne üç yerinden yamalanır; her desen tam bir
-- kez eşleşmezse migration durur.

do $$
declare
  v text := pg_get_viewdef('public.sale_item_pnl'::regclass, true);
  n int;
  pats text[] := array[
    'c\.amount_cents,(\s+)c\.cost_date,',
    'LEFT JOIN cost_categories cc ON cc\.id = c\.category_id(\s+)WHERE c\.sale_item_id IS NOT NULL',
    'ELSE GREATEST\(b_1\.gross_revenue_cents, 0\)'
  ];
  reps text[] := array[
    'CASE WHEN c.source = ''gold_auto''::text AND vs.status = ANY (ARRAY[''refunded''::text, ''cancelled''::text]) THEN 0 ELSE c.amount_cents END AS amount_cents,\1c.cost_date,',
    'LEFT JOIN cost_categories cc ON cc.id = c.category_id LEFT JOIN sale_items vsi ON vsi.id = c.sale_item_id LEFT JOIN sales vs ON vs.id = vsi.sale_id\1WHERE c.sale_item_id IS NOT NULL',
    'ELSE GREATEST(b_1.net_revenue_cents, 0)'
  ];
begin
  if v like '%vs.status = ANY%' then
    raise notice '0210 zaten uygulanmış';
    return;
  end if;
  for i in 1..3 loop
    select count(*) into n from regexp_matches(v, pats[i], 'g');
    if n <> 1 then
      raise exception '0210: desen % için % eşleşme (1 bekleniyordu)', i, n;
    end if;
    v := regexp_replace(v, pats[i], reps[i]);
  end loop;
  execute 'create or replace view public.sale_item_pnl with (security_invoker = true) as ' || v;
end $$;
