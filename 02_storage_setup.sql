-- Run bucket creation in the Supabase dashboard if you prefer.
-- Suggested public buckets:
--   song-audio
--   song-artwork
--
-- Store resulting public URLs in:
--   songs.audio_url
--   songs.artwork_url
--   submissions.audio_url
--   submissions.artwork_url

alter table public.submissions
  add column if not exists storage_audio_path text,
  add column if not exists storage_artwork_path text;

alter table public.songs
  add column if not exists storage_audio_path text,
  add column if not exists storage_artwork_path text;
