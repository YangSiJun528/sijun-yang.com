<!--
오픈갤러리 제출용 이력서 PDF의 2쪽(사전 질문 답변). 사이트에는 올라가지 않고 tools/pdf/make-pdfs.sh가 PDF에만 붙인다.
쓸 수 있는 문법: ## 쪽 제목, ### 질문 제목, **굵게**, [글자](링크), "- " 목록, "1. " 번호 목록.
이미지는 한 줄에 하나씩 ![설명](answers-assets/파일.png)로 쓰고, 앞뒤를 빈 줄로 나누면 한 줄에 나란히 놓인다.
이미지 파일은 tools/pdf/assets/ 폴더에 둔다.
문단은 빈 줄로 나눈다. 문단 안에서 바꾼 줄은 PDF에서도 그대로 줄이 바뀐다.
--- 한 줄만 있는 문단은 PDF에서 다음 쪽으로 넘긴다.
-->

## 사전 질문 답변

### 1. AI 도구로 프로젝트 진행 방식을 개선한 경험

**1.1 정적 검사로 AI가 만든 결과의 품질 관리**
저는 주로 Codex와 Claude Code로 개발합니다.
사이드 프로젝트에서는 LLM의 확률적인 결과에 기대기보다, 정적 검사로 잘못된 결과가 반영되지 못하게 하는 데 집중했습니다.

포매터, 린트, 모듈 의존성 검사, 성능 회귀 테스트, UI 회귀 테스트를 Git Hooks와 GitHub Actions에 걸어,
모든 검증을 통과해야만 변경이 반영되도록 했습니다.
AI가 기능을 추가하며 놓치던 성능 저하나 부작용도 에이전트가 스스로 실패를 확인하고 고치게 되어,
코드를 거의 직접 보지 않아도 결과를 신뢰할 수 있었습니다.

**1.2 회사 업무의 맥락 정리**
지금 회사는 약 130명 규모에 주요 제품 개발팀만 40명 안팎이라, Slack에서 오가는 논의가 매우 많습니다.
이 흐름을 따라가며 일정과 진행 상황을 제때 공유하지 못하는 점이 스스로도 아쉬웠습니다.

그래서 코딩 에이전트에 여러 작업을 맡기고 관리하게 해 주는 오픈소스 도구 [firstmate](https://github.com/kunchenguid/firstmate)에
채널별 중요도와 제 업무 방식을 설정해, 다음 일을 맡기고 있습니다.

1. Slack 업무 맥락 요약과 일정, 티켓 관리 제안
2. 놓친 맥락이나 공유가 필요한 작업 현황 알림
3. PR 리뷰나 의견이 필요한 일, 답변해야 할 의견이 들어온 일 정리

매번 다시 찾아보고 떠올리느라 주의를 빼앗기던 일을 줄이고, 판단이 필요한 일에 집중하려 합니다.

### 2. 스스로 배워서 만든 것

**2.1 Jungle Bell** ([GitHub](https://github.com/YangSiJun528/jungle-bell))
크래프톤 정글의 출석 확인을 알려 주는 데스크톱 앱으로, 40명 이상이 사용했고 운영 기간 평균 DAU는 25명이었습니다.
[GitHub Issues](https://github.com/YangSiJun528/jungle-bell/issues?q=-author%3AYangSiJun528%20-author%3Aapp%2Fdependabot)와 설치를 도우며 받은 피드백으로 기능을 보완했습니다.
설치에서 막히는 동료들을 보고 [명령어 한 줄 설치와 안내서](https://github.com/YangSiJun528/jungle-bell#%EC%84%A4%EC%B9%98)도 만들었습니다.

**2.2 Bracket Pair Guides** ([GitHub](https://github.com/YangSiJun528/bracket-pair-guides), [JetBrains Marketplace](https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides))
제가 쓰려고 사실상 바이브 코딩으로 만든 JetBrains IDE 플러그인입니다.
1.1의 정적 검사에 더해 반복되던 CI와 수동 테스트를 스크립트로 만들어 품질을 유지했습니다.
(예시: [성능 회귀 테스트](https://github.com/YangSiJun528/bracket-pair-guides/pull/74#issuecomment-5748679523), [UI 회귀 테스트](https://github.com/YangSiJun528/bracket-pair-guides/pull/73#issuecomment-5740253751))
별다른 홍보 없이 다운로드 850회 이상을 기록했습니다.

**2.3 오픈소스 참여** ([기여 내역](https://github.com/YangSiJun528/my-oss-contributions))
학습과 취미, 동기부여를 위해 오픈소스에 참여하고 있습니다.
[Spring Initializr](https://github.com/search?q=repo%3Aspring-io%2Finitializr+author%3AYangSiJun528&type=pullrequests)에서는 [YAML 설정 파일 지원](https://github.com/spring-io/initializr/pull/1682) 등으로 Spring 팀 외 기여자 중 커밋 수 1위가 되었습니다.
지금은 [RustPython](https://github.com/search?q=repo%3ARustPython%2FRustPython+author%3AYangSiJun528&type=pullrequests)과 [Apache Magpie](https://github.com/search?q=repo%3Aapache%2Fmagpie+author%3AYangSiJun528&type=pullrequests)에 참여하고 있고, RustPython 작업 중 [CPython](https://github.com/python/cpython/pull/158100)에도 기여했습니다.
