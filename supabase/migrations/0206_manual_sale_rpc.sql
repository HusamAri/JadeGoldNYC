-- 0206: Elle satış girişi, sipariş + kalemler TEK işlemde.
--
-- Neden: eski "Yeni satış" formu yalnız `sales` satırı yazıyordu, kalem yoktu.
-- Kalemsiz sipariş `sale_item_pnl` görünümüne hiç girmez, yani elle girilen
-- satış kâr hesabında, sipariş takibinde ve reklam paylaştırmasında GÖRÜNMEZDİ.
--
-- Sözleşme (Etsy senkronuyla aynı):
--   line_total_cents  = adet × birim fiyat (indirim ÖNCESİ)
--   item_total_cents  = kalem toplamı − indirim (indirim SONRASI net; 2026-08-27 dersi)
--   grand_total_cents = kalem toplamı − indirim + kargo + vergi
-- Kalem maliyetleri bu fonksiyonda YAZILMAZ: çağıran, dönen kalem id'leriyle
-- mevcut kalem maliyeti yolunu (upsertSaleItemCosts) kullanır; tek yazım sözleşmesi.

create or replace function public.create_manual_sale(p jsonb)
returns jsonb
language plpgsql
security invoker
set search_path = public
as $$
declare
  v_org uuid := public.current_org_id();
  v_currency text := upper(coalesce(nullif(trim(p->>'currency'), ''), 'USD'));
  v_status text := coalesce(nullif(trim(p->>'status'), ''), 'completed');
  v_order_date timestamptz;
  v_shipping integer := coalesce((p->>'shipping_cents')::integer, 0);
  v_tax integer := coalesce((p->>'tax_cents')::integer, 0);
  v_discount integer := coalesce((p->>'discount_cents')::integer, 0);
  v_fees integer := coalesce((p->>'etsy_fees_cents')::integer, 0);
  v_lines bigint := 0;
  v_sale uuid;
  v_item uuid;
  v_item_ids uuid[] := '{}';
  v_qty integer;
  v_unit integer;
  v_product uuid;
  it jsonb;
begin
  if v_org is null then
    raise exception 'Organizasyon bulunamadı.';
  end if;
  if jsonb_typeof(p->'items') is distinct from 'array' or jsonb_array_length(p->'items') = 0 then
    raise exception 'En az bir kalem gerekli.';
  end if;
  if jsonb_array_length(p->'items') > 100 then
    raise exception 'Bir siparişte en çok 100 kalem girilebilir.';
  end if;
  if nullif(trim(p->>'order_date'), '') is null then
    raise exception 'Sipariş tarihi gerekli.';
  end if;
  if length(v_currency) <> 3 then
    raise exception 'Para birimi üç harf olmalı.';
  end if;
  if v_shipping < 0 or v_tax < 0 or v_discount < 0 or v_fees < 0 then
    raise exception 'Kargo, vergi, indirim ve ücret eksi olamaz.';
  end if;
  -- Gün, mağaza takvimine (New York) göre öğlen sabitlenir: ay sınırında
  -- reklam paylaştırması ve dönem süzgeçleri doğru aya düşer.
  v_order_date := ((p->>'order_date')::date + time '12:00') at time zone 'America/New_York';

  for it in select * from jsonb_array_elements(p->'items') loop
    v_qty := coalesce((it->>'quantity')::integer, 1);
    v_unit := coalesce((it->>'unit_price_cents')::integer, 0);
    if nullif(trim(it->>'title'), '') is null then
      raise exception 'Her kalemin adı olmalı.';
    end if;
    if v_qty < 1 or v_qty > 10000 then
      raise exception 'Adet 1 ile 10000 arasında olmalı.';
    end if;
    if v_unit < 0 then
      raise exception 'Birim fiyat eksi olamaz.';
    end if;
    v_lines := v_lines + v_qty::bigint * v_unit;
  end loop;
  if v_discount > v_lines then
    raise exception 'İndirim kalem toplamından büyük olamaz.';
  end if;
  if v_lines + v_shipping + v_tax > 2000000000 then
    raise exception 'Tutar çok büyük.';
  end if;

  insert into public.sales
    (org_id, source, order_no, buyer_name, status, order_date, ship_country,
     item_total_cents, shipping_cents, tax_cents, discount_cents, etsy_fees_cents,
     grand_total_cents, currency, notes, created_by)
  values
    (v_org, 'manual',
     nullif(trim(p->>'order_no'), ''),
     nullif(trim(p->>'buyer_name'), ''),
     v_status, v_order_date,
     nullif(trim(p->>'ship_country'), ''),
     (v_lines - v_discount)::integer, v_shipping, v_tax, v_discount, v_fees,
     (v_lines - v_discount + v_shipping + v_tax)::integer,
     v_currency,
     nullif(trim(p->>'notes'), ''),
     auth.uid())
  returning id into v_sale;

  for it in select * from jsonb_array_elements(p->'items') loop
    v_qty := coalesce((it->>'quantity')::integer, 1);
    v_unit := coalesce((it->>'unit_price_cents')::integer, 0);
    v_product := nullif(it->>'product_id', '')::uuid;
    if v_product is not null and not exists (
      select 1 from public.products where id = v_product and org_id = v_org
    ) then
      raise exception 'Ürün bu mağazaya ait değil.';
    end if;
    insert into public.sale_items
      (org_id, sale_id, product_id, title, sku, quantity, unit_price_cents, line_total_cents, currency)
    values
      (v_org, v_sale, v_product,
       trim(it->>'title'),
       nullif(trim(it->>'sku'), ''),
       v_qty, v_unit, v_qty * v_unit, v_currency)
    returning id into v_item;
    v_item_ids := v_item_ids || v_item;
  end loop;

  return jsonb_build_object('sale_id', v_sale, 'item_ids', to_jsonb(v_item_ids));
end $$;

revoke all on function public.create_manual_sale(jsonb) from public, anon;
grant execute on function public.create_manual_sale(jsonb) to authenticated, service_role;

comment on function public.create_manual_sale(jsonb) is
  'Elle satış: sipariş + kalemler tek işlemde. item_total_cents indirim SONRASI nettir; kalem maliyetleri ayrı yoldan yazılır.';
