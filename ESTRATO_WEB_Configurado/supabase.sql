-- ESTRATO: un taller privado por usuario; estado compatible con respaldos V1-V3.
create table if not exists public.estrato_taller (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  revision integer not null default 0 check (revision >= 0),
  updated_at timestamptz not null default now()
);
alter table public.estrato_taller enable row level security;
revoke all on table public.estrato_taller from public, anon, authenticated;
grant select, insert, update on table public.estrato_taller to authenticated;
drop policy if exists estrato_read on public.estrato_taller;
create policy estrato_read on public.estrato_taller for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists estrato_insert on public.estrato_taller;
create policy estrato_insert on public.estrato_taller for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists estrato_update on public.estrato_taller;
create policy estrato_update on public.estrato_taller for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
