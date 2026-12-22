# Lotes da Semana

A neutral index of Brazilian specialty coffee lots that are actually in stock this week, aimed at people brewing filter coffee at home (V60, AeroPress).

Specialty coffee in Brazil is sold through hundreds of small roasters, each with its own e-commerce and lots that sell out in days. There is no single place to see what is available right now, compare prices fairly across bag sizes, or get a starting point if you are new to it. This prototype is the first step.

> **Note:** all roasters, lots and prices in `supabase/seed.sql` are fictional. Regions and varieties are real.

## What it does

- **"Estou começando" (beginners):** two questions (brew method, taste preference) and three suggestions, prioritising easy-going lots.
- **"Explorar lotes" (enthusiasts):** Portuguese full-text search over tasting notes, variety, region and producer, plus filters by brew method, process and roast, and sorting by price per 100 g or SCA score.
- Only lots confirmed in stock in the last 7 days are shown.

## How it's built

A static page (`index.html`) talking straight to Supabase with `supabase-js`. No backend server: the logic lives in Postgres.

| Piece | Where |
|---|---|
| Tables `roasters` and `lots`, enums for process and roast level | `supabase/schema.sql` |
| Full-text search: generated `tsvector` column with the `portuguese` config + GIN index | `lots.fts` |
| Weekly catalogue: view `lotes_da_semana` (in stock, checked ≤ 7 days, roaster joined, price normalised per 100 g) | `security_invoker = true`, so it respects RLS |
| Public, read-only API: Row Level Security with select-only policies for `anon` | bottom of `schema.sql` |
| Array filters (`brew_methods @> '{v60}'`) with a GIN index | `lots_brew_methods_idx` |

One detail worth noting: `array_to_string` is `STABLE`, so it can't be used directly in a generated column. The schema wraps it in an `IMMUTABLE` SQL function to index tasting notes for search.

## Run it

1. Create a free project at [supabase.com](https://supabase.com).
2. In **SQL Editor**, run `supabase/schema.sql`, then `supabase/seed.sql`.
3. Copy the project URL and the anon/publishable key into `config.js`.
4. Open `index.html` locally or publish with GitHub Pages.

### When the database is asleep

Free Supabase projects pause when idle, and the sample dates eventually leave the 7-day window. In either case the page falls back to `demo-data.js`, a local copy of the same fictional lots, and says so above the results. To go back to live data, restore the project in the Supabase dashboard and run `supabase/refresh-dates.sql`.

## Next steps

- Daily availability check per roaster with a Supabase Edge Function scheduled by `pg_cron`, updating `available` and `last_checked_at`.
- Real roaster onboarding, starting with filter-focused roasters that ship nationwide.
- Brewing guides per lot (grind and ratio for V60 and AeroPress).
