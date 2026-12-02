create table if not exists public.scores (
  id uuid primary key references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 16),
  best integer not null check (best >= 0 and best < 100000),
  at bigint not null default 0
);
alter table public.scores enable row level security;
create policy "ai cung xem duoc" on public.scores for select using (true);
create policy "tu ghi diem cua minh" on public.scores for insert with check (auth.uid() = id);
create policy "tu sua diem cua minh" on public.scores for update using (auth.uid() = id) with check (auth.uid() = id);
grant usage on schema public to anon, authenticated;
grant select on public.scores to anon, authenticated;
grant insert, update on public.scores to authenticated;
