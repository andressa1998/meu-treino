-- Rode isto no Supabase: SQL Editor → New query → colar → Run
create table if not exists public.user_data (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

-- cada usuário só enxerga e altera a própria linha
create policy "ler os proprios dados" on public.user_data
  for select to authenticated using (auth.uid() = user_id);
create policy "criar os proprios dados" on public.user_data
  for insert to authenticated with check (auth.uid() = user_id);
create policy "alterar os proprios dados" on public.user_data
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
