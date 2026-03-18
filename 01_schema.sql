create extension if not exists pgcrypto;

create table if not exists public.songs (
  id uuid primary key default gen_random_uuid(),
  title text,
  artist text,
  genre text,
  description text,
  lyrics text,
  audio_url text,
  artwork_url text,
  week_label text,
  status text default 'submitted',
  duration text,
  created_at timestamptz default now()
);

create table if not exists public.voters (
  id uuid primary key default gen_random_uuid(),
  full_name text,
  email text unique,
  created_at timestamptz default now()
);

create table if not exists public.votes (
  id uuid primary key default gen_random_uuid(),
  voter_email text not null,
  song_id uuid references public.songs(id) on delete cascade,
  vote_round text not null,
  created_at timestamptz default now()
);

create table if not exists public.judges (
  id uuid primary key default gen_random_uuid(),
  name text,
  role text,
  image_url text,
  created_at timestamptz default now()
);

create table if not exists public.submissions (
  id uuid primary key default gen_random_uuid(),
  full_name text,
  email text,
  song_title text,
  genre text,
  description text,
  lyrics text,
  audio_url text,
  artwork_url text,
  accepted_rules boolean default false,
  created_at timestamptz default now()
);

create index if not exists idx_votes_voter_email on public.votes(voter_email);
create index if not exists idx_votes_song_id on public.votes(song_id);
create index if not exists idx_songs_week_status on public.songs(week_label, status);
