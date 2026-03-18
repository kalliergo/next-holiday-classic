insert into public.judges (name, role, image_url)
values
  ('To be determined', 'Description', 'https://via.placeholder.com/800x900?text=To+be+determined'),
  ('To be determined', 'Description', 'https://via.placeholder.com/800x900?text=To+be+determined'),
  ('To be determined', 'Description', 'https://via.placeholder.com/800x900?text=To+be+determined')
on conflict do nothing;

insert into public.songs (title, artist, genre, description, audio_url, week_label, status, duration)
values
  ('To be determined', 'To be determined', 'To be determined', 'To be determined', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', 'Week 1', 'semifinalist', '0:00'),
  ('To be determined', 'To be determined', 'To be determined', 'To be determined', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', 'Week 1', 'semifinalist', '0:00'),
  ('To be determined', 'To be determined', 'To be determined', 'To be determined', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', 'Week 1', 'semifinalist', '0:00')
on conflict do nothing;
