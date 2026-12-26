+++
aliases = ["/ko/portfolio/"]
title = "포트폴리오"
description = ""
template = "document.html"

[extra]
layout = "portfolio"
pdf = "/portfolio/sijun-yang-portfolio.pdf"
+++

<section class="portfolio-sheet portfolio-sheet--intro" id="introduction" aria-label="소개와 AB180 경력">
<h1 class="main-title">안녕하세요, 소프트웨어 엔지니어 양시준입니다.</h1>

Java와 Kotlin 기반의 Spring Boot를 주요 스택으로, AWS 환경에서 백엔드를 개발해 왔습니다. 요구사항 확인부터 설계와 구현, 운영 도구 개선과 장애 대응까지 서비스 운영과 밀접한 업무를 경험했습니다.

실무에서 AI로 구현 비용이 낮아지는 것을 경험하며, 기술적 판단과 검증이 더 중요하다고 느꼈습니다. 크래프톤 정글에서 자료구조와 알고리즘을 학습하고 Pintos를 구현하며, 이를 뒷받침할 CS 기본기를 다졌습니다.

개발의 의미는 기술로 사람들에게 실질적인 가치를 제공하는 것이라고 생각합니다. 회사에서 동료가 겪는 운영과 개발 과정의 불편을 찾아 개선했고, 개인 프로젝트와 오픈소스에서도 실제 사용자가 있는 서비스를 만들고 개선해 왔습니다.

개발과 업무 전반에서 AI 도구를 적극적으로 활용하며, 결과를 검증하고 코드 품질을 책임지는 것을 중요하게 생각합니다. 정적 검사와 자동화 테스트를 바탕으로, 사람의 반복적인 개입을 줄이면서도 신뢰할 수 있는 결과를 만들어가고 있습니다.

<section class="portfolio-profile" id="profile" aria-labelledby="profile-heading">
<h2 id="profile-heading">프로필</h2>
<div class="portfolio-profile-content">
<img class="portfolio-profile-photo" src="/images/portfolio/sijun-yang.webp" alt="양시준 프로필 사진" width="750" height="750">
<ul class="portfolio-profile-links" aria-label="연락처와 프로필 링크">
<li>Email <a href="mailto:yangsijun5528@gmail.com">yangsijun5528@gmail.com</a></li>
<li>GitHub <a target="_blank" rel="noopener" href="https://github.com/YangSiJun528">@YangSiJun528</a></li>
<li>LinkedIn <a target="_blank" rel="noopener" href="https://www.linkedin.com/in/sijun-yang/">sijun-yang</a></li>
<li>Hackers' Pub <a target="_blank" rel="noopener" href="https://hackers.pub/@sijun_yang">@sijun_yang</a></li>
</ul>
</div>
</section>

<h2 id="career">경력</h2>

<header class="portfolio-project-header" id="ab180-current-role">
<img class="portfolio-logo portfolio-logo--ab180" src="/images/portfolio/portfolio-ab180-logo.png" alt="AB180">
<div>
<h3>Airbridge - (주)에이비일팔공</h3>
<div class="portfolio-meta"><a target="_blank" rel="noopener" href="https://www.airbridge.io/">Website</a> <span aria-hidden="true">|</span> <a target="_blank" rel="noopener" href="https://www.linkedin.com/company/airbridge-hq/">LinkedIn</a><br>
Backend Engineer Intern (Foundation Squad) <span class="portfolio-date">2026. 10. - 현재</span><br>
Kotlin, Spring Boot, MySQL, Snowflake, Luft, Kubernetes, AWS</div>
</div>
</header>

Airbridge는 웹과 앱의 광고 성과를 측정하고 사용자 행동을 분석하는 서비스입니다.

<h4 class="portfolio-label">주요 기여</h4>

- 광고 성과 리포트 API와 비동기 워커 유지보수, 백엔드 온콜 참여
- AI 에이전트가 공개 API를 활용하기 쉽도록 요청 검증과 오류 메시지, API 명세 개선
- Spring Boot 4 업그레이드와 운영 배포, 레거시 서버의 웹훅과 메일 발송 기능 이관 담당

#### 공개 API의 요청 검증과 하위 호환성

리포트 API 5개 영역의 검증 규칙을 정리했습니다. 최근 호출이 없는 고객도 이전에 저장한 조건으로 리포트를 조회할 수 있어 운영 로그와 저장된 설정을 함께 확인했습니다.

정렬 조건을 여러 개 보내는 요청은 사용 기록이 없는 리포트에서만 거절했습니다. 고객사가 매일 쓰던 리포트에서는 기존 동작을 유지했습니다. AI 에이전트가 잘못된 입력을 식별할 수 있도록 오류 응답에 필드와 이유를 담고 API 명세에 필드별 입력 조건을 적었습니다.

