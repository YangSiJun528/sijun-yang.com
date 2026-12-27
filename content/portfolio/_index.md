+++
aliases = ["/ko/portfolio/"]
title = "포트폴리오"
description = "소프트웨어 엔지니어 양시준의 실무 경험과 오픈소스 기여, 직접 만든 프로젝트를 소개합니다."
template = "document.html"

[extra]
layout = "portfolio"
pdf = "/portfolio/sijun-yang-portfolio.pdf"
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
<div>
<h3 id="airbridge">Airbridge - <span>(주)에이비일팔공</span></h3>
<div class="portfolio-meta">Backend Engineer Intern (Foundation Squad) <span class="portfolio-date">2026. 10. - 현재</span><br>
Kotlin, Spring Boot, MySQL, AWS</div>
</div>
</header>

Airbridge는 웹과 앱에서 광고 성과를 측정하는 서비스입니다.

<h4 class="portfolio-label">주요 업무</h4>

- 광고 성과 리포트 API와 비동기 워커 유지보수
- 레거시 서버의 메일 발송 기능을 공용 메일 시스템으로 이관
- 서버 오류 원인 분석과 백엔드 온콜 참여

<h4 class="portfolio-label">주요 프로젝트</h4>

<section class="portfolio-work" aria-labelledby="report-api">

##### AI 에이전트를 위한 리포트 API 개선 {#report-api}

AI 에이전트 연동은 다른 팀이 맡았고 저는 공개 리포트 API 5개 영역의 요청 검증과 오류 처리를 개선했습니다. 일부 리포트는 잘못된 조회 조건에 빈 결과나 서버 오류를 반환해 어떤 값을 고쳐야 할지 알기 어려웠습니다. 필드별 입력 조건을 명세에 정리하고 **오류 응답에 잘못된 필드와 이유를 담았습니다.**

###### 하위 호환성을 고려한 검증 규칙

새 규칙을 일괄 적용하면 고객사가 저장한 리포트가 열리지 않을 수 있었습니다. 운영 로그와 저장된 리포트 설정을 대조해 새 규칙으로 거절될 요청을 찾았습니다. 첫 조사에서 놓쳤던 **오류 없이 조회 결과만 달라지는 요청**도 추가로 확인했습니다.

| 검토 대상 | 적용한 변경 |
| --- | --- |
| 정렬 조건 | 외부 연동에서 매일 복수 정렬을 쓰는 리포트는 기존 동작을 유지했습니다. 사용 기록이 없는 리포트에서만 정렬 조건을 하나로 제한했습니다. |
| 잘못된 입력 | 기존에 서버 오류로 처리하던 일부 요청은 HTTP 400을 반환하도록 바꿨습니다. |
| 지표 목록 | 지표 목록이 에이전트의 처리 한도를 넘어 필요한 필드만 받는 옵션을 추가했습니다. 기본 응답은 유지했고 해당 요청에 옵션을 적용하자 응답 크기가 기존의 **약 4분의 1**로 줄었습니다. |

오류 응답 전체를 비교하는 테스트를 추가했습니다. 검증 환경에서는 저장한 리포트와 공유 링크, 대시보드에서 기존처럼 결과를 조회할 수 있는지 확인했습니다.

</section>

<section class="portfolio-work" aria-labelledby="spring-boot-upgrade">

##### 리포트 서비스의 Spring Boot 4 전환 {#spring-boot-upgrade}

기존 버전의 지원 종료에 대비해 Spring Boot 3에서 4로 업그레이드했습니다. Jackson도 2에서 3으로 바뀌어 기존에 저장한 리포트가 그대로 열리는지, 같은 조건으로 조회하면 같은 결과가 나오는지 확인했습니다.

- **저장 데이터**　저장된 JSON과 최근 요청 본문을 Jackson 2와 3으로 각각 읽고 다시 써서 결과를 비교했습니다.
- **API와 비동기 작업**　운영 환경과 검증 환경에 같은 요청을 보내 JSON과 CSV 응답, 비동기 작업 결과를 대조했습니다.

