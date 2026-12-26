+++
aliases = ["/ko/resume/"]
title = "이력서"
description = ""
template = "document.html"

[extra]
layout = "resume"
pdf = "/resume/sijun-yang-resume.pdf"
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
<li>Java, Kotlin, Spring Boot, PostgreSQL 기반 백엔드 서비스 개발 및 AWS 인프라 운영</li>
<li>DB 설계와 쿼리 튜닝, 로그와 지표를 활용한 성능 분석 및 운영 문제 해결</li>
<li>Codex와 Claude Code를 중심으로 업무 전반에 AI를 활용하고, 개발 시 정적 검사와 테스트로 코드 품질 검증</li>
<li>지속적인 오픈소스 기여와 개인 프로젝트 개발을 통한 기술 역량 확장</li>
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

- Kotlin과 Spring Boot 기반 광고 성과 리포트 API와 비동기 워커를 유지보수하며 온콜에도 참여하고 있습니다.
- AI 에이전트가 공개 API를 활용하기 쉽도록 요청 검증을 강화하고 오류 메시지와 API 명세를 개선했습니다.
- Spring Boot를 3.x에서 4.x로 업그레이드하고, 레거시 서버의 웹훅과 메일 발송 기능 이관을 맡았습니다.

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

- 북미 대학생 커뮤니티 IGOTIN에서 Kotlin과 Spring Boot 기반 백엔드 애플리케이션을 개발하고 AWS 환경에서 운영했습니다.
- Instagram 업로드 자동화의 운영 문제를 제기하고 개선안 설계부터 배포까지 주도했습니다. 단일 HTTP 요청에 묶인 업로드를 `db-scheduler` 기반 단계별 백그라운드 작업으로 분리하고 상태 추적과 재시도 등 작업 제어 기능을 구현했습니다.
- MDC와 AWS Athena를 활용해 요청별 로그를 추적하고 API별 응답 시간을 분석할 수 있는 환경을 구축했습니다.<br>
  다수의 API 병목을 개선하고, 게시글 등록 API의 p95 응답 시간을 90% 이상 단축했습니다.
- Slack API와 Google Sheets로 운영 지표 집계를 자동화하고, 사내 DB 조회용 MCP 서버를 구성했습니다.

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
<div class="resume-main">크래프톤 정글의 출석 알림과 생활 정보를 제공하는 앱</div>
<div class="resume-main"><span class="resume-project-role">개인 프로젝트</span> 사용자 40명 이상, DAU 약 25명</div>
</li>
<li>
<div class="resume-row resume-row--stack">
<span class="resume-main"><strong><a href="https://github.com/YangSiJun528/bracket-pair-guides" target="_blank" rel="noopener">Bracket Pair Guides</a></strong></span>
<span class="resume-meta"><time datetime="2026-08">2026. 08.</time> - 현재</span>
</div>
<div class="resume-main">JetBrains IDE에서 괄호의 범위를 표시하는 플러그인</div>
<div class="resume-main"><span class="resume-project-role">개인 프로젝트</span> <a href="https://plugins.jetbrains.com/plugin/33518-bracket-pair-guides">누적 다운로드 1,000회 이상</a></div>
</li>
<li>
<div class="resume-row resume-row--stack">
<span class="resume-main"><strong><a href="https://www.hellogsm.kr/" target="_blank" rel="noopener">Hello, GSM</a></strong></span>
<span class="resume-meta"><time datetime="2022-04">2022. 04.</time> - <time datetime="2023-11">2023. 11.</time></span>
</div>
<div class="resume-main">광주소프트웨어마이스터고 신입생 입학 지원 서비스</div>
<div class="resume-main"><span class="resume-project-role">초기 개발부터 백엔드 리드로 참여</span> 현재도 운영 중</div>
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

<p class="resume-oss-summary"><a href="https://github.com/YangSiJun528/my-oss-contributions" target="_blank" rel="noopener">전체 오픈소스 기여 내역</a> <small>(저장소 18개, PR 70건, 이슈 19건)</small></p>

<ul class="resume-list">
<li>
<div class="resume-row resume-row--compact">
<span class="resume-main"><strong><a href="https://github.com/search?q=repo%3Aapache%2Fmagpie+author%3AYangSiJun528&type=pullrequests" target="_blank" rel="noopener">Apache Magpie</a></strong></span>
<span class="resume-meta"><time datetime="2026-12">2026. 12.</time> - 현재</span>
</div>
<div class="resume-main">이슈 분류와 코드 리뷰를 돕는 AI 에이전트 스킬 모음</div>
</li>
<li>
<div class="resume-row resume-row--compact">
<span class="resume-main"><strong><a href="https://github.com/search?q=repo%3Aspring-io%2Finitializr+author%3AYangSiJun528&type=pullrequests" target="_blank" rel="noopener">Spring Initializr</a></strong> (팀 외 기여 1위)</span>
<span class="resume-meta"><time datetime="2024-09">2024. 09.</time> - 현재</span>
</div>
<div class="resume-main">Spring Boot 프로젝트를 만드는 도구</div>
<ul class="resume-detail-list">
<li>Kotlin JPA 엔티티를 위한 All-Open 설정 지원 (<a href="https://github.com/spring-io/initializr/pull/1576" target="_blank" rel="noopener">#1576</a>)</li>
<li>프로젝트 설정 파일의 YAML 형식 지원 (<a href="https://github.com/spring-io/initializr/pull/1682" target="_blank" rel="noopener">#1682</a>)</li>
</ul>
</li>
<li>
<div class="resume-row resume-row--compact">
<span class="resume-main"><strong><a href="https://github.com/search?q=repo%3ARustPython%2FRustPython+author%3AYangSiJun528+is%3Amerged&amp;type=pullrequests" target="_blank" rel="noopener">RustPython</a></strong> (OSSCA 26 멘티)</span>
<span class="resume-meta"><time datetime="2026-07">2026. 07.</time> - 현재</span>
</div>
<div class="resume-main"><a href="https://github.com/RustPython/RustPython/pull/8730">os.pread와 os.pwrite 구현</a> 등 PR 8건 병합</div>
</li>
</ul>

</div>
</div>