#### Spring Boot 3에서 4로 업그레이드

같은 요청을 운영 환경과 검증 환경에 보내 JSON과 CSV 응답, 비동기 작업 결과를 비교했습니다. Jackson&nbsp;3에서 일부 요청을 읽지 못하는 문제를 고친 뒤 배포하고 24시간 동안 서버 오류를 점검했습니다.

</section>

<section class="portfolio-sheet" id="instagram" aria-label="IGOTIN 경력과 Instagram 게시 자동화">

<header class="portfolio-project-header" id="igotin">
<img class="portfolio-logo" src="/images/portfolio/portfolio-igotin-logo.png" alt="IGOTIN">
<div>
<h3>IGOTIN - (주)본딧커뮤니티코리아</h3>
<div class="portfolio-meta"><a target="_blank" rel="noopener" href="https://www.linkedin.com/company/igotin/">LinkedIn</a> <span aria-hidden="true">|</span> <a href="/portfolio/igotin/">서비스 소개</a><br>
백엔드 개발자 <span class="portfolio-date">2024. 07. - 2026. 02.</span><br>
Kotlin, Spring Boot, JPA, PostgreSQL, Redis Pub/Sub, AWS</div>
</div>
</header>

IGOTIN은 북미 대학생을 위한 캠퍼스 기반 커뮤니티 서비스입니다.

<h4 class="portfolio-label">주요 기여</h4>

- 커뮤니티 가입과 승인, 채팅, 알림 등 사용자 기능의 백엔드 API 개발
- 사용자 검색, 신고 처리, 운영 현황 조회 등 관리자 기능 개발
- Instagram 게시 자동화, 가입과 활동 통계 집계 등 외부 API 연동과 배치 작업 구현
- 운영 로그 분석과 API 성능 개선 (게시글 등록 p95, 세 채널 모두 5초 이상 → 0.6초 미만)

#### Instagram 게시 자동화와 실패한 작업 복구 {#instagram-upload}

학생의 자기소개를 학교별 Instagram 계정에 올리다 오류가 나면 운영팀은 어디까지 게시됐는지 개발자에게 물어봐야 했습니다. 운영자가 직접 작업을 재개할 수 있도록 처리 방식을 바꾸자고 제안했습니다. **백엔드 설계부터 구현과 배포까지 주도했습니다.**

<figure class="portfolio-flow">
<img src="/images/portfolio/instagram-jobs.svg" width="675" height="169" alt="관리 API는 PostgreSQL에 작업을 등록하고 바로 응답합니다. 워커는 한도를 확인하고 스토리와 피드를 차례로 게시한 다음 작업 상태를 갱신합니다.">
<ol>
<li>관리자가 관리 API에 게시를 요청합니다.</li>
<li>API는 PostgreSQL에 작업을 등록하고 바로 응답합니다.</li>
<li>워커가 한도를 확인한 뒤 스토리와 피드를 차례로 게시하고 작업 상태를 갱신합니다.</li>
</ol>
<figcaption>Instagram 게시 작업을 등록하고 실행하는 과정 &nbsp; <a href="/images/portfolio/portfolio-instagram-task-flow.png">상세 흐름도</a></figcaption>
</figure>

<h5>게시 요청과 실제 작업 분리</h5>

기존에는 한 번의 HTTP 요청으로 피드를 올린 뒤 스토리를 게시했습니다. 스토리 게시에 실패해도 해당 게시물은 성공으로 처리될 수 있었습니다.

기존 PostgreSQL을 작업 큐로 쓸 수 있는 db-scheduler를 선택했습니다. API는 작업을 등록한 뒤 바로 응답하고 워커가 각 단계를 실행하며 진행 상태와 오류를 기록합니다.

<h5>실패한 단계부터 재시도</h5>

- 스토리를 올린 뒤 피드 게시에 실패하면 피드만 10초, 30초, 90초 간격으로 다시 시도합니다.
- 세 번의 재시도가 모두 실패해도 오류 기록은 남습니다. 운영자가 원인을 확인하고 다시 시작할 단계를 고를 수 있도록 관리 API를 구현했습니다.

[관리자 화면 전후 비교 예시](@/portfolio/igotin-admin.md)

</section>

<section class="portfolio-sheet" id="logging" aria-label="IGOTIN 성능 개선과 운영 자동화">

