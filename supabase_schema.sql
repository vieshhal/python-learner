-- Run this SQL in Supabase -> SQL Editor -> New Query

create table if not exists public.app_users (
  id text primary key,
  name text not null,
  email text not null unique,
  pass_hash text not null,
  role text not null default 'user' check (role in ('admin', 'user')),
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  created_at timestamptz not null default now()
);

create table if not exists public.user_progress (
  user_id text primary key references public.app_users(id) on delete cascade,
  lesson_id text not null default 'l1_1',
  completed jsonb not null default '[]'::jsonb,
  bookmarks jsonb not null default '[]'::jsonb,
  quiz_answers jsonb not null default '{}'::jsonb,
  daily_minutes integer not null default 30,
  updated_at timestamptz not null default now()
);

-- Demo-friendly RLS policies for quick Netlify static deployment
-- NOTE: For production security, migrate auth to Supabase Auth (auth.users) and lock policies to auth.uid().
alter table public.app_users enable row level security;
alter table public.user_progress enable row level security;

drop policy if exists "allow_anon_users" on public.app_users;
create policy "allow_anon_users" on public.app_users for all to anon using (true) with check (true);

drop policy if exists "allow_anon_progress" on public.user_progress;
create policy "allow_anon_progress" on public.user_progress for all to anon using (true) with check (true);
