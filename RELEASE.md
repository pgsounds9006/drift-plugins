## 0.5.0

### 한국어

- 스킬 이름이 `drift:use-drift`에서 `drift:the-file-explorer`로 바뀌었습니다. 저장한 프롬프트에서 스킬을 직접 지정했다면 새 이름을 사용하세요. 설치 이름은 `drift@drift-plugins` 그대로입니다.
- “이 두 파일 비교해 줘”처럼 요청하면 탭별 선택을 확인하고 개수가 다를 때 대상을 다시 묻도록 안내합니다.
- “어제 봤던 견적서”를 찾을 때는 어제 방문한 폴더를 단서로 삼습니다. 수정일과 문서에 적힌 발행일도 구분합니다.
- 탭 닫기 버튼이 보이지 않는 이유를 설명할 때 탭 수, 활성 탭과 표시 설정을 함께 확인하도록 안내합니다.

### English

- The skill is now `drift:the-file-explorer`. Update saved prompts that explicitly name `drift:use-drift`. The installation name stays `drift@drift-plugins`.
- For “compare these two files,” the skill guides the agent to check the selection in the relevant tab and ask if the count differs.
- For “the quote I saw yesterday,” the skill uses recent folder visits as a starting point. It distinguishes visits from file edits and document issue dates.
- For a missing tab close button, the skill considers the tab count, active tab and display preferences together.
