-- Rebuild helper (2026-12-11): the original database was deleted. Later migrations look shops
-- up by name; recreate the shop rows right after the Jade seed so their seeds land.
insert into public.organizations (name, slug, default_currency)
select v.name, v.slug, 'USD'
from (values
  ('EON', 'eon'),
  ('Ophir Gold USA', 'ophir-gold-usa'),
  ('by Artifact Studio Jewelry', 'by-artifact-studio-jewelry'),
  ('Seselka Home', 'seselka-home')
) v(name, slug)
where not exists (select 1 from public.organizations o where o.name = v.name);
