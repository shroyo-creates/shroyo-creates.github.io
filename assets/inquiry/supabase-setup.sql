-- Inquiry box: run this once in Supabase → SQL Editor → New query → Run.
-- It creates the "messages" table and the rules for who can do what.

create table if not exists public.messages (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null check (char_length(name) between 1 and 100),
  email       text not null check (char_length(email) between 3 and 200
                                   and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  message     text not null check (char_length(message) between 1 and 5000)
);

-- Table-level permissions. Newer Supabase projects give website visitors no access to new
-- tables by default. Visitors (anon) may only INSERT; the logged-in account may also read and
-- delete. Row Level Security below then narrows reading and deleting to Shreya's account only.
-- Only these three columns: id and created_at are always filled in by the database.
grant insert (name, email, message) on public.messages to anon, authenticated;
grant select, delete on public.messages to authenticated;

-- Row Level Security: with it on, nobody can do anything unless a policy below allows it.
alter table public.messages enable row level security;

-- 1. Anyone visiting the site may SEND a message (insert), but never read one.
drop policy if exists "Anyone can send a message" on public.messages;
create policy "Anyone can send a message"
  on public.messages for insert
  to anon, authenticated
  with check (true);

-- 2. Only Shreya's logged-in account may READ messages.
drop policy if exists "Only Shreya can read messages" on public.messages;
create policy "Only Shreya can read messages"
  on public.messages for select
  to authenticated
  using ((auth.jwt() ->> 'email') = 'shreyaxpandey0609@gmail.com');

-- 3. Only Shreya's logged-in account may DELETE messages.
drop policy if exists "Only Shreya can delete messages" on public.messages;
create policy "Only Shreya can delete messages"
  on public.messages for delete
  to authenticated
  using ((auth.jwt() ->> 'email') = 'shreyaxpandey0609@gmail.com');
