-- 0205: Sipariş takibi (üretim aşaması + üretici), ürün grupları (altın/gümüş),
--       kalem başına gümüş maliyeti ve aylık reklamın satışlara paylaştırılması
-- ---------------------------------------------------------------------------
-- Sahip talebi (2026-12-11): satılan her kalem üretim sürecinde izlensin,
-- üreticiye atansın, mağaza içinde gruplara (altın, gümüş) göre süzülsün;
-- her satışa altın, gümüş, işçilik vb. maliyet girilebilsin; aylık reklam
-- harcaması o ayın satışlarına maliyet olarak bölünsün (gelir payıyla).
--
-- Kurallar (docs/siparis-takibi.md):
--  * Para YALNIZ görünümde hesaplanır. `sale_item_pnl` aynı kolonlarla yerinde
--    değiştirilir, yeni kolonlar sona eklenir. `net_profit_cents` anlamını
--    korur (reklam ÖNCESİ); reklam sonrası `net_profit_after_ads_cents`.
--  * Reklam paylaştırması TÜRETİLİR, costs'a satır yazılmaz: aylık "reklam"
--    satırları ve İşletme Kârı RPC'si aynen çalışır, çift sayım olmaz.
--    Havuz = Etsy Ads (ledger prolist + prolist_refund) + elle girilen aylık
--    reklam (kategori reklam, source manual, siparişe bağlı değil).
--    Offsite Ads siparişin kendi ücretindedir (etsy_fees_cents), havuza girmez.
--  * Üretim verisi ayrı tabloda (`sale_item_production`): Etsy senkronu
--    sale_items'a yazarken aşama, üretici ve not silinemez.
--  * Aşama ve grup elle verilmemişse türetilir: 11.693 geçmiş kalem için
--    geri doldurma yok, audit gürültüsü yok.
--  * Üreticiler yalnız isimdir (giriş yapmazlar).

-- ── 1) costs.cost_kind: gümüş ─────────────────────────────────────────────
alter table public.costs drop constraint if exists costs_cost_kind_check;
alter table public.costs add constraint costs_cost_kind_check
  check (cost_kind in (
    'gold', 'silver', 'labor', 'gem', 'packaging',
    'shipping_label', 'return_label', 'other'
  ));

comment on column public.costs.cost_kind is
  'Kalem-başı maliyet türü: gold | silver | labor | gem | packaging | shipping_label | return_label | other. NULL = türsüz (aylık özet vb.).';

-- ── 2) Üreticiler (yalnız isim) ───────────────────────────────────────────
create table if not exists public.producers (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  role text not null default 'maker' check (role in ('maker', 'shipper', 'both')),
  phone text,
  note text,
  active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists producers_org_name_uq
  on public.producers (org_id, lower(name));

drop trigger if exists set_updated_at on public.producers;
create trigger set_updated_at before update on public.producers
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.producers;
create trigger audit after insert or update or delete on public.producers
  for each row execute function public.audit_trigger();

-- ── 3) Üretim aşamaları (mağaza başına düzenlenebilir) ────────────────────
create table if not exists public.production_stages (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  key text not null,
  label text not null check (length(trim(label)) > 0),
  kind text not null check (kind in ('todo', 'doing', 'done', 'cancelled')),
  sort_order integer not null default 0,
  color text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (org_id, key)
);
create index if not exists production_stages_org_kind_idx
  on public.production_stages (org_id, kind, sort_order);

drop trigger if exists set_updated_at on public.production_stages;
create trigger set_updated_at before update on public.production_stages
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.production_stages;
create trigger audit after insert or update or delete on public.production_stages
  for each row execute function public.audit_trigger();

