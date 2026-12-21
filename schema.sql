create table if not exists quizzes (
  id bigint generated always as identity primary key,
  title text not null, subject text, author text,
  created_at timestamptz default now()
);
create table if not exists questions (
  id bigint generated always as identity primary key,
  quiz_id bigint references quizzes(id) on delete cascade,
  content text not null, options jsonb not null,
  correct int not null, explanation text
);
create table if not exists results (
  id bigint generated always as identity primary key,
  quiz_id bigint references quizzes(id) on delete cascade,
  player text not null, score int not null, total int not null,
  created_at timestamptz default now()
);
alter table quizzes   enable row level security;
alter table questions enable row level security;
alter table results   enable row level security;
drop policy if exists "read quizzes"   on quizzes;   create policy "read quizzes"   on quizzes   for select using (true);
drop policy if exists "add quizzes"    on quizzes;   create policy "add quizzes"    on quizzes   for insert with check (true);
drop policy if exists "read questions" on questions; create policy "read questions" on questions for select using (true);
drop policy if exists "add questions"  on questions; create policy "add questions"  on questions for insert with check (true);
drop policy if exists "read results"   on results;   create policy "read results"   on results   for select using (true);
drop policy if exists "add results"    on results;   create policy "add results"    on results   for insert with check (true);
notify pgrst, 'reload schema';
