# Daily Five

Five daily puzzles — Stars, Halves, Trail, Glow and Tumble — with a family scoreboard.
Everyone gets the same puzzles each day (generated from the date), plus unlimited practice puzzles.

## Files
- `index.html` — the whole site (games, puzzle generators, word list).
- `config.js` — Supabase connection and the family passcode hash.
- `supabase.sql` — creates the scores table and its access rules.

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
