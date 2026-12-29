+++
aliases = ["/ko/resume/"]
title = "이력서"
description = ""
template = "document.html"

[extra]
layout = "resume"
+++

<header class="resume-header resume-header--compact">
<div class="resume-heading">
<h1 class="main-title">양시준</h1>
<p class="resume-role">Software Engineer</p>
</div>
<ul class="resume-contact" aria-label="연락처">
<li><strong>이메일:</strong> <a href="mailto:yangsijun5528@gmail.com">yangsijun5528@gmail.com</a></li>
<!-- 실제 제출용 이력서에서는 실제 전화번호로 교체하고 tel: 링크를 추가할 것. -->
<li><strong>전화번호:</strong> 010-XXXX-XXXX</li>
<li><strong>GitHub:</strong> <a href="https://github.com/YangSiJun528" target="_blank" rel="me noopener">YangSiJun528</a></li>
</ul>
</header>

## 핵심 역량

<ul class="resume-summary-list">
<li>Kotlin과 Java로 Spring Boot 기반 백엔드 서비스를 개발하고 AWS에서 운영</li>
<li>PostgreSQL 스키마 설계와 쿼리 튜닝, 운영 로그와 지표를 활용한 API 병목 분석</li>
<li>Codex와 Claude Code를 개발과 업무 자동화에 활용하고 CI에서 정적 검사와 테스트로 코드 검증</li>
<li>고등학생 때부터 오픈소스에 기여하고 직접 만든 앱과 IDE 플러그인을 배포</li>
</ul>

## 경력

<div class="resume-entry">
<div class="resume-row resume-row--stack">

### (주)에이비일팔공 (AB180)

<p class="resume-meta">서울 강남</p>
<p class="resume-main">Backend Engineer Intern (Foundation Squad)</p>
<p class="resume-meta"><time datetime="2026-10">2026. 10.</time> - 현재</p>

</div>
<div class="resume-entry-content">

- 광고 리포트 서버와 워커의 Spring Boot 3.x → 4.x 전환 시 응답을 대조해 오류를 고쳤습니다. 온콜에도 참여합니다.
- 리포트 저장 형식 통일을 제안하고 기존 리포트도 열 수 있게 두 형식을 모두 지원한 뒤 새 형식으로 전환했습니다.
- AI 에이전트를 위해 리포트 API가 잘못된 필드와 이유를 반환하도록 바꾸고 도구 명세와 프롬프트를 작성했습니다.

</div>
</div>

<div class="resume-entry">
<div class="resume-row resume-row--stack">

### (주)본딧커뮤니티코리아

<p class="resume-meta">서울 강남</p>
<p class="resume-main">Backend Developer</p>
<p class="resume-meta"><time datetime="2024-07">2024. 07.</time> - <time datetime="2026-02">2026. 02.</time></p>

</div>
<div class="resume-entry-content">

