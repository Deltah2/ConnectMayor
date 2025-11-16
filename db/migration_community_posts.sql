-- Migration: Add community posts, comments, likes, and saves
-- Run this in Supabase SQL editor. Idempotent.

-- Posts table
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  content text not null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Comments table
create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  content text not null,
  created_at timestamptz default now()
);

-- Post likes
create table if not exists public.post_likes (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz default now(),
  unique(post_id, user_id)
);

-- Post saves
create table if not exists public.post_saves (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz default now(),
  unique(post_id, user_id)
);

-- Indexes for performance
create index if not exists posts_user_id_idx on public.posts(user_id);
create index if not exists posts_created_at_idx on public.posts(created_at desc);
create index if not exists comments_post_id_idx on public.comments(post_id);
create index if not exists comments_created_at_idx on public.comments(created_at desc);
create index if not exists post_likes_post_id_idx on public.post_likes(post_id);
create index if not exists post_saves_user_id_idx on public.post_saves(user_id);

-- Triggers for updated_at on posts
create or replace function public.touch_posts()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;$$;

drop trigger if exists posts_touch on public.posts;
create trigger posts_touch
  before update on public.posts
  for each row execute procedure public.touch_posts();

-- RLS policies
alter table public.posts enable row level security;
alter table public.comments enable row level security;
alter table public.post_likes enable row level security;
alter table public.post_saves enable row level security;

-- Posts: anyone can read, authenticated can insert/update own
do $$
begin
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='posts' and policyname='posts read all') then
    create policy "posts read all" on public.posts for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='posts' and policyname='posts insert own') then
    create policy "posts insert own" on public.posts for insert with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='posts' and policyname='posts update own') then
    create policy "posts update own" on public.posts for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='posts' and policyname='posts delete own') then
    create policy "posts delete own" on public.posts for delete using (auth.uid() = user_id);
  end if;
end$$;

-- Comments: anyone can read, authenticated can insert/update own
do $$
begin
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='comments' and policyname='comments read all') then
    create policy "comments read all" on public.comments for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='comments' and policyname='comments insert own') then
    create policy "comments insert own" on public.comments for insert with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='comments' and policyname='comments update own') then
    create policy "comments update own" on public.comments for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='comments' and policyname='comments delete own') then
    create policy "comments delete own" on public.comments for delete using (auth.uid() = user_id);
  end if;
end$$;

-- Likes: anyone can read, authenticated can insert/delete own
do $$
begin
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_likes' and policyname='post_likes read all') then
    create policy "post_likes read all" on public.post_likes for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_likes' and policyname='post_likes insert own') then
    create policy "post_likes insert own" on public.post_likes for insert with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_likes' and policyname='post_likes delete own') then
    create policy "post_likes delete own" on public.post_likes for delete using (auth.uid() = user_id);
  end if;
end$$;

-- Saves: only own can read/insert/delete
do $$
begin
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_saves' and policyname='post_saves read own') then
    create policy "post_saves read own" on public.post_saves for select using (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_saves' and policyname='post_saves insert own') then
    create policy "post_saves insert own" on public.post_saves for insert with check (auth.uid() = user_id);
  end if;
  if not exists (select 1 from pg_policies where schemaname='public' and tablename='post_saves' and policyname='post_saves delete own') then
    create policy "post_saves delete own" on public.post_saves for delete using (auth.uid() = user_id);
  end if;
end$$;

-- Done.
