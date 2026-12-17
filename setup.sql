-- APEX web app: one-time Supabase setup
-- Run this once in Supabase Dashboard -> SQL Editor -> New query -> Run.
-- Project: https://qygsggrbjpltafarypel.supabase.co
-- Safe to re-run.

create table if not exists public.apex_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.apex_state enable row level security;

-- Each logged-in user can only see / create / change their own row.
drop policy if exists "apex_state_select_own" on public.apex_state;
create policy "apex_state_select_own"
  on public.apex_state for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "apex_state_insert_own" on public.apex_state;
create policy "apex_state_insert_own"
  on public.apex_state for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "apex_state_update_own" on public.apex_state;
create policy "apex_state_update_own"
  on public.apex_state for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
