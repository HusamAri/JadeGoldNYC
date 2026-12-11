import re, sys
src = open('supabase/migrations/0174_sale_item_pnl.sql', encoding='utf-8').read()
a = src.index('create or replace view public.sale_item_pnl')
b = src.index('comment on view public.sale_item_pnl')
view = src[a:b].rstrip()
assert view.endswith('left join sale_costs sc on sc.sale_id = sh.sale_id;')

def rep(s, old, new, n=1):
    assert s.count(old) == n, (old, s.count(old))
    return s.replace(old, new)

# 1) silver + item-level other in item_kinds
view = rep(view,
 "    coalesce(max(case when cost_kind = 'labor' then coalesce(manual_cents, auto_cents) end), 0) as labor_cents,\n",
 "    coalesce(max(case when cost_kind = 'silver' then coalesce(manual_cents, auto_cents) end), 0) as silver_cents,\n"
 "    coalesce(max(case when cost_kind = 'labor' then coalesce(manual_cents, auto_cents) end), 0) as labor_cents,\n")
view = rep(view,
 "    bool_or(cost_kind = 'labor' and has_manual) as labor_manual,\n",
 "    bool_or(cost_kind = 'silver' and has_manual) as silver_manual,\n"
 "    bool_or(cost_kind = 'other' and has_manual) as other_manual,\n"
 "    bool_or(cost_kind = 'labor' and has_manual) as labor_manual,\n")
view = rep(view,
 "    bool_or(cost_kind = 'labor') as has_labor,\n",
 "    bool_or(cost_kind = 'silver') as has_silver,\n"
 "    bool_or(cost_kind = 'labor') as has_labor,\n")
# 2) silver joins COGS, total cost, net profit (three expressions)
view = rep(view,
 "coalesce(ik.gold_cents, 0) + coalesce(ik.labor_cents, 0)",
 "coalesce(ik.gold_cents, 0) + coalesce(ik.silver_cents, 0) + coalesce(ik.labor_cents, 0)", 3)
# 3) final select becomes CTE "base" with appended columns
view = rep(view, ")\nselect\n  sh.sale_item_id,", "),\nbase as (\nselect\n  sh.sale_item_id,")
view = rep(view,
 "  (sh.status in ('refunded', 'partially_refunded') and sh.refunds_synced_at is null) as refund_unknown\n",
 "  (sh.status in ('refunded', 'partially_refunded') and sh.refunds_synced_at is null) as refund_unknown,\n"
 "  -- 0205: gümüş + kalem seviyesinde 'diğer' (yeni kolonlar SONA eklenir)\n"
 "  coalesce(ik.silver_cents, 0)::integer   as silver_cents,\n"
 "  coalesce(ik.has_silver, false)          as has_silver,\n"
 "  coalesce(ik.silver_manual, false)       as silver_manual,\n"
 "  coalesce(ik.other_item_cents, 0)::integer as other_item_cents,\n"
 "  coalesce(ik.other_manual, false)        as other_manual\n")
view = rep(view, "left join sale_costs sc on sc.sale_id = sh.sale_id;",
"""left join sale_costs sc on sc.sale_id = sh.sale_id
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
join ads_rk k on k.sale_item_id = b.sale_item_id;""")

head = open('supabase/tests/0205/0205_head.sql', encoding='utf-8').read()
tail = open('supabase/tests/0205/0205_tail.sql', encoding='utf-8').read()
out = head.rstrip() + "\n\n" + view + "\n\n" + tail.lstrip()
for bad in ('—', '–'):
    pass
open('supabase/migrations/0205_order_tracking_groups_ads.sql', 'w', encoding='utf-8').write(out)
print(len(out.splitlines()), 'lines')
