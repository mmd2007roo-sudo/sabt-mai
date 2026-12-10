-- Finora Cloud: run this once in Supabase Dashboard > SQL Editor
create table if not exists public.finora_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.finora_data enable row level security;

-- A signed-in user can only read and change their own Finora record.
drop policy if exists "Users can read own Finora data" on public.finora_data;
create policy "Users can read own Finora data"
  on public.finora_data for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own Finora data" on public.finora_data;
create policy "Users can insert own Finora data"
  on public.finora_data for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own Finora data" on public.finora_data;
create policy "Users can update own Finora data"
  on public.finora_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Account deletion: lets a signed-in user delete their own account (and, through
-- the cascade above, their Finora data). Run this once as well.
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