- 북미 대학생 커뮤니티 IGOTIN의 게시글, 채팅, 알림 기능을 Kotlin과 Spring Boot로 개발하고 AWS에서 운영했습니다.
- 운영팀이 개발자 없이 Instagram 게시를 재개할 수 있도록 게시 자동화 개선을 제안하고 배포까지 맡았습니다.<br>
  [db-scheduler](https://github.com/kagkarlsson/db-scheduler)로 스토리와 피드 게시를 분리하고 실패한 단계부터 다시 시작하는 관리 API를 구현했습니다.
- MDC로 요청별 로그를 추적하고 AWS Athena를 도입해 운영 환경에서 응답이 느린 API를 찾았습니다.<br>
  게시글 등록 시 푸시 발송을 비동기로 분리한 뒤 측정한 세 채널 모두에서 p95 응답 시간이 90% 이상 줄었습니다.
- Google Sheets와 Slack API로 일일 통계 보고를 자동화하고 사내 통계 조회용 MCP 서버를 시범 운영했습니다.

</div>
</div>

## 기술

Kotlin, Java, SQL, Spring Boot, JPA, PostgreSQL, Redis, AWS

<div class="two-column-layout">
<div>

## 교육 및 학력

<div class="resume-entry">
<div class="resume-row resume-row--stack">

### 크래프톤 정글

<p class="resume-meta">경기도 용인</p>

</div>
<div class="resume-education-details">
<p class="resume-main">SW-AI Lab 12기</p>
<p class="resume-meta"><time datetime="2026-03">2026. 03.</time> - <time datetime="2026-10">2026. 10.</time></p>

</div>
</div>

<div class="resume-entry">
<div class="resume-row resume-row--stack">

### 광주소프트웨어마이스터고등학교

<p class="resume-meta">광주광역시</p>

</div>
<div class="resume-education-details">
<p class="resume-main">소프트웨어개발과 5기</p>
<p class="resume-meta"><time datetime="2021-03">2021. 03.</time> - <time datetime="2024-01">2024. 01.</time></p>

</div>
</div>

## 프로젝트

<ul class="resume-list">
<li>
<div class="resume-row resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/YangSiJun528/jungle-bell" target="_blank" rel="noopener">Jungle Bell</a></strong></span>
<span class="resume-meta"><time datetime="2026-03">2026. 03.</time> - <time datetime="2026-10">2026. 10.</time></span>
</div>
<div class="resume-main">크래프톤 정글에서 출석 시간을 알려 주는 데스크톱 앱</div>
<div class="resume-main"><span class="resume-project-role">개인 프로젝트</span> 사용자 40명 이상, 평균&nbsp;DAU&nbsp;약&nbsp;25명</div>
</li>
<li>
<div class="resume-row resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/YangSiJun528/bracket-pair-guides" target="_blank" rel="noopener">Bracket Pair Guides</a></strong></span>
<span class="resume-meta"><time datetime="2026-08">2026. 08.</time> - 현재</span>
</div>
<div class="resume-main">JetBrains IDE에서 괄호 쌍을 선으로 잇는 플러그인</div>
<div class="resume-main"><span class="resume-project-role">개인 프로젝트</span> <a href="https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides">누적 다운로드 1,000회 이상</a></div>
</li>
<li>
<div class="resume-row resume-row--stack">
<span class="resume-main"><strong><a href="https://www.hellogsm.kr/" target="_blank" rel="noopener">Hello, GSM</a></strong></span>
<span class="resume-meta"><time datetime="2022-04">2022. 04.</time> - <time datetime="2023-11">2023. 11.</time></span>
</div>
<div class="resume-main">광주소프트웨어마이스터고 입학 지원 서비스</div>
<div class="resume-main"><span class="resume-project-role">초기 개발 참여 후 백엔드 리드</span> 서비스&nbsp;운영&nbsp;중</div>
</li>
</ul>

</div>
<div>

## 자격증

<ul class="resume-list">
<li class="resume-row resume-row--compact"><span class="resume-main">리눅스마스터 2급</span><time class="resume-meta" datetime="2023-06">2023. 06.</time></li>
<li class="resume-row resume-row--compact"><span class="resume-main">SQL 전문가(SQLP)</span><time class="resume-meta" datetime="2022-12">2022. 12.</time></li>
<li class="resume-row resume-row--compact"><span class="resume-main">정보처리산업기사</span><time class="resume-meta" datetime="2022-12">2022. 12.</time></li>
<li class="resume-row resume-row--compact"><span class="resume-main">데이터아키텍처 준전문가(DAsP)</span><time class="resume-meta" datetime="2022-07">2022. 07.</time></li>
</ul>

## 오픈소스

<p class="resume-oss-summary"><a href="https://github.com/YangSiJun528/my-oss-contributions" target="_blank" rel="noopener">전체 오픈소스 기여 내역</a> <small>(PR 70건 이상 제출)</small></p>

<ul class="resume-list">
<li>
<div class="resume-row resume-row--compact resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/search?q=repo%3Aapache%2Fmagpie+author%3AYangSiJun528&type=pullrequests" target="_blank" rel="noopener">Apache Magpie</a></strong></span>
<span class="resume-meta"><time datetime="2026-12">2026. 12.</time> - 현재</span>
</div>
<div class="resume-main">이슈 분류와 코드 리뷰용 AI 에이전트 스킬 모음</div>
</li>
<li>
<div class="resume-row resume-row--compact resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/spring-io/initializr/graphs/contributors" target="_blank" rel="noopener">Spring Initializr</a></strong> (팀 외 커밋 수 1위)</span>
<span class="resume-meta"><time datetime="2024-09">2024. 09.</time> - 현재</span>
</div>
<div class="resume-main">Spring Boot 프로젝트를 만드는 도구</div>
<ul class="resume-detail-list">
<li>Kotlin JPA 엔티티에 <a href="https://github.com/spring-io/initializr/pull/1576" target="_blank" rel="noopener">All-Open 설정</a> 자동 적용</li>
<li>프로젝트 생성 시 <a href="https://github.com/spring-io/initializr/pull/1682" target="_blank" rel="noopener">YAML 설정 파일</a> 선택 지원</li>
</ul>
</li>
<li>
<div class="resume-row resume-row--compact resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/search?q=repo%3ARustPython%2FRustPython+author%3AYangSiJun528+is%3Amerged&amp;type=pullrequests" target="_blank" rel="noopener">RustPython</a></strong> (OSSCA 26 멘티)</span>
<span class="resume-meta"><time datetime="2026-07">2026. 07.</time> - 현재</span>
</div>
<div class="resume-main"><a href="https://github.com/RustPython/RustPython/pull/8730">os.pread와 os.pwrite 구현</a> 등 PR 8건 병합</div>
</li>
</ul>

</div>
</div>
