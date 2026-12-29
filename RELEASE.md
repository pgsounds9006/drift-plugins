## 0.6.0

### 한국어

- 먼저 MCP 기능 검색을 지원하는 Drift로 업데이트한 뒤 기존 `drift@drift-plugins`를 업데이트하세요. 설치 이름과 stdio 연결 방식은 그대로입니다.
- 플러그인이 최근에 활성화한 Drift 창에서 도구와 리소스 목록을 가져옵니다. 현재는 읽기 전용 리소스만 제공합니다.
- 창이 없으면 목록이 비어 있습니다. Drift를 열거나 재시작한 뒤 변경 알림을 처리하지 않는 클라이언트에서는 목록을 다시 불러오세요. 이전 창의 탭 주소는 새 창에서 사용할 수 없습니다.

### English

- Update Drift to a build with MCP discovery first, then update `drift@drift-plugins`. The installation name and stdio connection stay the same.
- The plugin discovers tools and resources from the most recently active Drift window. The current app offers read-only resources only.
- Lists are empty while no window is open. If your client ignores change notifications, refresh its lists after opening or restarting Drift. Tab URIs from the previous window expire when it closes.
