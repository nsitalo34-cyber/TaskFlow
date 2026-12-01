create table if not exists public.tasks (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 title text not null check (char_length(trim(title)) between 1 and 200),
 completed boolean not null default false,
 created_at timestamptz not null default now()
);
alter table public.tasks enable row level security;
revoke all on public.tasks from anon;
grant select, insert, update, delete on public.tasks to authenticated;
drop policy if exists own_tasks on public.tasks;
create policy own_tasks on public.tasks for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
