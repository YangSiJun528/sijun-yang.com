# [sijun-yang.com](https://sijun-yang.com/)
My personal webpage.

## 소개, 이력서, 포트폴리오

일반 문서는 마크다운 상단에 `template = "document.html"`을 지정하고 `##`와 `###`으로 제목을 나눈다.
소개 페이지처럼 기본 양식을 쓰면 별도 설정이 필요 없다.

- `[extra]`의 `layout`은 이력서의 2단 배치(`resume`)나 포트폴리오의 프로젝트 구성(`portfolio`)이 필요할 때만 지정한다.
- `[extra]`의 `pdf`에 공개용 PDF 경로를 지정하면 다운로드 링크가 표시된다. PDF 파일은 사이트 빌드와 별도로 갱신한다.

공통 서식은 [style.css](static/style.css)의 `.document`에서 관리한다. 인쇄용 크기와 쪽 나눔은 같은 파일의 `A4 print`에 모아 두었다.
