-- Run once in Supabase > SQL Editor.
create table if not exists public.results (
  player_id   text not null,
  player_name text not null check (char_length(player_name) between 1 and 24),
  date        text not null check (date ~ '^\d{4}-\d{2}-\d{2}$'),
  game        text not null check (game in ('stars','halves','trail','glow','tumble','chin')),
  secs        integer not null check (secs >= 0 and secs < 86400),
  hints       integer not null default 0 check (hints >= 0 and hints < 1000),
  created_at  timestamptz not null default now(),
  primary key (player_id, date, game)
);

alter table public.results enable row level security;

-- Anyone with the site can read scores and add a new score.
-- Nobody can edit or delete a score from the site (no update/delete policies).
drop policy if exists "read scores" on public.results;
create policy "read scores" on public.results for select to anon using (true);
drop policy if exists "add scores" on public.results;
create policy "add scores" on public.results for insert to anon with check (true);

grant select, insert on public.results to anon;
