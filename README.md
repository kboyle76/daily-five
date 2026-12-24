# Daily Six

Six daily games — Stars, Halves, Trail, Glow, Tumble and Chin Up — with a family scoreboard.

**Chin Up** is a turn-based tactics game: three chinchillas defend their burrows from foxes, snakes and hawks.
One mission a day Monday–Saturday, a boss on Sunday. Bosses rotate weekly: Great Owl, Puma, Old Boa, Fox Matriarch. Injuries, fallen chinchillas and upgrades
carry through the week (stored per browser). Its score is points: burrows saved, +1 for the bonus goal, +3 for beating the boss.
Everyone gets the same puzzles each day (generated from the date), plus unlimited practice puzzles.

## Files
- `index.html` — the whole site (games, puzzle generators, word list).
- `config.js` — Supabase connection and the family passcode hash.
- `supabase.sql` — creates the scores table and its access rules.
- `migration-002-chin-up.sql` — run once if you created the table before Chin Up existed.

## Setup
1. **Supabase:** create a free project, open the SQL Editor, run `supabase.sql`.
2. **Config:** put the Project URL and anon public key into `config.js`, and the passcode hash
   (`printf '%s' 'yourpasscode' | shasum -a 256`; passcodes are not case-sensitive).
3. **Hosting:** Settings → Pages → Deploy from branch → `main` / root.
   Serving Pages from a private repo needs GitHub Pro (or Team/Enterprise).

## Notes
- The passcode screen keeps casual visitors out; it is not real security. The Pages URL is public.
- Each device picks a player name once; scores save automatically when a daily puzzle is solved.
- Progress and streaks are stored per browser; scores on the board are shared.
