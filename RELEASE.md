## 0.7.0

### 한국어

- Drift 본체를 0.21.0 이상으로, 플러그인을 0.7.0 이상으로 함께 업데이트한 뒤 새 세션을 여세요. 이 플러그인에는 MCP 브리지 0.6.0이 포함됩니다.
- `set_search`로 검색 탭을 열거나 같은 ID로 검색어를 바꿀 수 있습니다. 첫 페이지가 준비되면 전체 건수가 반환됩니다.
- `set_collection`으로 여러 위치의 파일과 폴더를 임시 탭에 모을 수 있습니다. 같은 ID로 제목과 목록 전체를 바꿀 수 있습니다.
- `set_usage_analysis`는 폴더별 공간 사용량 분석이 끝날 때까지 기다립니다. 같은 ID로 분석 대상을 교체할 수 있습니다.
- `itemsUri`를 읽으면 탭의 목록이나 폴더별 집계와 부분 집계 여부를 확인할 수 있습니다.
- 같은 Windows 로그인 세션에서 서명된 브리지를 실행할 수 있는 프로그램은 탭을 조회하고 세 도구를 호출할 수 있습니다.
- 지원하는 클라이언트에서는 진행 상황을 확인하거나 실행 중인 검색과 분석을 개별적으로 취소할 수 있습니다. 다른 요청은 계속 처리됩니다.

### English

- Update Drift to 0.21.0 or later and the plugin to 0.7.0 or later, then open a new session. This plugin includes MCP bridge 0.6.0.
- `set_search` opens a search tab or replaces its query by ID. It returns the match count once the first page is ready.
- `set_collection` groups files and folders from different locations in a temporary tab. Reuse the ID to replace its title and entire list.
- `set_usage_analysis` waits for the disk usage scan to finish. Reuse the ID to replace the target folders.
- Read `itemsUri` for tab items or per-folder measurements, including partial coverage.
- Other programs in your Windows login session can run the signed bridge to inspect tabs and call these three tools.
- In supported clients, you can follow progress or cancel an individual search or scan. Other requests continue to run.