-- ── 4) Ürün grupları (altın, gümüş, ...) ──────────────────────────────────
create table if not exists public.product_groups (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  color text,
  include_keywords text[] not null default '{}',
  exclude_keywords text[] not null default '{}',
  is_fallback boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists product_groups_org_name_uq
  on public.product_groups (org_id, lower(name));
-- Mağaza başına TEK yedek grup: eşleşmeyen her kalem oraya düşer, böylece
-- grup toplamları her zaman mağaza toplamına eşittir.
create unique index if not exists product_groups_one_fallback_uq
  on public.product_groups (org_id) where is_fallback;

drop trigger if exists set_updated_at on public.product_groups;
create trigger set_updated_at before update on public.product_groups
  for each row execute function public.set_updated_at();
drop trigger if exists audit on public.product_groups;
create trigger audit after insert or update or delete on public.product_groups
  for each row execute function public.audit_trigger();

alter table public.products
  add column if not exists group_id uuid references public.product_groups(id) on delete set null;
alter table public.sale_items
  add column if not exists group_id uuid references public.product_groups(id) on delete set null;

comment on column public.products.group_id is
  'Elle atanmış ürün grubu. NULL = anahtar kelime kuralıyla türetilir (sale_item_ops).';
comment on column public.sale_items.group_id is
  'Kalem için elle grup (ürüne bağlı olmayan ya da ürününden farklı gruplanan kalem). Ürün grubunu ezer.';

-- ── 5) Kalem başına üretim durumu ─────────────────────────────────────────
create table if not exists public.sale_item_production (
  sale_item_id uuid primary key references public.sale_items(id) on delete cascade,
  org_id uuid not null references public.organizations(id) on delete cascade,
  stage_id uuid references public.production_stages(id) on delete set null,
  producer_id uuid references public.producers(id) on delete set null,
  shipper_id uuid references public.producers(id) on delete set null,
  due_date date,
  note text,
  updated_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists sale_item_production_org_stage_idx
  on public.sale_item_production (org_id, stage_id);
create index if not exists sale_item_production_producer_idx
  on public.sale_item_production (producer_id) where producer_id is not null;

-- Aşama / üretici geçmişi: yalnız ekleme. Süre ölçümleri buradan okunur.
-- sale_item_production'da genel audit trigger'ı BİLEREK yok (audit_log
-- şişmesi, 2026-10 dersi); şirket hafızası bu tablodur.
create table if not exists public.sale_item_stage_events (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  sale_item_id uuid not null references public.sale_items(id) on delete cascade,
  from_stage_id uuid references public.production_stages(id) on delete set null,
  to_stage_id uuid references public.production_stages(id) on delete set null,
  from_producer_id uuid references public.producers(id) on delete set null,
  to_producer_id uuid references public.producers(id) on delete set null,
  changed_by uuid references auth.users(id) on delete set null,
  changed_at timestamptz not null default now()
);
create index if not exists sale_item_stage_events_item_idx
  on public.sale_item_stage_events (sale_item_id, changed_at);
create index if not exists sale_item_stage_events_org_idx
  on public.sale_item_stage_events (org_id, changed_at desc);

-- ── 6) RLS ────────────────────────────────────────────────────────────────
alter table public.producers enable row level security;
alter table public.production_stages enable row level security;
alter table public.product_groups enable row level security;
alter table public.sale_item_production enable row level security;
alter table public.sale_item_stage_events enable row level security;

do $$
declare t text;
begin
  foreach t in array array['producers', 'production_stages', 'product_groups'] loop
    execute format('drop policy if exists %I on public.%I', t || '_select', t);
    execute format('create policy %I on public.%I for select to authenticated using (org_id = public.current_org_id())', t || '_select', t);
    execute format('drop policy if exists %I on public.%I', t || '_insert', t);
    execute format('create policy %I on public.%I for insert to authenticated with check (org_id = public.current_org_id())', t || '_insert', t);
    execute format('drop policy if exists %I on public.%I', t || '_update', t);
    execute format('create policy %I on public.%I for update to authenticated using (org_id = public.current_org_id()) with check (org_id = public.current_org_id())', t || '_update', t);
    execute format('drop policy if exists %I on public.%I', t || '_delete', t);
    execute format('create policy %I on public.%I for delete to authenticated using (org_id = public.current_org_id() and public.current_org_role() in (''owner'', ''admin''))', t || '_delete', t);
  end loop;
