create table public.entries (
 id uuid primary key, owner uuid not null references auth.users(id) on delete cascade,
 kind text not null check(kind in ('task','shopping')), title text not null check(length(trim(title)) between 1 and 140),
 day text not null default '', time text not null default '', done boolean not null default false,
 created_at timestamptz not null default now()
);
create index entries_owner on public.entries(owner);
alter table public.entries enable row level security;
revoke all on public.entries from anon, authenticated;
grant select, insert, update, delete on public.entries to authenticated;
create policy own_entries on public.entries for all to authenticated
using ((select auth.uid()) = owner) with check ((select auth.uid()) = owner);
alter publication supabase_realtime add table public.entries;
