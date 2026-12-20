#!/bin/bash
# 사이트를 빌드해 제출용 이력서와 포트폴리오 PDF를 저장소 루트에 만든다.
# --resume-only: 사전 질문 답변 없이 공통 이력서(sijun-yang-resume.pdf)만 출력한다.
# 옵션 없이 실행하면 기존 오픈갤러리 제출본을 만든다.
#   resume-opengallery.pdf: 이력서 + 사전 질문 답변(tools/pdf/opengallery-answers.md)
#   portfolio-opengallery.pdf: 포트폴리오
# 사이트 원본에는 전화번호가 010-XXXX-XXXX로만 있다. 실제 번호는 git에 올리지 않는
# 저장소 루트의 .resume-phone 파일(예: 010-1234-5678 한 줄)이나 RESUME_PHONE 환경 변수에서 읽어
# PDF를 만들 때의 임시 빌드에만 넣는다.
# 필요한 것: zola, python3, Google Chrome (다른 위치면 CHROME 환경 변수로 지정)
set -euo pipefail

case "$*" in
  --resume-only) RESUME_ONLY=1 ;;
  "") RESUME_ONLY=0 ;;
  *) echo "사용법: $0 [--resume-only]" >&2; exit 1 ;;
esac

REPO="$(cd "$(dirname "$0")/../.." && pwd)"
HERE="$REPO/tools/pdf"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
PORT="${PORT:-8774}"
WORK="$(mktemp -d)"
SRV=""
cleanup() {
  if [ -n "$SRV" ]; then kill "$SRV" 2>/dev/null || true; wait "$SRV" 2>/dev/null || true; fi
  rm -rf "$WORK"
}
trap cleanup EXIT

PHONE="${RESUME_PHONE:-}"
if [ -z "$PHONE" ] && [ -f "$REPO/.resume-phone" ]; then
  PHONE="$(tr -d '[:space:]' < "$REPO/.resume-phone")"
fi
if ! [[ "$PHONE" =~ ^01[0-9]-[0-9]{3,4}-[0-9]{4}$ ]]; then
  echo "전화번호가 없거나 형식(010-0000-0000)이 맞지 않습니다. 저장소 루트에 .resume-phone 파일을 만들거나 RESUME_PHONE을 지정하세요." >&2
  exit 1
fi

cd "$REPO"
zola build -o "$WORK/public" --force >/dev/null
if [ "$RESUME_ONLY" = 0 ]; then
  python3 -I "$HERE/answers-md2html.py" "$HERE/opengallery-answers.md" > "$WORK/answers.html"
  if [ -d "$HERE/assets" ]; then cp -R "$HERE/assets" "$WORK/public/resume/answers-assets"; fi
fi

PHONE="$PHONE" python3 -I - "$WORK/public/resume/index.html" "$WORK/answers.html" <<'EOF'
import os, pathlib, sys
page, answers = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
phone = os.environ["PHONE"]
html = page.read_text()
placeholder = "010-XXXX-XXXX"
assert html.count(placeholder) == 1, "이력서에서 전화번호 자리를 찾지 못했습니다."
html = html.replace(placeholder, f'<a href="tel:+82{phone.replace("-", "")[1:]}">{phone}</a>')
if answers.exists():
    assert html.count("</article>") == 1, "이력서 본문 끝을 찾지 못했습니다."
    html = html.replace("</article>", answers.read_text() + "\n</article>")
page.write_text(html)
EOF

(cd "$WORK/public" && exec python3 -I -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1) &
SRV=$!
sleep 1
print_pdf() {
  "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
    --user-data-dir="$WORK/chrome" \
    --print-to-pdf="$REPO/$2" \
    "http://127.0.0.1:$PORT/$1/" >/dev/null 2>&1
}
if [ "$RESUME_ONLY" = 1 ]; then
  print_pdf resume sijun-yang-resume.pdf
  echo "만들었습니다: $REPO/sijun-yang-resume.pdf"
else
  print_pdf resume resume-opengallery.pdf
  print_pdf portfolio portfolio-opengallery.pdf
  echo "만들었습니다: $REPO/resume-opengallery.pdf, $REPO/portfolio-opengallery.pdf"
fi