마이그레이션 테스트 중 **Jackson 3에서 일부 리포트 요청을 읽지 못하는 문제**와 요청 헤더 처리 차이를 찾아 수정했습니다. 운영 환경에 배포한 뒤 24시간 동안 서버 오류가 늘지 않았는지 확인했습니다.

</section>

</section>

<section class="portfolio-company" id="igotin-career" aria-labelledby="igotin">
<header class="portfolio-project-header">
<img class="portfolio-logo" src="/images/portfolio/portfolio-igotin-logo.png" alt="">
<div>
<h3 id="igotin">IGOTIN - <span>(주)본딧커뮤니티코리아</span></h3>
<div class="portfolio-meta">백엔드 개발자 <span class="portfolio-date">2024. 07. - 2026. 02.</span><br>
Kotlin, Spring Boot, JPA, PostgreSQL, Redis Pub/Sub, AWS</div>
</div>
</header>

IGOTIN은 북미 대학생을 위한 대학별 커뮤니티입니다.

<h4 class="portfolio-label">주요 업무</h4>

- 커뮤니티 가입 승인, 채팅, 알림 API 개발 및 운영
- 미처리 신고, 채팅, 게시 요청을 대학별로 조회하는 관리자 API 개발
- Slack과 Google Sheets를 활용한 일일 통계 보고 자동화
- 마케터의 통계 조회를 위해 읽기 전용 DBHub MCP 서버를 Codex에 연결해 시범 운영

<h4 class="portfolio-label">주요 프로젝트</h4>

<section class="portfolio-work" aria-labelledby="instagram-upload">

##### Instagram 게시 자동화와 실패 복구 {#instagram-upload}

운영팀은 학교별 Instagram 계정 수백 개를 관리하며 학생들의 자기소개를 올렸습니다. 스토리만 올라가고 피드 게시가 실패하면 개발자에게 복구를 요청해야 했습니다. 운영자가 **실패한 단계부터 직접 재개**할 수 있도록 게시 과정을 나누자고 제안하고 백엔드 설계부터 구현과 배포까지 주도했습니다.

###### 게시 요청과 작업 실행 분리

기존에는 한 번의 HTTP 요청으로 스토리와 피드를 연달아 게시했습니다. 피드 게시만 실패해도 처음부터 다시 시도하면 스토리가 두 번 올라갈 수 있었습니다.

API는 작업을 등록한 뒤 바로 응답하도록 바꿨습니다. 워커는 게시 한도 확인, 스토리 게시, 피드 게시, 내부 상태 갱신을 차례로 처리하고 단계별 결과를 DB에 기록합니다.

작업 예약에는 db-scheduler를 선택했습니다. 기존 PostgreSQL을 작업 큐로 쓸 수 있어 소규모 팀에서 별도의 메시지 브로커를 운영할 필요가 없었습니다.

<figure class="portfolio-flow">
<img src="/images/portfolio/instagram-jobs.svg" width="680" height="388" alt="관리 API가 PostgreSQL에 작업을 등록하면 워커가 예약한 단계를 실행합니다. 성공하면 결과를 저장하고, 실패하면 오류를 기록해 재시도하거나 운영자의 재개를 기다립니다.">
<ol>
<li>관리 API가 작업을 등록하면 워커가 예약된 단계를 실행합니다.</li>
<li>성공하면 결과를 저장하고 다음 단계를 예약합니다. 남은 단계가 없으면 작업을 마칩니다.</li>
<li>실패하면 오류와 중단 지점을 기록하고, 같은 단계를 재시도하거나 운영자의 재개를 기다립니다.</li>
</ol>
<figcaption>Instagram 게시 단계별 실행과 복구 과정</figcaption>
</figure>

###### 자동 재시도와 운영자의 수동 재개

스토리 게시에 성공한 기록이 있으면 피드 게시만 다시 예약합니다. 각 게시 단계에서 최대 세 번 재시도하고 대기 시간은 10초, 30초, 90초로 늘렸습니다. 그래도 실패하면 운영자가 관리자 화면에서 오류를 확인하고 재개할 단계를 지정할 수 있도록 관리 API를 구현했습니다.

