# 0205 local test kit

Throwaway Postgres 16 check for `supabase/migrations/0205_order_tracking_groups_ads.sql`.

```bash
createdb t && psql -d t -f supabase/tests/0205/stub.sql \
  && psql -d t -f supabase/migrations/0205_order_tracking_groups_ads.sql \
  && psql -d t -f supabase/tests/0205/data.sql
```

Expected on the synthetic data (run 2026-12-11, all held):
- November pool 15001 cents (Etsy Ads 10001 + manual 5000), allocated 15001, unallocated 0;
  item shares 12206 + 435 + 1305 + 1055; cancelled item 0; Offsite Ads row not in the pool.
- The order placed 2026-12-01 03:00 UTC belongs to November (New York calendar).
- Silver 3000 enters COGS of the silver item; "Rhodium Plated 925 Sterling Silver" resolves to Gümüş.
- December pool 2000 with no sales stays unallocated and is flagged provisional.

`gen_view.py` regenerates the migration: it reads the view body from 0174 and patches only the
silver, item level other, appended columns and ads allocation points (`0205_head.sql`,
`0205_tail.sql` are the hand written parts). Run it from the repo root.

NOT YET APPLIED to the live database as of 2026-12-11: the Supabase connector lost project
access mid session. Before applying, take the seal in `docs/siparis-takibi.md`.
