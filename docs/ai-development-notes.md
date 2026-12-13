# AI 활용 경험과 개인 프로젝트

이력서와 면접에서 AI 활용 경험과 스스로 만든 프로젝트 사례를 하나씩 설명할 때 참고하는 문서입니다.

## 1. AI 활용 경험

AI를 쓰면 구현은 빨라지지만, 결과가 맞는지 판단하는 일은 여전히 사람이 맡아야 한다고 생각합니다. 그래서 일의 성격에 맞게 AI를 골라 쓰고, 결과를 확인할 수 있는 장치를 함께 두려고 노력하고 있습니다.

현재 회사에서는 리포트 API의 요청 검증을 강화하면서, 변경마다 기존 요청에 미치는 영향을 운영 로그와 저장 데이터로 확인해야 했습니다. 반복되는 조사 절차를 Claude Code 스킬로 정리해 조회한 근거를 남기고, 다른 에이전트가 판단을 한 번 더 확인하도록 했습니다. 팀은 이 결과를 변경 여부와 구현 방식을 정하는 근거로 썼습니다. 반복해서 확인하던 일 몇 가지는 예약 작업으로 옮겨 두기도 했습니다.

개인 프로젝트인 [Jungle Bell]에서는 구현하는 에이전트와 검토하는 에이전트를 나누고, 설계 규칙 일부를 자동 검사에 넣었습니다. 예를 들어 출석 상태를 판단하는 `domain` 코드가 서버 응답 타입을 가진 `api`를 참조하면, 타입만 가져와도 검사에 실패하도록 했습니다. [`npm run check`][검사 명령]로 린트, [의존성 규칙][검사 규칙], 타입 검사, 테스트를 한 번에 돌리고 [GitHub Actions][CI]에서도 같은 규칙을 확인합니다. 다만 검사를 통과해도 출석 상태를 올바르게 판단하는지, 알림이 제때 오는지는 직접 확인했습니다.

최근에는 Apache 프로젝트의 메인테이너 업무를 에이전트로 돕는 [Apache Magpie]에 스킬 평가 테스트와 어댑터 작업으로 조금씩 기여하고 있습니다.

### 시연할 때

1. [Codex 역할 설정]에서 구현과 리뷰를 어떻게 나눴는지 보여줍니다.
2. [의존성 검사 테스트]에서 허용한 참조와 금지한 참조를 하나씩 비교합니다. 경로 별칭을 쓰거나 `import type`만 사용해도 규칙은 같습니다.
3. `frontend`에서 `npm run test:architecture`를 실행합니다. 금지한 참조를 검사기가 놓치면 테스트가 실패합니다. 검사 규칙 자체가 의도대로 동작하는지도 확인하는 예입니다.

## 2. 스스로 배워 만든 프로젝트

크래프톤 정글에서는 매일 학습을 시작하고 마칠 때 출석을 확인해야 했습니다. 공부하다가 자주 잊어버려서, 작업하던 화면을 벗어나지 않고도 출석 상태를 볼 수 있는 데스크톱 앱 [Jungle Bell]을 만들었습니다.

처음에는 Tauri의 WebView에서 출석 표와 버튼을 읽어 상태를 표시했습니다. 화면 구성이 조금만 바뀌어도 잘못 읽을 수 있어 출결 API의 응답을 살펴봤고, 필요한 항목을 파악한 뒤 [기존 로그인 세션으로 상태를 조회하도록 바꿨습니다][출결 조회 변경]. 로그인과 출석은 사용자가 직접 합니다.

동료들이 설치하는 모습을 보니 GitHub에서 어떤 파일을 받아야 할지 고르는 단계부터 막혔습니다. 명령어 한 줄로 설치할 수 있게 바꾸고 안내서를 작성했습니다. [시작과 종료 알림을 따로 설정하고 싶다는 요청][알림 설정 요청]도 받아 [v0.2.0][알림 설정 배포]에 반영했습니다. 40명 이상이 앱을 사용했고, 운영 기간 평균 DAU는 25명이었습니다.

[Codex 역할 설정]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/docs/guide-codex-harness.md
[검사 명령]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/package.json
[검사 규칙]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/.dependency-cruiser.cjs
[CI]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/.github/workflows/ci.yml
[의존성 검사 테스트]: https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/scripts/test-architecture.mjs
[Jungle Bell]: https://github.com/YangSiJun528/jungle-bell
[Apache Magpie]: https://github.com/apache/magpie
[출결 조회 변경]: https://github.com/YangSiJun528/jungle-bell/commit/b57437f8b43ade0db254c6f3d739de5d2d5e2abe
[알림 설정 요청]: https://github.com/YangSiJun528/jungle-bell/issues/13
[알림 설정 배포]: https://github.com/YangSiJun528/jungle-bell/releases/tag/v0.2.0