배포 후에는 워커가 게시하는 도중 작업 기록이 삭제돼 실제 게시 결과와 내부 상태가 어긋난 적이 있습니다. 이후 워커가 처리 중인 작업은 삭제할 수 없도록 막았습니다.

</section>

<section class="portfolio-work" aria-labelledby="logging">

##### API 성능 진단 환경 구축 {#logging}

어떤 API가 느린지 파악해도 요청을 처리하는 어느 단계에서 시간이 걸렸는지 알기 어려웠습니다. 팀에서 API별 응답 시간을 비교하고 개별 요청까지 추적할 수 있도록 로그를 정리했습니다.

- **API별 비교**　AWS Athena로 로드 밸런서 로그를 분석했습니다. API별 응답 시간과 오류율을 기간별로 비교하는 SQL을 작성해 팀에 공유했습니다.
- **요청별 추적**　여러 요청의 로그가 뒤섞여 있어 MDC에 요청 ID를 넣었습니다. 같은 ID로 로그를 모으면 한 요청의 처리 과정을 순서대로 볼 수 있습니다.

이 방식으로 게시글 등록 요청을 추적해 **푸시 발송이 끝날 때까지 응답이 지연되는 구간**을 찾았습니다.

</section>

</section>

## 오픈소스 기여 {#open-source}

