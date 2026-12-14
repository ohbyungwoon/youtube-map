-- 유튜브 영상 지도: Supabase 표 만들기 + 보안 규칙(RLS)
-- 사용법: Supabase 대시보드 > SQL Editor > New query 에 이 파일 내용을 통째로 붙여 넣고 Run.
-- 여러 번 실행해도 안전해요.

create table if not exists public.videos (
  id          uuid primary key default gen_random_uuid(),
  yt          text not null check (yt ~ '^[A-Za-z0-9_-]{11}$'),              -- 유튜브 영상 ID (11자)
  title       text not null check (char_length(title) between 1 and 200),
  place       text not null default '' check (char_length(place) <= 200),
  lat         double precision not null check (lat between -90 and 90),
  lng         double precision not null check (lng between -180 and 180),
  created_at  timestamptz not null default now()
);

create index if not exists videos_created_at_idx on public.videos (created_at desc);

-- 보안 규칙: 누구나 읽기 + 누구나 등록. 수정·삭제는 페이지에서 불가(대시보드에서만).
alter table public.videos enable row level security;

drop policy if exists "누구나 읽기" on public.videos;
create policy "누구나 읽기" on public.videos
  for select to anon, authenticated using (true);

drop policy if exists "누구나 등록" on public.videos;
create policy "누구나 등록" on public.videos
  for insert to anon, authenticated with check (true);

-- 페이지(공개 키)가 쓸 수 있는 권한은 읽기·등록뿐
revoke all on public.videos from anon, authenticated;
grant select, insert on public.videos to anon, authenticated;