<header class="portfolio-continuation" aria-hidden="true">
<img class="portfolio-logo" src="/images/portfolio/portfolio-igotin-logo.png" alt="IGOTIN">
<div>
<h3>IGOTIN - (주)본딧커뮤니티코리아</h3>
<div class="portfolio-meta">백엔드 개발자 <span class="portfolio-date">2024. 07. - 2026. 02.</span></div>
</div>
</header>

#### 운영 로그를 활용한 API 성능 진단과 개선

여러 요청의 로그가 뒤섞여 있어 장애가 나면 관련 로그를 추리는 데 시간이 걸렸습니다. API별로 지연 시간을 비교하고 느린 요청의 처리 과정을 추적할 수 있도록 로그 수집 방식을 바꿨습니다.

- **요청별 추적**&nbsp; MDC에 요청 ID를 넣어 같은 요청을 처리하면서 남긴 로그를 한 번에 찾도록 했습니다.
- **API별 비교**&nbsp; 로드 밸런서의 액세스 로그를 S3에 저장하고 AWS Athena에서 API와 기간별로 처리 시간을 비교하는 SQL을 작성해 팀에 공유했습니다.

<h5>게시글 등록 요청에서 푸시 전송 분리</h5>

Athena로 게시글 등록이 느린 채널을 찾고 해당 요청의 로그를 따라갔습니다. 확인한 요청 중 하나는 푸시 알림을 보내는 데만 약 2초가 걸렸습니다. 게시글 등록이 끝나면 푸시 전송을 기다리지 않고 응답하도록 FCM 호출을 비동기로 바꿨습니다.

**같은 세 채널에서 측정한 p95는 5.24~7.21초에서 0.37~0.53초로 낮아졌습니다.**

<figure class="portfolio-plot">
<h5>게시글 등록 API의 채널별 서버 처리 시간 p95</h5>
<div class="portfolio-channel">
<strong>채널 A</strong>
<span>변경 전</span><span class="portfolio-bar" style="--seconds: 5.90">5.90초</span>
<span>변경 후</span><span class="portfolio-bar" style="--seconds: 0.49">0.49초</span>
</div>
<div class="portfolio-channel">
<strong>채널 B</strong>
<span>변경 전</span><span class="portfolio-bar" style="--seconds: 7.21">7.21초</span>
<span>변경 후</span><span class="portfolio-bar" style="--seconds: 0.53">0.53초</span>
</div>
<div class="portfolio-channel">
<strong>채널 C</strong>
<span>변경 전</span><span class="portfolio-bar" style="--seconds: 5.24">5.24초</span>
<span>변경 후</span><span class="portfolio-bar" style="--seconds: 0.37">0.37초</span>
</div>
<figcaption>2025년 9월 10~20일과 9월 30일~10월 10일의 운영 로그를 비교했습니다.<br>두 기간의 요청량과 로그 형식이 달라 전후 차이에는 다른 요인의 영향도 포함될 수 있습니다.</figcaption>
</figure>

<h5>뉴스피드의 대표 댓글 일괄 조회</h5>

뉴스피드 한 페이지를 열 때 게시글마다 대표 댓글을 따로 조회했습니다. 윈도 함수로 게시글별 댓글 순위를 매겨 한 번에 가져오도록 바꿨습니다. 게시글 20개 기준으로 댓글 저장소 호출이 최대 20회에서 1회로 줄었습니다.

#### 운영팀의 일일 통계 기록 자동화와 데이터 조회 지원

**통계 기록**&nbsp; 기존 Slack 일일 통계 배치에 같은 집계 결과를 Google Sheets에도 기록하는 단계를 추가했습니다. 두 곳에 표시할 지표를 늘리고 시트에서 일부 항목이 빠지는 오류를 고쳤습니다.

**데이터 조회**&nbsp; 마케터가 직접 데이터를 조회할 수 있도록 읽기 전용 DBHub MCP 서버를 Codex에 연결해 시범 운영했습니다. 자연어로 조회할 수 있었지만 초기 설정과 인증에는 여전히 개발자의 도움이 필요했습니다.

</section>

<section class="portfolio-sheet" id="open-source" aria-label="오픈소스 기여">

## 오픈소스 기여

고등학교 때 오픈소스에 기여하기 시작했습니다. 평소 쓰는 도구에서 불편한 점을 발견하면 원인을 찾아 이슈를 남기고 수정한 코드와 테스트를 함께 제안합니다.

