-- Run in the Supabase SQL editor.
create table public.stickers (
  id bigint generated always as identity primary key,
  page int not null check (page >= 0),
  shape text not null check (shape in ('dallah','finjan','palm','camel','falcon','crescent','flame','tent','salt','pickup','dhab')),
  x real not null check (x between 0 and 1),
  y real not null check (y between 0 and 1),
  rot int not null check (rot between -12 and 12),
  created_at timestamptz not null default now()
);
alter table public.stickers enable row level security;
create policy "read" on public.stickers for select using (true);
-- no update/delete policies: nobody can edit or remove stickers with the anon key.
-- The one-per-browser limit is client-side only; add an edge-function rate limit before launch.

-- Inserts go through the add-sticker edge function (service role), which validates input
-- and allows 5 stickers per IP per 24h. Direct anon inserts are NOT allowed (no insert policy).
create table public.sticker_ips (
  id bigint generated always as identity primary key,
  ip_hash text not null,
  created_at timestamptz not null default now()
);
create index on public.sticker_ips (ip_hash, created_at);
alter table public.sticker_ips enable row level security; -- no policies: service role only
