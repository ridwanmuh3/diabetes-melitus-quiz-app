-- Setup sekali di dashboard Supabase (PLAN Fase 3a)
-- Jalankan di SQL Editor.

create table if not exists questions (
  id bigint generated always as identity primary key,
  text text not null,
  answers jsonb not null,
  correct_answer_index int not null,
  explanation text not null default '',
  image_url text not null default '',
  "order" int not null default 0
);

create table if not exists scores (
  id bigint generated always as identity primary key,
  username varchar(50) not null,
  score int not null check (score >= 0 and score <= 100),
  correct_count int not null default 0,
  wrong_count int not null default 0,
  total int not null default 10,
  created_at timestamptz not null default now(),
  constraint username_not_blank check (char_length(trim(username)) >= 2)
);

alter table questions enable row level security;
alter table scores enable row level security;

drop policy if exists "questions select public" on questions;
create policy "questions select public" on questions for select using (true);

drop policy if exists "scores select public" on scores;
create policy "scores select public" on scores for select using (true);

drop policy if exists "scores insert public" on scores;
create policy "scores insert public" on scores for insert with check (
  char_length(trim(username)) >= 2
  and score >= 0 and score <= 100
  and lower(trim(username)) not in ('__probe__', 'probe', 'admin', 'test', 'null', 'undefined')
);

-- Bersihkan baris probe bila masih ada:
-- delete from scores where lower(trim(username)) in ('__probe__', 'probe', 'test');

-- Isi tabel questions sekali dari src/data/questions.js
-- (kolom "order" = index soal mulai 0).
