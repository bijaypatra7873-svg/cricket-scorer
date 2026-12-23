-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run
create table if not exists public.rooms (
  id text primary key check (length(id) >= 8),
  data jsonb not null,
  rev bigint not null default 1,
  updated_at timestamptz not null default now()
);
alter table public.rooms enable row level security;
grant select, insert, update on public.rooms to anon;

-- Each request must send the secret room code in the x-room header.
-- A phone can only read/write the room whose code it knows (nobody can list other rooms).
drop policy if exists "room read" on public.rooms;
drop policy if exists "room insert" on public.rooms;
drop policy if exists "room update" on public.rooms;
create policy "room read"   on public.rooms for select to anon using (id = (current_setting('request.headers', true)::json ->> 'x-room'));
create policy "room insert" on public.rooms for insert to anon with check (id = (current_setting('request.headers', true)::json ->> 'x-room'));
create policy "room update" on public.rooms for update to anon using (id = (current_setting('request.headers', true)::json ->> 'x-room')) with check (id = (current_setting('request.headers', true)::json ->> 'x-room'));