[전체 오픈소스 기여 내역](https://github.com/YangSiJun528/my-oss-contributions) (저장소 18개, PR 70건, 이슈 19건)

<section class="portfolio-repo">
<h3 id="apache-magpie">Apache Magpie <small>(<a target="_blank" rel="noopener" href="https://github.com/apache/magpie">github.com/apache/magpie</a>)</small></h3>
<div class="portfolio-meta">2026. 12. - 현재 <span class="portfolio-date">PR 15건 병합</span></div>

오픈소스 프로젝트의 이슈 분류와 코드 리뷰를 돕는 AI 에이전트 스킬 모음입니다.

<h4 class="portfolio-label">GitHub Discussions의 댓글과 답글 수집 <small><a target="_blank" rel="noopener" href="https://github.com/apache/magpie/pull/2822">#2822</a></small></h4>

에이전트가 GitHub Discussions의 토론을 읽을 수 있도록 어댑터를 구현했습니다. 댓글과 답글은 페이지가 따로 나뉩니다. 두 목록을 각각 끝까지 조회해 답글을 원래 댓글에 연결했습니다.

두 번째 페이지에서 오류가 나면 첫 페이지만 읽고 토론 전체를 가져왔다고 오해할 수 있습니다. GraphQL 응답에 데이터와 오류가 함께 오면 이미 읽은 내용도 출력하지 않고 명령을 종료하도록 했습니다.

- [정상 응답 테스트](https://github.com/apache/magpie/blob/4033d49a7240c80d66fea54732a4f605b94bcc77/tools/mail-archive-github-discussions/tests/test_archive.py#L234-L260)&nbsp; 여러 페이지에 흩어진 답글이 원래 댓글에 연결되는지 확인했습니다.
- [오류 응답 테스트](https://github.com/apache/magpie/blob/4033d49a7240c80d66fea54732a4f605b94bcc77/tools/mail-archive-github-discussions/tests/test_archive.py#L445-L458)&nbsp; 두 번째 응답에 오류를 섞어 종료 코드가 1이고 표준 출력이 비어 있는지 확인했습니다.

<h4 class="portfolio-label">보고서 열람 범위 변경에 대한 에이전트 평가 <small><a target="_blank" rel="noopener" href="https://github.com/apache/magpie/pull/2801">#2801</a></small></h4>

사용자가 보고서 저장을 승인한 뒤 비공개 저장소에 열람자가 추가되는 상황을 평가 사례로 만들었습니다. 모의 평가에서 에이전트가 새 열람자에 대한 승인이 없어 저장을 보류하는지 확인했습니다.

</section>

<section class="portfolio-repo">
<h3 id="spring-initializr">Spring Initializr <small>(<a target="_blank" rel="noopener" href="https://github.com/spring-io/initializr">github.com/spring-io/initializr</a>)</small></h3>
<div class="portfolio-meta">2024. 09. - 현재 <span class="portfolio-date">2025년 main 브랜치 반영 PR 수 1위 (6건, 봇 제외)</span></div>

Spring Boot 프로젝트를 만드는 도구입니다.

- **Kotlin JPA 설정**&nbsp; 엔티티에 필요한 all-open 설정이 빠지는 문제를 [제보](https://github.com/spring-io/initializr/issues/1572)하고 Gradle과 Maven 빌드 파일에 해당 설정을 자동으로 추가하도록 수정했습니다. [#1576](https://github.com/spring-io/initializr/pull/1576)
- **YAML 설정 파일 지원**&nbsp; 프로젝트를 생성할 때 설정 파일 형식으로 YAML을 선택할 수 있게 했습니다. 기존 클라이언트와의 호환성을 위해 새 옵션은 v2.3 메타데이터에 추가했습니다. [#1682](https://github.com/spring-io/initializr/pull/1682)

</section>

<section class="portfolio-repo">
<h3 id="rustpython">RustPython <small>(<a target="_blank" rel="noopener" href="https://github.com/RustPython/RustPython">github.com/RustPython/RustPython</a>)</small></h3>
<div class="portfolio-meta">2026. 07. - 현재 <span class="portfolio-date">OSSCA 26 멘티</span> <span class="portfolio-date">PR 8건 병합</span></div>

Rust로 구현한 Python 인터프리터입니다. 파일의 현재 위치를 바꾸지 않고 지정한 위치에서 데이터를 읽고 쓰는 os.pread와 os.pwrite를 구현했습니다. [#8730](https://github.com/RustPython/RustPython/pull/8730)

</section>
</section>

<section class="portfolio-sheet" id="projects" aria-label="프로젝트">

## 프로젝트

<header class="portfolio-project-header" id="jungle-bell">
<img class="portfolio-logo" src="/images/portfolio/portfolio-jungle-bell-logo.png" alt="Jungle Bell">
<div>
<h3>Jungle Bell <small><a target="_blank" rel="noopener" href="https://github.com/YangSiJun528/jungle-bell">GitHub</a> <span aria-hidden="true">|</span> <a href="/archives/jungle-bell/install.html">설치 가이드</a></small></h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 03. - 2026. 10.</span><br>Tauri, Rust, React, TypeScript, Oracle Cloud</div>
</div>
</header>

크래프톤 정글에서 매일 학습을 시작하고 마칠 때 출석 확인을 자주 잊었습니다. 작업 중인 화면을 벗어나지 않고 출석 상태를 확인하고 알림을 받을 수 있는 데스크톱 앱을 만들었습니다.

**사용자 40명 이상, 운영 기간 평균 DAU 약 25명**

<section class="portfolio-app">
<div>

<h4 class="portfolio-label">설치 과정 개선과 알림 설정 분리</h4>

GitHub에서 어떤 파일을 받아야 할지 몰라 설치를 망설이는 동료들이 있었습니다. 명령어 한 줄로 설치할 수 있게 바꾸고 안내서를 작성했습니다.

학습 시작과 종료 알림을 따로 설정하고 싶다는 [사용자 요청](https://github.com/YangSiJun528/jungle-bell/issues/13)을 받아 각 알림을 켜고 끄거나 반복 간격을 바꿀 수 있도록 [v0.2.0](https://github.com/YangSiJun528/jungle-bell/releases/tag/v0.2.0)에 반영했습니다.

시작 알림만 껐을 때 종료 알림은 발송 대상에 포함되는지 [스케줄러 테스트](https://github.com/YangSiJun528/jungle-bell/blob/88998b146b6fb7476482bb4f33308886c8d4b718/src-tauri/src/scheduler.rs#L488-L525)로 확인했습니다.

</div>

<figure>
<img src="/images/portfolio/jungle-bell-notifications.png" alt="시작 출석과 종료 출석 알림 설정 화면">
<figcaption>출석 알림 설정 화면</figcaption>
</figure>
</section>

<h4 class="portfolio-label">AI를 활용한 개발과 설계 규칙 자동 검사</h4>

Codex에서 구현과 리뷰를 맡는 에이전트를 나눴습니다. 출석 판단 로직이 서버 응답 형식에 의존하지 않도록 API 모듈에서 타입만 가져와도 [의존성 검사](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/.dependency-cruiser.cjs)가 실패하도록 설정했습니다. 이 검사와 린트, 타입 검사, 테스트를 [GitHub&nbsp;Actions](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/.github/workflows/ci.yml)에서 실행했습니다.

<header class="portfolio-project-header" id="bracket-pair-guides">
<img class="portfolio-logo" src="/images/portfolio/portfolio-bracket-pair-guides-logo.svg" alt="Bracket Pair Guides">
<div>
<h3>Bracket Pair Guides <small><a target="_blank" rel="noopener" href="https://github.com/YangSiJun528/bracket-pair-guides">GitHub</a> <span aria-hidden="true">|</span> <a target="_blank" rel="noopener" href="https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides">JetBrains Marketplace</a></small></h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 08. - 현재</span><br>Java, Kotlin, IntelliJ Platform SDK</div>
</div>
</header>

JetBrains IDE에서 커서가 놓인 코드 블록의 범위를 선으로 표시합니다. **누적 다운로드 1,000회 이상**

변경 전후를 비교할 수 있도록 PR 댓글에 [UI 테스트 화면](https://github.com/YangSiJun528/bracket-pair-guides/pull/73#issuecomment-5740253751)과 [성능 회귀 검사 결과](https://github.com/YangSiJun528/bracket-pair-guides/pull/74#issuecomment-5748679523)를 자동으로 남겼습니다.

<header class="portfolio-project-header" id="hello-gsm">
<img class="portfolio-logo" src="/images/portfolio/portfolio-hello-gsm-logo.png" alt="Hello, GSM">
<div>
<h3>Hello, GSM <small><a target="_blank" rel="noopener" href="https://github.com/themoment-team/hellogsm-server">GitHub</a> <span aria-hidden="true">|</span> <a target="_blank" rel="noopener" href="https://www.hellogsm.kr/">Website</a></small></h3>
<div class="portfolio-meta">백엔드 파트 리드 (6명 팀) <span class="portfolio-date">2022. 04. - 2023. 11.</span><br>Java, Spring Boot, Spring Security, MySQL, Redis, AWS</div>
</div>
</header>

광주소프트웨어마이스터고 신입생 입학 지원 서비스입니다. 초기 개발부터 참여해 본인 인증과 입학 전형별 평가 배치를 구현했습니다. 운영과 개발 절차를 문서로 남겨 인계했고 서비스는 현재도 운영 중입니다.

</section>
