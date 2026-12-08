-- seals
select count(*) as n, md5(string_agg(sku||'|'||(properties->>'Karat')||'|'||(properties->>'Metal Color')||'|'||(properties->>'Ring Size')
  ||'|'||price_cents||'|'||to_char(weight_grams,'FM990.000'), E'\n' order by sku collate "C")) as variant_seal
from public.product_variants where org_id = '9d0336c0-8772-456d-a80c-a5f2cfe7bbd0' and sku like 'EON-HQ6-%';
