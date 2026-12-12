-- Weltkarte: database setup for Supabase.
-- Paste everything into Supabase > SQL Editor > New query, then press Run. Run it once.

create table if not exists public.people (
  id    text primary key,
  owner uuid default auth.uid() references auth.users(id) on delete set null,
  n     text not null,
  c     text not null,
  t     bigint
);

create table if not exists public.visits (
  id    text primary key,
  owner uuid default auth.uid() references auth.users(id) on delete set null,
  p     text not null references public.people(id) on delete cascade,
  k     text not null check (k in ('country','city','wish')),
  c     text not null,
  n     text,
  lat   double precision,
  lng   double precision,
  t     bigint
);

alter table public.people enable row level security;
alter table public.visits enable row level security;

-- Everyone can see the map.
create policy "read people" on public.people for select using (true);
create policy "read visits" on public.visits for select using (true);

-- Whoever unlocked the page with the shared password may add, change and remove entries.
create policy "write people" on public.people for all to authenticated using (true) with check (true);
create policy "write visits" on public.visits for all to authenticated using (true) with check (true);

-- Let the website's roles use the tables (new Supabase projects don't do this automatically).
grant usage on schema public to anon, authenticated;
grant select on public.people, public.visits to anon, authenticated;
grant insert, update, delete on public.people, public.visits to authenticated;

-- Live updates for everyone who has the map open.
alter publication supabase_realtime add table public.people, public.visits;
