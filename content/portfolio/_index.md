+++
aliases = ["/ko/portfolio/"]
title = "포트폴리오"
description = "소프트웨어 엔지니어 양시준의 실무 경험과 오픈소스 기여, 직접 만든 프로젝트를 소개합니다."
template = "document.html"

[extra]
layout = "portfolio"
+++

<h1 class="main-title">안녕하세요, 소프트웨어 엔지니어 양시준입니다.</h1>

Java와 Kotlin, Spring Boot를 중심으로 백엔드를 개발해 왔습니다. 제가 만든 서비스를 사람들이 어떻게 쓰는지 살펴보는 걸 좋아합니다. 출석 알림 앱을 배포했을 때 동료들이 어떤 파일을 내려받아야 할지 몰라 설치부터 망설였습니다. 그 모습을 보고 명령어 한 줄로 설치할 수 있게 바꿨습니다.

고등학교 때 팀원들과 신입생 입학 지원 서비스를 만들고 졸업 후에는 스타트업에서 북미 대학생 커뮤니티의 백엔드를 개발하고 운영했습니다. 실무를 경험하면서 컴퓨터 과학의 기초를 더 다지고 싶어 크래프톤 정글에 참여했습니다. 이후 더 큰 서비스와 개발 조직을 경험하고자 AB180에 인턴으로 합류했습니다.

고등학생 때부터 오픈소스에 기여하고 필요한 도구를 직접 만들어 배포해 왔습니다. 요즘은 사내 스터디에서 동료들과 Go를 공부합니다. 개발과 업무 정리에는 Codex와 Claude Code를 활용하고 코드 변경은 정적 검사와 테스트로 확인합니다.

<section class="portfolio-profile" id="profile" aria-labelledby="profile-heading">
<h2 id="profile-heading">프로필</h2>
<div class="portfolio-profile-content">
<img class="portfolio-profile-photo" src="/images/portfolio/sijun-yang.webp" alt="양시준 프로필 사진" width="750" height="750">
<ul class="portfolio-profile-links" aria-label="연락처와 프로필 링크">
<li>Email <a href="mailto:yangsijun5528@gmail.com">yangsijun5528@gmail.com</a></li>
<li>GitHub <a href="https://github.com/YangSiJun528">@YangSiJun528</a></li>
<li>LinkedIn <a href="https://www.linkedin.com/in/sijun-yang/">sijun-yang</a></li>
<li>Hackers' Pub <a href="https://hackers.pub/@sijun_yang">@sijun_yang</a></li>
</ul>
</div>
</section>

## 경력 {#career}

<section class="portfolio-company" aria-labelledby="airbridge">
<header class="portfolio-project-header" id="ab180-current-role">
<img class="portfolio-logo portfolio-logo--ab180" src="/images/portfolio/portfolio-ab180-logo.png" alt="">
<div class="portfolio-employment">
<h3 id="airbridge">Airbridge <span>(주)에이비일팔공</span></h3>
<div>Backend Engineer Intern (Foundation&nbsp;Squad)</div>
<div>Kotlin, Spring&nbsp;Boot, MySQL, AWS</div>
<div><time datetime="2026-10">2026. 10.</time> - 현재</div>
</div>
</header>

Airbridge는 웹과 앱에서 광고 성과를 측정하는 서비스입니다.

#### 주요 업무 {#airbridge-duties}

- 광고 성과 리포트 API와 비동기 워커 유지보수, 백엔드 온콜 참여
- 리포트 API의 요청 검증과 오류 응답 개선, 리포트별 저장 형식 통일
- AI 에이전트의 리포트 조회와 저장을 위한 도구 명세와 프롬프트 작성
- 리포트 백엔드의 Spring Boot 업그레이드와 인증 라이브러리 교체
- 레거시 서버에서 발송하던 데이터 추출 완료 메일을 공용 메일 시스템으로 이관

<section class="portfolio-work" aria-labelledby="report-api">