[전체 오픈소스 기여 내역](https://github.com/YangSiJun528/my-oss-contributions) (저장소 18개, PR 70건 제출, 이슈 19건)

<section class="portfolio-repo">
<h3 id="apache-magpie"><a href="https://github.com/apache/magpie">Apache Magpie</a> <small>PR 16건 병합</small></h3>

오픈소스 프로젝트의 이슈 분류와 코드 리뷰를 돕는 AI 에이전트 도구입니다.

[GitLab 연동 논의](https://github.com/apache/magpie/issues/2681)에서 구현 계획이 겹친 기여자와 역할을 나눴습니다. 저는 API와 CLI의 선택 기준, 권한과 테스트 방법을 [기여 가이드](https://github.com/apache/magpie/pull/2705)에 정리했습니다.

</section>

<section class="portfolio-repo">
<h3 id="spring-initializr"><a href="https://github.com/spring-io/initializr">Spring Initializr</a> <small>2025년 main 반영 PR 수 1위 (6건, 봇 제외)</small></h3>

Spring Boot 프로젝트를 만드는 도구입니다. Kotlin JPA 엔티티에 필요한 all-open 설정이 빠지는 문제를 찾아 [Gradle과 Maven 빌드 파일에 설정을 추가](https://github.com/spring-io/initializr/pull/1576)했습니다.

[YAML 설정 파일 선택 기능](https://github.com/spring-io/initializr/pull/1682)을 추가할 때는 리뷰를 반영해 기존 메타데이터 v2.0 형식을 유지하고 v2.3에 새 옵션을 넣었습니다. [문서와 통합 테스트](https://github.com/spring-io/initializr/pull/1697)도 갱신했습니다.

</section>

<section class="portfolio-repo">
<h3 id="rustpython"><a href="https://github.com/RustPython/RustPython">RustPython</a> <small>OSSCA 2026 멘티 / PR 8건 병합</small></h3>

[os.pread와 os.pwrite](https://github.com/RustPython/RustPython/pull/8730)를 Rust로 구현하며 Python 인터프리터가 운영체제에 파일 읽기와 쓰기를 요청하는 과정을 익혔습니다.

</section>

## 개인 및 팀 프로젝트 {#projects}

<header class="portfolio-project-header" id="jungle-bell">
<img class="portfolio-logo" src="/images/portfolio/portfolio-jungle-bell-logo.png" alt="">
<div>
<h3>Jungle Bell <small><a href="https://github.com/YangSiJun528/jungle-bell">GitHub</a></small></h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 03. - 2026. 10.</span></div>
</div>
</header>

<section class="portfolio-app">
<div>

크래프톤 정글에서 학습을 시작하고 마칠 때 출석 확인을 자주 잊어 데스크톱 알림 앱을 만들었습니다. 작업 중인 화면에서 출석 상태를 확인하고 알림을 받을 수 있습니다.

**사용자 40명 이상, 운영 기간 평균 DAU 약 25명**

#### 시작 알림과 종료 알림 분리 {#notifications}

학습 시작과 종료 알림을 따로 설정하고 싶다는 [사용자 요청](https://github.com/YangSiJun528/jungle-bell/issues/13)을 받았습니다. 각 알림을 켜고 끄거나 반복 간격을 바꿀 수 있도록 [v0.2.0](https://github.com/YangSiJun528/jungle-bell/releases/tag/v0.2.0)에 반영했습니다.

시작 알림만 껐을 때 종료 알림이 그대로 발송 대상에 남는지 [스케줄러 테스트](https://github.com/YangSiJun528/jungle-bell/blob/88998b146b6fb7476482bb4f33308886c8d4b718/src-tauri/src/scheduler.rs#L488-L525)로 확인했습니다.

</div>
<figure>
<img src="/images/portfolio/jungle-bell-notifications.png" alt="학습 시작과 종료 알림의 사용 여부와 반복 간격을 각각 지정하는 설정 창">
<figcaption>출석 알림 설정 화면</figcaption>
</figure>
</section>

#### AI를 활용한 개발과 의존성 검사 {#jungle-bell-ci}

Codex에서 구현과 리뷰를 맡는 에이전트를 나눴습니다. 출석 판단 로직이 서버 응답 형식에 의존하지 않도록 규칙을 정했습니다. 출석 판단 코드에서 API 모듈의 타입만 가져와도 [의존성 검사](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/frontend/.dependency-cruiser.cjs)가 실패하도록 설정했습니다. 이 검사와 린트, 타입 검사, 테스트를 [GitHub Actions](https://github.com/YangSiJun528/jungle-bell/blob/a0845b5baa7e2264edcf91f2e032bd08197ab51d/.github/workflows/ci.yml)에서 자동으로 실행했습니다.

<header class="portfolio-project-header" id="bracket-pair-guides">
<img class="portfolio-logo" src="/images/portfolio/portfolio-bracket-pair-guides-logo.svg" alt="">
<div>
<h3>Bracket Pair Guides <small><a href="https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides">JetBrains Marketplace</a></small></h3>
<div class="portfolio-meta">개인 프로젝트 <span class="portfolio-date">2026. 08. - 현재</span></div>
</div>
</header>

JetBrains IDE에서 커서가 놓인 코드 블록의 범위를 선으로 표시하는 플러그인입니다. **누적 다운로드 1,000회 이상**을 기록했습니다.

코드를 수정할 때마다 변경 전후를 비교할 수 있도록 PR에 UI 테스트 화면과 성능 검사 결과를 자동으로 남겼습니다. [테스트 PR](https://github.com/YangSiJun528/bracket-pair-guides/pull/74)에 의도적으로 CPU 부하를 넣어 성능 검사를 통과하지 못하면 병합이 차단되는지 확인했습니다.

<header class="portfolio-project-header" id="hello-gsm">
<img class="portfolio-logo" src="/images/portfolio/portfolio-hello-gsm-logo.png" alt="">
<div>
<h3>Hello, GSM <small><a href="https://github.com/themoment-team/hellogsm-server">GitHub</a> <span aria-hidden="true">|</span> <a href="https://www.hellogsm.kr/">Website</a></small></h3>
<div class="portfolio-meta">팀 프로젝트 <span class="portfolio-date">2022. 04. - 2023. 11.</span></div>
</div>
</header>

광주소프트웨어마이스터고 신입생 입학 지원 서비스의 초기 개발부터 참여해 2023년에는 백엔드 팀을 이끌었습니다. 본인 인증과 전형별 평가 배치를 구현하고 운영 절차를 문서로 인계했습니다. 서비스는 현재도 운영 중입니다.
