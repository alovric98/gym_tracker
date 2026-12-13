-- Gym Tracker: one row per exercise per account. Run once in Supabase SQL Editor.
create table if not exists public.exercises (
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  id         text not null,
  data       jsonb not null,          -- {group, name, note, order, log: [{w, r, d}]}
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.exercises enable row level security;

drop policy if exists "own rows" on public.exercises;
create policy "own rows" on public.exercises
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.exercises to authenticated;
revoke all on public.exercises from anon;
