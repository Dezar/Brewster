-- Run once in the Supabase SQL Editor.
-- Visitors can add rows but cannot read, change or delete anything.
create table if not exists public.merch_interest (
  id bigint generated always as identity primary key,
  design text not null,          -- badge key, "keg-backpack-k6", or "notify-me"
  email text,                    -- only set for "notify-me"
  is_21_plus boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.merch_interest enable row level security;
create policy "anyone can add interest" on public.merch_interest
  for insert to anon with check (true);
