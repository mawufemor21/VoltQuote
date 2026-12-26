-- Run this once in your Supabase project's SQL Editor.
-- One private cloud backup row per authenticated installer.
create table if not exists public.quotes (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.quotes enable row level security;

drop policy if exists "Installers can read their own quote data" on public.quotes;
create policy "Installers can read their own quote data"
  on public.quotes for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Installers can insert their own quote data" on public.quotes;
create policy "Installers can insert their own quote data"
  on public.quotes for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Installers can update their own quote data" on public.quotes;
create policy "Installers can update their own quote data"
  on public.quotes for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Installers can delete their own quote data" on public.quotes;
create policy "Installers can delete their own quote data"
  on public.quotes for delete to authenticated
  using (auth.uid() = user_id);
