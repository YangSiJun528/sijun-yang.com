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

Java와 Kotlin, Spring Boot를 중심으로 백엔드를 개발해 왔습니다. 개발의 가치는 기술을 통해 사람들의 불편을 해결하는 데 있다고 생각합니다. 이를 위해 업무 영역에 구애받지 않고 필요한 기술을 익히며, 직접 서비스를 기획하고 개발하고 운영하는 경험을 쌓아 왔습니다.

실무에서 AI를 활용하며 구현 비용이 낮아질수록 기술적 판단과 검증의 중요성이 커진다고 느꼈습니다. 판단의 기반이 되는 CS 기본기를 다지고자 크래프톤 정글에 참여했으며, 이후 더 큰 규모의 서비스와 개발 조직을 경험하고자 AB180에 합류했습니다.

고등학생 때부터 오픈소스 기여와 개인 프로젝트를 꾸준히 이어오고 있습니다. 지금까지 18개 오픈소스 저장소에 기여했으며, 개발 과정에서 느낀 불편을 해결하기 위해 만든 IDE 플러그인은 누적 다운로드 1,000회를 넘겼습니다.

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
Kotlin, Spring Boot, MySQL, AWS</div>
</div>
</header>

Airbridge는 웹과 앱의 광고 성과를 측정하고 사용자 행동을 분석하는 서비스입니다.

<h4 class="portfolio-label">주요 기여</h4>

- 광고 성과 리포트 API와 비동기 워커 유지보수, 백엔드 온콜 참여
- AI 에이전트가 공개 API를 활용하기 쉽도록 요청 검증과 오류 메시지, API 명세 개선
- Spring Boot 4 업그레이드 및 운영 배포, 레거시 서버의 메일 발송 기능 이관

#### 공개 API의 요청 검증과 하위 호환성

리포트 API 5개 영역의 검증 규칙을 정리하며 운영 로그와 저장된 설정을 대조했습니다. 정렬 조건을 여러 개 보내는 요청은 기존 고객이 그 형식을 쓰지 않는 리포트에서만 거절했습니다.

오류 응답에는 잘못된 필드와 이유를, API 명세에는 필드별 입력 조건을 적었습니다. 지표 목록이 에이전트의 처리 한도를 넘어 필요한 필드만 반환하는 옵션을 추가했습니다. 기본 응답은 유지하고, 옵션을 적용한 응답은 기존의 약 4분의 1로 줄였습니다.

#### Spring Boot 3에서 4로 업그레이드

같은 요청을 운영 환경과 검증 환경에 보내 JSON과 CSV 응답, 비동기 작업 결과를 비교했습니다. Jackson&nbsp;3에서 일부 요청을 읽지 못하는 문제를 고친 뒤 배포하고 24시간 동안 서버 오류를 점검했습니다.

</section>

<section class="portfolio-sheet" id="igotin-career" aria-label="IGOTIN 경력과 운영 도구 개선">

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
- 사용자 검색, 신고 처리, 대학별 운영 현황 조회 등 관리자 기능 개발
- 가입과 활동 통계 집계, 일일 통계 보고 자동화
- Instagram 게시 자동화와 실패한 작업의 복구를 위한 백엔드 설계 및 구현

#### 대학별 미처리 업무 조회

여러 대학의 커뮤니티를 관리하는 운영팀은 어디에 처리할 일이 남았는지 확인해야 했습니다. 신고와 채팅, Instagram 게시 요청 건수를 대학별로 집계하고, 관리자 대시보드에서 **조치가 필요한 대학만 조회할 수 있도록** API에 필터를 추가했습니다.

#### 일일 통계 집계와 마케터의 데이터 조회 지원

**정기 보고**&nbsp; 가입, 재방문, 결제, 게시 활동을 매일 집계해 전체 통계와 대학별 통계를 저장했습니다. 기존에 Slack으로 보내던 일일 통계를 Google Sheets에도 자동으로 기록하고, 시트에서 일부 지표가 누락되던 문제를 고쳤습니다.

**수시 조회**&nbsp; 정기 보고에 없는 데이터도 마케터가 직접 조회할 수 있도록 읽기 전용 DBHub MCP 서버를 Codex에 연결해 시범 운영했습니다. 자연어로 데이터를 조회할 수 있었지만, 초기 설정과 인증에는 여전히 개발자의 도움이 필요했습니다.

#### Instagram 통계 수집 중 발생한 트랜잭션 타임아웃

일일 통계 수집 배치가 실패해 시트 갱신이 멈췄습니다. 쿼리 실행 시간과 처리량을 확인한 뒤, 배치가 실패하기까지 걸린 약 5분이 DB의 유휴 트랜잭션 제한 시간과 일치한다는 점에 주목했습니다.

통계 수집 대상을 조회한 뒤 Instagram API의 응답을 기다리는 동안에도 트랜잭션이 열려 있었습니다. 대상 조회와 결과 저장을 별도 트랜잭션으로 나누고, **외부 API 호출은 트랜잭션 밖으로 옮겼습니다.**

#### 운영 로그를 활용한 API 성능 진단 {#logging}

여러 요청의 로그가 뒤섞여 있어 응답이 늦어지면 원인을 찾기 어려웠습니다. 먼저 느린 API를 찾고, 해당 요청에서 시간이 걸린 구간을 확인할 수 있도록 로그를 정리했습니다.