end $$;

drop policy if exists sale_item_production_select on public.sale_item_production;
create policy sale_item_production_select on public.sale_item_production
  for select to authenticated using (org_id = public.current_org_id());
drop policy if exists sale_item_production_write on public.sale_item_production;
create policy sale_item_production_write on public.sale_item_production
  for all to authenticated
  using (org_id = public.current_org_id())
  with check (
    org_id = public.current_org_id()
    and exists (
      select 1 from public.sale_items si
      where si.id = sale_item_id and si.org_id = public.current_org_id()
    )
  );

drop policy if exists sale_item_stage_events_select on public.sale_item_stage_events;
create policy sale_item_stage_events_select on public.sale_item_stage_events
  for select to authenticated using (org_id = public.current_org_id());
drop policy if exists sale_item_stage_events_insert on public.sale_item_stage_events;
create policy sale_item_stage_events_insert on public.sale_item_stage_events
  for insert to authenticated with check (org_id = public.current_org_id());

grant select, insert, update, delete on
  public.producers, public.production_stages, public.product_groups,
  public.sale_item_production to authenticated;
grant select, insert on public.sale_item_stage_events to authenticated;
grant all on
  public.producers, public.production_stages, public.product_groups,
  public.sale_item_production, public.sale_item_stage_events to service_role;

-- ── 7) Aylık reklam havuzu ────────────────────────────────────────────────
-- Ay = mağaza takvimi (America/New_York; panelin dayKeyNY çerçevesi).
-- Etsy Ads harcaması ledger'da eksi tutardır; havuzda artı gösterilir.
create or replace view public.ads_month_pool
with (security_invoker = on) as
select
  x.org_id,
  x.currency,
  x.month,
  sum(x.cents)::bigint                                   as pool_cents,
  coalesce(sum(x.cents) filter (where x.src = 'etsy_ads'), 0)::bigint as etsy_ads_cents,
  coalesce(sum(x.cents) filter (where x.src = 'manual'), 0)::bigint   as manual_cents
from (
  select
    le.org_id,
    coalesce(le.currency, 'USD') as currency,
    date_trunc('month',
      coalesce(le.entry_date, to_timestamp(le.created_timestamp)) at time zone 'America/New_York'
    )::date as month,
    (-le.amount_cents)::bigint as cents,
    'etsy_ads'::text as src
  from public.etsy_ledger_entries le
  where le.ledger_type in ('prolist', 'prolist_refund')
  union all
  select
    c.org_id,
    c.currency,
    date_trunc('month', c.cost_date)::date as month,
    c.amount_cents::bigint as cents,
    'manual'::text as src
  from public.costs c
  join public.cost_categories cc on cc.id = c.category_id
  where cc.key = 'reklam'
    and c.source = 'manual'
    and c.sale_id is null
    and c.sale_item_id is null
) x
group by x.org_id, x.currency, x.month;

comment on view public.ads_month_pool is
  'Mağaza × ay reklam havuzu: Etsy Ads (ledger prolist + iadesi) + elle girilen aylık reklam. Offsite Ads dahil DEĞİL (siparişin kendi ücretinde).';
grant select on public.ads_month_pool to authenticated, service_role;

-- ── 8) sale_item_pnl: gümüş + reklam payı (0174 gövdesi, yerinde) ─────────
-- Üretim: scratchpad üreteci 0174'teki görünümü okur ve yalnız şu noktalara
-- dokunur: gümüş türü, kalem seviyesinde "diğer", COGS/toplam/net ifadelerine
-- gümüş, sona eklenen kolonlar ve reklam paylaştırma CTE'leri.
