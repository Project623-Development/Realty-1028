create table public.learning_backups (
  user_id uuid not null references auth.users(id) on delete cascade,
  device_id uuid not null,
  snapshot jsonb not null check (jsonb_typeof(snapshot) = 'object' and octet_length(snapshot::text) <= 250000),
  saved_at timestamptz not null default now(),
  primary key (user_id, device_id)
);
alter table public.learning_backups enable row level security;
revoke all on public.learning_backups from public, anon, authenticated;
grant select, insert, update on public.learning_backups to authenticated;
create policy own_read on public.learning_backups for select to authenticated using ((select auth.uid()) = user_id);
create policy own_insert on public.learning_backups for insert to authenticated with check ((select auth.uid()) = user_id);
create policy own_update on public.learning_backups for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
