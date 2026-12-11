create role authenticated; create role anon; create role service_role;
create schema auth;
create table auth.users (id uuid primary key default gen_random_uuid());
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('app.uid', true), '')::uuid $$;
create table public.organizations (id uuid primary key default gen_random_uuid(), name text, default_currency text not null default 'USD');
create function public.current_org_id() returns uuid language sql stable as $$ select nullif(current_setting('app.org', true), '')::uuid $$;
create function public.current_org_role() returns text language sql stable as $$ select 'owner'::text $$;
create function public.set_updated_at() returns trigger language plpgsql as $$ begin new.updated_at = now(); return new; end $$;
create function public.audit_trigger() returns trigger language plpgsql as $$ begin return coalesce(new, old); end $$;
create table public.products (id uuid primary key default gen_random_uuid(), org_id uuid not null, title text not null, materials text[], image_url text);
create table public.sales (id uuid primary key default gen_random_uuid(), org_id uuid not null, source text default 'etsy', order_no text, etsy_receipt_id bigint,
  order_date timestamptz not null, status text not null default 'completed', buyer_name text, ship_country text, discount_cents int not null default 0,
  shipping_cents int not null default 0, tax_cents int not null default 0, etsy_fees_cents int not null default 0, refunded_cents int not null default 0,
  refund_count int not null default 0, refunds_synced_at timestamptz, grand_total_cents int not null default 0, message_from_buyer text);
create table public.sale_items (id uuid primary key default gen_random_uuid(), org_id uuid not null, sale_id uuid not null references public.sales(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null, etsy_listing_id bigint, etsy_transaction_id bigint, title text, sku text, variations jsonb,
  quantity int not null default 1, unit_price_cents int not null default 0, line_total_cents int not null default 0, shipping_cost_cents int not null default 0,
  shipped_at timestamptz, returned_at timestamptz, recovered_cents int not null default 0, currency text not null default 'USD', expected_ship_date date);
create table public.cost_categories (id uuid primary key default gen_random_uuid(), org_id uuid not null, key text not null, label_tr text);
create table public.costs (id uuid primary key default gen_random_uuid(), org_id uuid not null, category_id uuid references public.cost_categories(id),
  amount_cents int not null, currency text not null default 'USD', cost_date date not null default current_date, sale_id uuid, sale_item_id uuid,
  source text not null default 'manual', cost_kind text constraint costs_cost_kind_check check (cost_kind in ('gold','labor','gem','packaging','shipping_label','return_label','other')));
create table public.etsy_ledger_entries (id uuid primary key default gen_random_uuid(), org_id uuid not null, ledger_type text, amount_cents bigint, currency text,
  created_timestamp bigint, entry_date timestamptz);
grant usage on schema public, auth to authenticated, service_role;
grant select, insert, update, delete on all tables in schema public to authenticated;
