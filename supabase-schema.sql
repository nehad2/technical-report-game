-- Create the shared classroom leaderboard table in Supabase SQL Editor.
-- Scores and display names are public to anyone who can reach the Pages site.
create table if not exists public.technical_report_scores (
  id uuid primary key default gen_random_uuid(),
  display_name text not null check (char_length(btrim(display_name)) between 1 and 40),
  score integer not null check (score between 0 and 18),
  max_score integer not null default 18 check (max_score = 18),
  percentage integer not null check (percentage between 0 and 100),
  levels integer[] not null,
  created_at timestamptz not null default now(),
  check (
    array_length(levels, 1) = 5
    and levels[1] between 0 and 5
    and levels[2] between 0 and 4
    and levels[3] between 0 and 3
    and levels[4] between 0 and 3
    and levels[5] between 0 and 3
    and score = levels[1] + levels[2] + levels[3] + levels[4] + levels[5]
    and percentage = round(score * 100.0 / 18)
  )
);

alter table public.technical_report_scores enable row level security;
grant select, insert on public.technical_report_scores to anon;

drop policy if exists "Public can view leaderboard scores" on public.technical_report_scores;
create policy "Public can view leaderboard scores"
on public.technical_report_scores for select
to anon using (true);

drop policy if exists "Public can submit valid leaderboard scores" on public.technical_report_scores;
create policy "Public can submit valid leaderboard scores"
on public.technical_report_scores for insert
to anon with check (
  char_length(btrim(display_name)) between 1 and 40
  and score between 0 and 18
  and max_score = 18
  and percentage between 0 and 100
  and array_length(levels, 1) = 5
  and levels[1] between 0 and 5
  and levels[2] between 0 and 4
  and levels[3] between 0 and 3
  and levels[4] between 0 and 3
  and levels[5] between 0 and 3
  and score = levels[1] + levels[2] + levels[3] + levels[4] + levels[5]
  and percentage = round(score * 100.0 / 18)
);
-- No public update or delete policy is defined. Manage/reset shared scores in Supabase.
