# youtube-map

유튜버 영상의 촬영 위치를 지도에 표시하고, 마커를 눌러 영상을 바로 볼 수 있는 지도 페이지입니다.

- 기본 지도: 무료 지도(OpenStreetMap)
- 구글맵 API 키는 선택이며, 각자 브라우저(localStorage)에만 저장됩니다. 코드에는 키를 넣지 않습니다.

## 영상 데이터 저장

- `index.html` 위쪽의 `SUPABASE_URL`, `SUPABASE_KEY`를 채우면 등록한 영상이 Supabase DB에 저장되어 **모든 방문자에게 같은 마커**가 보입니다.
- 비워 두면 예전처럼 각자 브라우저에만 저장됩니다(JSON 내보내기/가져오기 지원).
- DB 연결이 안 될 때 새로 등록한 영상은 브라우저에 임시 저장되고, 다음 접속 때 자동으로 다시 올립니다.
- 페이지에는 **공개용 키(Publishable 키 또는 anon 키)만** 넣습니다. secret/service_role 키는 절대 넣지 마세요.
- 방문자는 읽기·등록만 할 수 있고, 수정·삭제는 Supabase 대시보드(Table Editor > videos)에서 합니다.

### Supabase 준비 (한 번만)

1. https://supabase.com 가입 → New project 만들기 (지역은 Seoul 추천)
2. SQL Editor에서 [`supabase/setup.sql`](supabase/setup.sql) 내용을 붙여 넣고 Run
3. Project Settings > API Keys 에서 Project URL과 Publishable 키를 복사해 `index.html`에 넣기
