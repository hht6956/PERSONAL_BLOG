-- 1. Track (블로그 포스팅 + 대표사진 + 스타일)
create table if not exists tracks (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text default 'Music',
  rating numeric(2,1),
  cover_url text,
  font_family text default 'sans-serif',
  text_color text default '#111827',
  content_html text not null,
  created_at timestamptz default now()
);

-- 2. About (한 줄씩 추가되는 이력/타임라인)
create table if not exists about_items (
  id uuid primary key default gen_random_uuid(),
  year text not null,
  line_text text not null,
  sort_order int default 0,
  created_at timestamptz default now()
);

-- 3. Portfolio (연구 결과, 대회, 수상)
create table if not exists portfolio_items (
  id uuid primary key default gen_random_uuid(),
  kind text default 'Research',
  title text not null,
  organization text,
  date_label text,
  summary text not null,
  link_url text,
  created_at timestamptz default now()
);

alter table tracks enable row level security;
alter table about_items enable row level security;
alter table portfolio_items enable row level security;

create policy "public read tracks" on tracks for select using (true);
create policy "admin write tracks" on tracks for all
  using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');

create policy "public read about" on about_items for select using (true);
create policy "admin write about" on about_items for all
  using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');

create policy "public read portfolio" on portfolio_items for select using (true);
create policy "admin write portfolio" on portfolio_items for all
  using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
