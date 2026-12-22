-- Moves the fictional sample dates back to the present, keeping the spacing of seed.sql.
-- Run it when the lots have aged out of the 7-day window of `lotes_da_semana`.
update public.lots
set last_checked_at = last_checked_at
  + (now() - interval '1 day' - (select max(last_checked_at) from public.lots));