- **API별 비교**&nbsp; S3에 저장한 로드 밸런서 로그를 AWS Athena로 분석하고, 응답 시간과 오류율을 API별, 기간별로 비교하는 SQL을 팀에 공유했습니다.
- **요청별 추적**&nbsp; MDC에 요청 ID를 넣어 같은 요청의 로그를 모아 처리 순서대로 확인할 수 있게 했습니다.

</section>

<section class="portfolio-sheet" id="instagram" aria-label="IGOTIN Instagram 게시 작업 복구">

## IGOTIN - Instagram 게시 작업 복구 {#instagram-upload}

운영팀은 학교별 Instagram 계정 500개 이상을 관리하며 학생들의 자기소개를 올렸습니다. 게시 도중 오류가 나면 개발자에게 진행 상황 확인과 복구를 요청해야 했습니다. **운영팀이 직접 작업을 재개할 수 있도록 처리 방식 변경을 제안하고, 백엔드 설계부터 구현과 배포까지 주도했습니다.**

<h5>게시 작업을 단계별로 나눈 이유</h5>

기존에는 한 번의 HTTP 요청으로 피드와 스토리를 게시했습니다. 둘 중 하나만 성공했을 때 전체 작업을 다시 실행하면 이미 게시한 글이 중복으로 올라갈 수 있었습니다.

API는 작업을 등록한 뒤 바로 응답하고, 워커가 게시 한도 확인부터 스토리 게시, 피드 게시, 내부 상태 갱신까지 단계별로 결과를 기록하도록 바꿨습니다. 소규모 팀에서 별도 메시지 브로커를 운영하는 부담을 줄이기 위해 기존 PostgreSQL을 작업 큐로 활용할 수 있는 db-scheduler를 선택했습니다.

<figure class="portfolio-flow">
<img src="/images/portfolio/instagram-jobs.svg" width="680" height="388" alt="각 단계가 성공하면 다음 단계를 예약하거나 작업을 마칩니다. 실패하면 오류를 기록하고 재시도 조건에 따라 같은 단계를 다시 예약하거나 운영자가 재개할 수 있도록 멈춥니다.">
<ol>
<li>워커는 각 단계가 성공하면 결과를 저장하고 다음 단계를 예약합니다. 남은 단계가 없으면 작업을 마칩니다.</li>
<li>실패하면 오류와 실패 지점을 기록합니다. 재시도 조건을 충족하면 같은 단계를 다시 예약하고, 그렇지 않으면 운영자가 재개할 수 있도록 멈춥니다.</li>
</ol>
<figcaption>단계별 실행 결과에 따른 다음 작업과 복구 방식 &nbsp; <a href="/images/portfolio/portfolio-instagram-task-flow.png">흐름도 원본</a></figcaption>
</figure>

<h5>실패한 단계부터 복구</h5>

- **자동 재시도**&nbsp; 스토리를 올린 뒤 피드 게시에 실패하면 피드만 다시 예약합니다. 게시 단계별로 최대 3회까지 재시도하고 간격은 10초, 30초, 90초로 늘렸습니다.
- **수동 재개**&nbsp; 실패 지점과 오류를 기록하고, 지정한 단계부터 재개하는 관리 API를 구현했습니다.

배포 후 작업 도중 기록이 삭제돼 실제 게시 결과와 작업 상태가 어긋난 사례를 확인했습니다. 이후 워커가 처리 중인 작업은 삭제할 수 없도록 막았습니다.

**운영자는 이제 관리자 화면에서 실패 원인을 확인하고, 필요한 단계부터 직접 작업을 재개할 수 있습니다.**

[관리자 화면 전후 비교 예시](@/portfolio/igotin-admin.md)

</section>

<section class="portfolio-sheet" id="open-source" aria-label="오픈소스 기여">

## 오픈소스 기여

고등학교 때 오픈소스에 기여하기 시작했습니다. 평소 쓰는 도구에서 불편한 점을 발견하면 원인을 찾아 이슈를 남기고 수정한 코드와 테스트를 함께 제안합니다.

[전체 오픈소스 기여 내역](https://github.com/YangSiJun528/my-oss-contributions) (저장소 18개, PR 70건, 이슈 19건)

<section class="portfolio-repo">
<h3 id="apache-magpie">Apache Magpie <small>(<a target="_blank" rel="noopener" href="https://github.com/apache/magpie">github.com/apache/magpie</a>)</small></h3>
<div class="portfolio-meta">2026. 12. - 현재 <span class="portfolio-date">PR 16건 병합</span></div>

Magpie는 AI 에이전트를 활용해 오픈소스 프로젝트의 이슈 분류와 코드 리뷰를 돕습니다.

프로젝트에 참여하면서 기여자들이 어떻게 소통하고 일을 나누는지에도 관심이 생겼습니다. 관련 블로그 글과 [공개된 논의](https://github.com/apache/magpie/issues/2681)를 읽으며 서로 다른 의견을 조율하고 프로젝트의 방향을 정해 가는 과정을 살펴보고 있습니다.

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
<div class="portfolio-meta">2026. 07. - 현재 <span class="portfolio-date">PR 8건 병합</span></div>

2026년 **오픈소스 컨트리뷰션 아카데미(OSSCA) 멘티**로 RustPython 프로젝트에 참여했습니다.

[os.pread와 os.pwrite](https://github.com/RustPython/RustPython/pull/8730)를 Rust로 구현하며 Python 인터프리터가 운영체제에 파일 읽기와 쓰기를 요청하는 과정을 익혔습니다.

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
