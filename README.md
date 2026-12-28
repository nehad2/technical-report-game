# Technical Report Writing Challenge

A browser-based, five-level technical report writing game for classroom use.

## Shared leaderboard setup

The game saves scores in the current browser until a shared backend is configured. To share scores across students:

1. Create a Supabase project.
2. The schema migration is in [`supabase/migrations`](supabase/migrations). If your GitHub connection does not apply migrations automatically, run [`supabase-schema.sql`](supabase-schema.sql) in the project SQL Editor. It enables public score reads and submissions, but not public edits or deletion.
3. Copy the project URL and anon/public key from Supabase API settings into [`leaderboard-config.js`](leaderboard-config.js). Never use a service-role key in this browser app.
4. Commit and push the config change; GitHub Pages will redeploy.

The shared leaderboard is public. Ask students to use initials or nicknames rather than full names. Scores are not authenticated, so this is appropriate for classroom practice—not high-stakes assessment.
