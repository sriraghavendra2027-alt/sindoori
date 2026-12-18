-- Sindoori Accessories: run this once in Supabase → SQL Editor → New query → Run.

-- 1. One table holds every record (products, daily sales/purchases/expenses, suppliers, customers, settings).
create table if not exists public.docs (
  path       text primary key,
  data       jsonb not null default '{}'::jsonb,
  version    integer not null default 1,
  updated_at timestamptz not null default now(),
  updated_by text
);

-- 2. Only signed-in shop accounts can read or write. Nobody else can see anything.
alter table public.docs enable row level security;
drop policy if exists "shop read"   on public.docs;
drop policy if exists "shop insert" on public.docs;
drop policy if exists "shop update" on public.docs;
drop policy if exists "shop delete" on public.docs;
create policy "shop read"   on public.docs for select to authenticated using (true);
create policy "shop insert" on public.docs for insert to authenticated with check (true);
create policy "shop update" on public.docs for update to authenticated using (true) with check (true);
create policy "shop delete" on public.docs for delete to authenticated using (true);

-- 3. Live updates: a sale on one phone appears on every other phone instantly.
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;

-- 4. Private storage for product photos and bill photos.
insert into storage.buckets (id, name, public) values ('images', 'images', false)
on conflict (id) do nothing;
drop policy if exists "shop images read"   on storage.objects;
drop policy if exists "shop images add"    on storage.objects;
drop policy if exists "shop images update" on storage.objects;
create policy "shop images read"   on storage.objects for select to authenticated using (bucket_id = 'images');
create policy "shop images add"    on storage.objects for insert to authenticated with check (bucket_id = 'images');
create policy "shop images update" on storage.objects for update to authenticated using (bucket_id = 'images');