#### 리포트 API 개선과 AI 에이전트 연동 지원 {#report-api}

Airbridge의 AI 에이전트 [Pilot](https://www.airbridge.io/ko/product/airbridge-ai)이 리포트를 조회하고 저장할 수 있도록 공개 API와 내부 API를 도구로 정의하고, 도구별 명세와 프롬프트를 작성했습니다.

##### 리포트 저장 형식 통일과 요청 검증

리포트마다 저장 API의 형식이 달라 같은 기능을 여러 번 수정해야 했습니다. 운영 로그에서 저장 API를 정기적으로 쓰는 외부 연동이 없음을 확인하고 **요청과 응답 형식을 통일하자고 제안했습니다.**

저장 형식부터 바꾸면 이전 버전의 화면에서 새 리포트를 열지 못할 수 있었습니다. 리뷰어와 논의해 **서버와 화면이 두 형식을 모두 읽도록 먼저 배포하고 저장 형식은 마지막에 바꿨습니다.**

조회 API에서는 특정 필드가 들어오면 다른 리포트의 기준으로 집계한 값이 정상 응답으로 돌아왔습니다. 영향을 받는 외부 연동을 찾아 PM, 리뷰어와 대응을 논의했습니다. 해당 요청은 조회 전에 거절하고 잘못된 필드와 이유를 응답에 담았습니다.

##### Pilot의 리포트 조회와 저장

AI 에이전트 Pilot이 지표 목록을 한 번에 처리하지 못해 필요한 필드만 반환하는 옵션을 추가했습니다. 테스트 앱에서 같은 요청으로 비교하니 응답 크기가 **기존의 약 4분의 1**로 줄었습니다.

옵션을 쓰지 않으면 기존 응답을 받도록 했습니다. PM과 두 개발팀에 응답 크기와 실패 사례를 공유하고 대응을 논의했습니다. 이후 에이전트 팀은 응답 요약과 재호출 방식을 바꿨습니다.

Pilot이 같은 요청의 조회 기간을 다르게 해석해, 프롬프트에 기본 해석을 적고 그래도 모호하면 사용자에게 먼저 묻도록 했습니다.

</section>

<section class="portfolio-work" aria-labelledby="spring-boot-upgrade">

#### 리포트 서버와 워커의 Spring Boot 3.x → 4.x 전환 {#spring-boot-upgrade}

Jackson 3로 전환하면서 **기존 리포트를 읽고 API 응답 형식을 유지하는 데 필요한 설정만** 남겼습니다. Jackson 2의 동작을 모두 복원하면 다음 업그레이드에서도 예외 설정을 하나씩 다시 검토해야 하기 때문입니다.

저장된 설정과 요청 본문을 두 버전으로 읽고 다시 쓴 결과를 비교했습니다. 쿼리와 작업 결과는 단위 테스트로 검증하고, 공통 설정에는 유지하는 이유와 제거할 수 있는 조건을 적었습니다. Jackson 3에서 일부 쿼리의 JSON 구조가 달라져 리포트 조회가 실패할 수 있는 문제를 배포 전에 찾아 고쳤습니다.

모든 요청을 재현하기엔 비용이 커 JSON 구조와 지표별로 표본을 골라 운영 환경과 검증 환경의 응답과 작업 결과를 대조했습니다. 배포 후 24시간 동안 업그레이드로 인한 서버 오류는 발견하지 못했습니다.

</section>

</section>

<section class="portfolio-company" id="igotin-career" aria-labelledby="igotin">
<header class="portfolio-project-header">
<img class="portfolio-logo" src="/images/portfolio/portfolio-igotin-logo.png" alt="">
<div class="portfolio-employment">
<h3 id="igotin">IGOTIN <span>(주)본딧커뮤니티코리아</span></h3>
<div>백엔드 개발자</div>
<div>Kotlin, Spring&nbsp;Boot, JPA, PostgreSQL, Redis&nbsp;Pub/Sub, AWS</div>
<div><time datetime="2024-07">2024. 07.</time> - <time datetime="2026-02">2026. 02.</time></div>
</div>
</header>

IGOTIN은 북미 대학생을 위한 대학별 커뮤니티입니다.

#### 주요 업무 {#igotin-duties}

- 커뮤니티 가입 승인, 게시글, 채팅, 알림 API 개발 및 운영
- WebSocket과 Redis Pub/Sub 기반 실시간 채팅 서버 개발
- 대학별 신고 및 게시 요청 조회용 관리자 API 개발과 Instagram 게시 자동화
- 요청별 로그 추적 환경 구축과 API 성능 개선
- Slack과 Google Sheets로 일일 통계 보고 자동화, 사내 통계 조회용 MCP 서버 시범 운영

<section class="portfolio-work" aria-labelledby="instagram-upload">

#### Instagram 게시 자동화와 실패 복구 {#instagram-upload}

피드 게시에 실패하면 운영팀은 개발자에게 복구를 요청해야 했습니다. 저는 **운영자가 실패한 단계부터 Instagram 게시를 직접 재개하는 방식**을 제안했습니다. 백엔드 설계부터 구현과 배포까지 맡았습니다.

##### 게시 요청과 작업 실행 분리

운영팀은 학교별 Instagram 계정 수백 개에 학생들의 자기소개를 올렸습니다. 스토리와 피드를 한 요청에서 연달아 게시하다 보니 피드만 실패했을 때 처음부터 다시 시도하면 스토리가 두 번 올라갈 수 있었습니다.

API는 작업을 등록한 뒤 바로 응답하도록 바꿨습니다. 워커는 게시 한도 확인, 스토리 게시, 피드 게시, 내부 상태 갱신을 차례로 처리하고 단계별 결과를 DB에 기록합니다.

작업 예약에는 [db-scheduler](https://github.com/kagkarlsson/db-scheduler)를 선택했습니다. 기존 PostgreSQL을 작업 큐로 쓸 수 있어 소규모 팀에서 별도의 메시지 브로커를 운영할 필요가 없었습니다.

<figure class="portfolio-flow">
<img src="/images/portfolio/instagram-jobs.svg" width="680" height="388" alt="관리 API가 PostgreSQL에 작업을 등록하면 워커가 예약한 단계를 실행합니다. 성공하면 결과를 저장하고, 실패하면 오류를 기록해 재시도하거나 운영자의 재개를 기다립니다.">
<ol>
<li>관리 API가 작업을 등록하면 워커가 예약된 단계를 실행합니다.</li>
<li>성공하면 결과를 저장하고 다음 단계를 예약합니다. 남은 단계가 없으면 작업을 마칩니다.</li>
<li>실패하면 오류와 중단 지점을 기록하고, 같은 단계를 재시도하거나 운영자의 재개를 기다립니다.</li>
</ol>
<figcaption>Instagram 게시 단계별 실행과 복구 과정</figcaption>
</figure>

##### 자동 재시도와 운영자의 수동 재개

자동 재시도에는 지수적 백오프를 적용했습니다. 스토리 게시에 성공한 뒤 피드만 다시 시도한 사례를 운영 기록에서 확인했습니다. 재시도 한도에 도달하면 운영자가 오류를 확인하고 재개할 단계를 고를 수 있도록 관리 API를 구현했습니다.

배포 후에는 워커가 게시하는 도중 작업 기록이 삭제돼 실제 게시 결과와 내부 상태가 어긋난 적이 있습니다. 이후 워커가 처리 중인 작업은 삭제할 수 없도록 막았습니다.

</section>

<section class="portfolio-work" aria-labelledby="logging">

#### 요청별 로그 추적과 AWS Athena 도입 {#logging}

여러 요청의 로그가 뒤섞여 있어 MDC에 요청 ID를 추가했습니다. CloudWatch에서 요청 ID로 검색하면 한 요청의 처리 과정을 따라갈 수 있게 됐습니다.

개별 로그만으로는 어느 API에서 지연이 반복되는지 알기 어려웠습니다. **운영 트래픽을 기준으로 개선 우선순위를 정하려고 AWS Athena를 도입했습니다.** 로드 밸런서의 접근 로그를 S3에 저장하고, API별 요청 수와 응답 시간 분포를 비교하는 쿼리를 작성해 팀에 공유했습니다.

게시글 등록 API의 p95 응답 시간이 5초를 넘는 채널이 있었습니다. 요청 로그를 따라가 보니 게시글을 저장한 뒤 푸시 발송이 끝나야 응답을 보냈습니다. 발송을 비동기로 분리한 뒤 같은 세 채널에서 다시 측정하니 **p95 응답 시간이 모두 90% 이상 줄었습니다.**

</section>

</section>

## 오픈소스 기여 {#open-source}

전체 오픈소스 기여 내역은 [GitHub](https://github.com/YangSiJun528/my-oss-contributions)에서 확인할 수 있습니다.

<section class="portfolio-repo">
<h3 id="apache-magpie"><a href="https://github.com/apache/magpie">apache/magpie</a></h3>

Apache Magpie는 오픈소스 프로젝트의 이슈 분류와 코드 리뷰를 돕는 AI 에이전트용 스킬 모음입니다.

Apache Magpie 메일링 리스트와 GitHub에서 [프로젝트 운영 원칙](https://lists.apache.org/thread/r4tlrttc163tmvlj4k0bcvpfmtsrokr0)과 [AI 도구 지원 방향](https://github.com/apache/magpie/issues/3352)을 꾸준히 논의하고 있습니다.<br>
PR과 이슈를 합쳐 **20건 이상** 작성했습니다.

</section>

<section class="portfolio-repo">
<h3 id="spring-initializr"><a href="https://github.com/spring-io/initializr">spring-io/initializr</a></h3>

Spring Initializr는 선택한 언어와 빌드 도구, 의존성에 맞춰 Spring Boot 프로젝트를 생성하는 도구입니다.

누적 커밋 수는 [22건](https://github.com/spring-io/initializr/graphs/contributors)으로, Spring 팀 외 기여자 중 **1위**입니다.

- Spring Boot 프로젝트를 생성할 때 설정 파일 형식으로 [YAML](https://github.com/spring-io/initializr/pull/1682)을 선택할 수 있게 했습니다.
- Kotlin JPA 엔티티의 지연 로딩을 위해 Gradle과 Maven 빌드 파일에 [all-open 설정](https://github.com/spring-io/initializr/pull/1576)을 추가했습니다.

</section>

<section class="portfolio-repo">
<h3 id="rustpython"><a href="https://github.com/RustPython/RustPython">RustPython/RustPython</a></h3>

RustPython은 Rust로 구현한 Python 인터프리터입니다.

2026년 오픈소스 컨트리뷰션 아카데미(OSSCA) **멘티 과정을 수료했습니다.**<br>
프로그래밍 언어와 인터프리터에 관심이 있어 RustPython 프로젝트를 선택했습니다.

</section>

## 개인 및 팀 프로젝트 {#projects}

<header class="portfolio-project-header" id="jungle-bell">
<img class="portfolio-logo portfolio-logo--project" src="/images/portfolio/portfolio-jungle-bell-logo.png" alt="">
<div>
<h3>Jungle Bell</h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 03. - 2026. 10.</span><br>
<a href="https://github.com/YangSiJun528/jungle-bell" aria-label="GitHub (Jungle Bell)">GitHub</a> <span aria-hidden="true">|</span> <a href="/archives/jungle-bell/install.html">설치 가이드</a></div>
</div>
</header>

<section class="portfolio-app">
<div>

크래프톤 정글에서 출석 확인을 자주 잊어 직접 만든 데스크톱 앱입니다. 출석 상태를 보여 주고 학습 시작과 종료에 맞춰 알림을 보냅니다.

**사용자 40명 이상, 운영 기간 평균 DAU 약 25명**

#### 시작 알림과 종료 알림 분리 {#notifications}

시작과 종료 알림의 반복 간격을 따로 설정하고 싶다는 [사용자 요청](https://github.com/YangSiJun528/jungle-bell/issues/13)을 받았습니다. 알림별로 사용 여부와 반복 간격을 정할 수 있도록 [설정을 분리했습니다](https://github.com/YangSiJun528/jungle-bell/releases/tag/v0.2.0).

시작 알림만 껐을 때 종료 알림은 발송 대상으로 남는지 [스케줄러 테스트](https://github.com/YangSiJun528/jungle-bell/blob/88998b146b6fb7476482bb4f33308886c8d4b718/src-tauri/src/scheduler.rs#L488-L525)로 확인했습니다.

</div>
<figure>
<img src="/images/portfolio/jungle-bell-notifications.png" alt="학습 시작과 종료 알림의 사용 여부와 반복 간격을 각각 지정하는 설정 창">
<figcaption>출석 알림 설정 화면</figcaption>
</figure>
</section>

#### AI를 활용한 개발과 의존성 검사 {#jungle-bell-ci}

Codex에서 구현과 리뷰를 서로 다른 에이전트에 맡겼습니다. 서버 응답 형식이 바뀌어도 출석 판단 로직을 다시 고치지 않도록 API 모듈과 분리했습니다.

출석 판단 코드가 API 모듈의 타입만 가져와도 [의존성 검사](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/.dependency-cruiser.cjs)가 실패합니다. 이 검사와 린트, 타입 검사, 테스트를 [GitHub Actions](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/.github/workflows/ci.yml)에서 자동으로 실행했습니다.

<header class="portfolio-project-header" id="bracket-pair-guides">
<img class="portfolio-logo portfolio-logo--project" src="/images/portfolio/portfolio-bracket-pair-guides-logo.svg" alt="">
<div>
<h3>Bracket Pair Guides</h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 08. - 현재</span><br>
<a href="https://github.com/YangSiJun528/bracket-pair-guides" aria-label="GitHub (Bracket Pair Guides)">GitHub</a> <span aria-hidden="true">|</span> <a href="https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides">JetBrains Marketplace</a></div>
</div>
</header>

JetBrains IDE에서 커서가 놓인 코드 블록의 범위를 선으로 표시하는 플러그인입니다.

**누적 다운로드 1,000회 이상**

Bracket Pair Guides의 성능 검사에서 경고가 나와도 병합할 수 있었습니다. [검사를 필수로 바꾸고](https://github.com/YangSiJun528/bracket-pair-guides/pull/75) [테스트 PR](https://github.com/YangSiJun528/bracket-pair-guides/pull/74)에서 일부러 CPU 부하를 높여 병합이 차단되는지 확인했습니다.

<header class="portfolio-project-header" id="hello-gsm">
<img class="portfolio-logo portfolio-logo--project" src="/images/portfolio/portfolio-hello-gsm-logo.svg" alt="">
<div>
<h3>Hello, GSM</h3>
<div class="portfolio-meta">팀 프로젝트 <span class="portfolio-date">2022. 04. - 2023. 11.</span><br>
<a href="https://github.com/themoment-team/hellogsm-server" aria-label="GitHub (Hello, GSM)">GitHub</a> <span aria-hidden="true">|</span> <a href="https://www.hellogsm.kr/">웹사이트</a></div>
</div>
</header>

광주소프트웨어마이스터고의 신입생 입학 지원 서비스로 현재도 운영 중입니다.

Hello, GSM 개발 초기부터 참여해 2023년에는 백엔드 팀을 이끌었습니다. 지원자 본인 인증과 접수번호 부여, 전형별 평가, 학과 배정 기능을 구현했습니다. 운영 절차는 문서로 정리해 인계했습니다.
