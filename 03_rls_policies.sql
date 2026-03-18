alter table public.songs enable row level security;
alter table public.voters enable row level security;
alter table public.votes enable row level security;
alter table public.judges enable row level security;
alter table public.submissions enable row level security;

-- Public read access for songs and judges
create policy if not exists "public can read semifinalist songs"
on public.songs for select
using (true);

create policy if not exists "public can read judges"
on public.judges for select
using (true);

-- Public insert for voters and votes (tighten later when auth is fully enforced)
create policy if not exists "public can insert voters"
on public.voters for insert
with check (true);

create policy if not exists "public can insert votes"
on public.votes for insert
with check (true);

-- Public insert for submissions
create policy if not exists "public can insert submissions"
on public.submissions for insert
with check (accepted_rules = true);

-- Optional: allow authenticated users to read their own voter row later
-- create policy "authenticated can read own voter row"
-- on public.voters for select
-- using (auth.email() = email);
