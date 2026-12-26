-- TRAUMA BAY CASE 001: Supabase setup
-- Run this entire script in Supabase > SQL Editor.
-- This is a lightweight teaching-game prototype. Do not use it for patient-identifiable data.

create table if not exists public.tb_games (
  code text primary key,
  status text not null default 'lobby' check (status in ('lobby','live','finished')),
  current_q integer not null default 0 check (current_q between 0 and 9),
  revealed boolean not null default false,
  host_pin text,
  created_at timestamptz not null default now()
);

create table if not exists public.tb_players (
  id uuid primary key default gen_random_uuid(),
  game_code text not null references public.tb_games(code) on delete cascade,
  name text not null,
  score integer not null default 0,
  lives integer not null default 3 check (lives between 0 and 3),
  joined_at timestamptz not null default now()
);

create table if not exists public.tb_answers (
  id uuid primary key default gen_random_uuid(),
  game_code text not null references public.tb_games(code) on delete cascade,
  player_id uuid not null references public.tb_players(id) on delete cascade,
  question_no integer not null check (question_no between 0 and 9),
  choice integer not null check (choice between 0 and 3),
  correct boolean not null,
  elapsed_ms integer not null default 0,
  points integer not null default 0,
  created_at timestamptz not null default now(),
  unique(player_id, question_no)
);

alter table public.tb_games enable row level security;
alter table public.tb_players enable row level security;
alter table public.tb_answers enable row level security;

-- Open policies for this small, anonymous classroom prototype.
-- Anyone with the room code can join and see the room's scoreboard.
drop policy if exists "tb games read" on public.tb_games;
create policy "tb games read" on public.tb_games for select to anon using (true);
drop policy if exists "tb games create" on public.tb_games;
create policy "tb games create" on public.tb_games for insert to anon with check (true);
drop policy if exists "tb games update" on public.tb_games;
create policy "tb games update" on public.tb_games for update to anon using (true) with check (true);

drop policy if exists "tb players read" on public.tb_players;
create policy "tb players read" on public.tb_players for select to anon using (true);
drop policy if exists "tb players join" on public.tb_players;
create policy "tb players join" on public.tb_players for insert to anon with check (true);
drop policy if exists "tb players update" on public.tb_players;
create policy "tb players update" on public.tb_players for update to anon using (true) with check (true);

drop policy if exists "tb answers read" on public.tb_answers;
create policy "tb answers read" on public.tb_answers for select to anon using (true);
drop policy if exists "tb answers submit" on public.tb_answers;
create policy "tb answers submit" on public.tb_answers for insert to anon with check (true);

-- Enable realtime updates for the three tables.
do $$ begin
  alter publication supabase_realtime add table public.tb_games;
exception when duplicate_object then null;
end $$;
do $$ begin
  alter publication supabase_realtime add table public.tb_players;
exception when duplicate_object then null;
end $$;
do $$ begin
  alter publication supabase_realtime add table public.tb_answers;
exception when duplicate_object then null;
end $$;
