# AI 활용 경험과 개인 프로젝트

## 1. AI 활용 경험

Jungle Bell을 개발하면서 Codex에서 기능을 구현하는 에이전트와 변경 사항을 검토하는 에이전트를 나눴습니다. 어느 에이전트가 코드를 작성하더라도 같은 기준으로 검증할 수 있도록 설계 규칙 중 일부를 자동 검사에 넣었습니다.

예를 들어 출석 상태를 판단하는 코드가 서버 응답의 타입을 직접 가져와도 TypeScript 컴파일은 통과할 수 있습니다. 하지만 이 경우 서버 응답의 형식이 바뀌면 출석 판단 로직까지 영향을 받습니다. 그래서 `domain`에서 `api`를 참조하면 타입만 가져오는 경우에도 검사에 실패하도록 설정했습니다.

이제 `frontend`에서 [`npm run check`][검사 명령]를 실행하면 Oxlint로 코드를 검사하고, dependency-cruiser로 [모듈 간 의존성][검사 규칙]을 확인한 뒤 타입 검사와 테스트까지 실행합니다. [GitHub Actions][CI]에서도 같은 규칙을 검사합니다. 다만 이 검사를 통과해도 출석 상태를 올바르게 판단하는지, 알림이 필요한 시점에 오는지는 따로 확인해야 합니다.

### 시연할 때

1. [Codex 역할 설정]에서 구현과 리뷰를 어떻게 나눴는지 보여줍니다.
2. [의존성 검사 테스트]에서 허용한 참조와 금지한 참조를 하나씩 비교합니다. 경로 별칭을 쓰거나 `import type`만 사용해도 규칙은 같습니다.
3. `frontend`에서 `npm run test:architecture`를 실행합니다. 금지한 참조를 검사기가 놓치면 테스트가 실패합니다. 검사 규칙 자체가 의도대로 동작하는지도 확인하는 예입니다.

## 2. 스스로 배워 만든 프로젝트

크래프톤 정글에서는 매일 학습을 시작하고 마칠 때 출석을 확인해야 했습니다. 공부하다가 자주 잊어버려서, 작업하던 화면을 벗어나지 않고도 출석 상태를 볼 수 있는 앱 [Jungle Bell]을 만들었습니다.

처음에는 Tauri의 WebView에서 출석 표와 버튼을 읽어 상태를 표시했습니다. 화면 구성이 조금만 바뀌어도 잘못 읽을 수 있어 출결 API의 응답을 살펴봤습니다. 필요한 항목을 파악한 뒤 [기존 로그인 세션으로 상태를 조회하도록 변경했습니다][출결 조회 변경]. 로그인과 출석은 사용자가 직접 합니다.

동료들이 설치하는 모습을 보니 GitHub에서 어떤 파일을 받아야 할지 고르는 단계부터 막혔습니다. 명령어 한 줄로 설치할 수 있게 바꾸고 안내서를 작성했습니다. [시작과 종료 알림을 따로 설정하고 싶다는 요청][알림 설정 요청]도 받아 [v0.2.0][알림 설정 배포]에 반영했습니다. 40명 이상이 앱을 사용했습니다.

## 3. 개인 작업 환경에서 더 적어 둘 내용

- [ ] 반복해서 하던 작업 하나를 고르고, 처음에 매번 입력하던 지시와 지금 재사용하는 규칙을 비교합니다.
- [ ] AI가 제안한 변경을 검사에서 걸러 낸 실제 사례를 찾습니다. 어떤 오류가 났고 어떻게 수정했는지 남깁니다.
- [ ] 자동 검사를 통과했어도 직접 실행해 보고 판단을 바꾼 사례를 추가합니다.

## 4. 보조 사례로 남겨 둘 MCP 실험

마케터가 개발자에게 요청하던 데이터 조회를 직접 해 볼 수 있도록 Codex와 DBHub의 MCP 서버를 연결하고, 읽기 전용으로 접근을 제한했습니다. 며칠간 시험해 보니 자연어로 질문할 수 있어도 인증과 초기 설정에는 여전히 도움이 필요했습니다. 이후 사용 빈도나 절감 시간은 확인하지 못했습니다.

다시 시도한다면 팀이 평소 쓰는 ChatGPT나 Slack에서 질문을 받는 방식을 먼저 검토하겠습니다. 자체 MCP 서버는 업무에 필요한 조회만 제공하고, 반복해서 같은 지표를 보는 일은 대시보드로도 충분한지 비교하겠습니다. 시험 기간에는 질문 원문과 조회 결과를 저장하지 않고, 조회 성공 여부와 소요 시간, 개발자의 도움이 필요했던 횟수를 기록해 보겠습니다.

[Codex 역할 설정]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/docs/guide-codex-harness.md
[검사 명령]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/package.json
[검사 규칙]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/.dependency-cruiser.cjs
[CI]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/.github/workflows/ci.yml
[의존성 검사 테스트]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/scripts/test-architecture.mjs
[Jungle Bell]: https://github.com/YangSiJun528/jungle-bell
[출결 조회 변경]: https://github.com/YangSiJun528/jungle-bell/commit/b57437f8b43ade0db254c6f3d739de5d2d5e2abe
[알림 설정 요청]: https://github.com/YangSiJun528/jungle-bell/issues/13
[알림 설정 배포]: https://github.com/YangSiJun528/jungle-bell/releases/tag/v0.2.0
