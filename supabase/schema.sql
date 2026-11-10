-- Lotes da Semana — schema
-- Run in the Supabase SQL Editor (or psql) before seed.sql.

-- ---------- Types ----------
create type roast_level as enum ('clara', 'media_clara', 'media', 'media_escura', 'escura');
create type process_type as enum ('natural', 'lavado', 'cereja_descascado', 'honey', 'fermentado', 'anaerobico', 'outro');

-- array_to_string is STABLE, so generated columns can't call it directly.
-- For text[] it is safe to treat as immutable.
create or replace function public.immutable_array_to_string(arr text[], sep text)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$ select pg_catalog.array_to_string(arr, sep) $$;

-- ---------- Tables ----------
create table public.roasters (
  id               bigint generated always as identity primary key,
  name             text not null unique,
  city             text,
  state            char(2),
  website          text,
  ships_nationwide boolean not null default true,
  created_at       timestamptz not null default now()
);

create table public.lots (
  id                bigint generated always as identity primary key,
  roaster_id        bigint not null references public.roasters (id) on delete cascade,
  name              text not null,
  producer          text,
  farm              text,
  region            text,
  state             char(2),
  country           text not null default 'Brasil',
  variety           text,
  process           process_type not null,
  roast             roast_level not null,
  sca_score         numeric(4,1) check (sca_score between 80 and 100),
  tasting_notes     text[] not null default '{}',
  brew_methods      text[] not null default '{}',   -- 'v60', 'aeropress', 'espresso', 'prensa'
  weight_g          integer check (weight_g > 0),
  price_brl         numeric(8,2) check (price_brl > 0),
  url               text,
  available         boolean not null default true,
  beginner_friendly boolean not null default false,
  last_checked_at   timestamptz not null default now(),
  created_at        timestamptz not null default now(),
  -- Portuguese full-text search over the fields people actually type
  fts tsvector generated always as (
    to_tsvector(
      'portuguese'::regconfig,
      coalesce(name, '') || ' ' ||
      coalesce(producer, '') || ' ' ||
      coalesce(farm, '') || ' ' ||
      coalesce(region, '') || ' ' ||
      coalesce(variety, '') || ' ' ||
      public.immutable_array_to_string(tasting_notes, ' ')
    )
  ) stored
);

create index lots_roaster_id_idx   on public.lots (roaster_id);
create index lots_fts_idx          on public.lots using gin (fts);
create index lots_brew_methods_idx on public.lots using gin (brew_methods);
create index lots_available_checked_idx on public.lots (last_checked_at desc) where available;

-- ---------- View: this week's lots ----------
-- Only lots confirmed in stock in the last 7 days, with the roaster joined
-- and price normalised per 100 g so different bag sizes compare fairly.
-- security_invoker makes the view respect the RLS policies of the base tables.
create view public.lotes_da_semana
with (security_invoker = true) as
select
  l.id,
  l.name,
  l.producer,
  l.farm,
  l.region,
  l.state,
  l.variety,
  l.process,
  l.roast,
  l.sca_score,
  l.tasting_notes,
  l.brew_methods,
  l.weight_g,
  l.price_brl,
  round(l.price_brl / l.weight_g * 100, 2) as price_per_100g,
  l.url,
  l.beginner_friendly,
  l.last_checked_at,
  l.fts,
  r.id               as roaster_id,
  r.name             as roaster_name,
  r.city             as roaster_city,
  r.state            as roaster_state,
  r.ships_nationwide
from public.lots l
join public.roasters r on r.id = l.roaster_id
where l.available
  and l.last_checked_at >= now() - interval '7 days';

-- ---------- Row Level Security ----------
-- Public, read-only catalogue: anyone can read, nobody can write with the anon key.
alter table public.roasters enable row level security;
alter table public.lots     enable row level security;

create policy "Public can read roasters"
  on public.roasters for select
  to anon, authenticated
  using (true);

create policy "Public can read lots"
  on public.lots for select
  to anon, authenticated
  using (true);

grant select on public.lotes_da_semana to anon, authenticated;
