-- Run once in Supabase > SQL Editor to allow Chin Up scores.
-- For Chin Up, the secs column holds the mission's points (higher is better).
alter table public.results drop constraint if exists results_game_check;
alter table public.results add constraint results_game_check
  check (game in ('stars','halves','trail','glow','tumble','chin'));
