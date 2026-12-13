"""사전 질문 답변 md를 이력서 뒤에 붙일 HTML 조각으로 바꾼다. 답변 파일 머리 주석에 적은 문법만 처리한다."""
import html, re, sys, pathlib

H3 = '<h3 style="margin: 1.2em 0 0.6em; font-size: 1.1rem;">'


def inline(s):
    s = html.escape(s, quote=False)
    s = re.sub(r"\[([^\]]+)\]\(([^)\s]+)\)", lambda m: f'<a href="{html.escape(m[2])}">{m[1]}</a>', s)
    return re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", s)


src = re.sub(r"<!--.*?-->", "", pathlib.Path(sys.argv[1]).read_text(), flags=re.S)
out = []
for block in re.split(r"\n\s*\n", src.strip()):
    lines = [l.rstrip() for l in block.splitlines() if l.strip()]
    if lines[0].startswith("### "):
        out.append(H3 + inline(lines[0][4:]) + "</h3>"); lines = lines[1:]
    elif lines[0].startswith("## "):
        out.append("<h2>" + inline(lines[0][3:]) + "</h2>"); lines = lines[1:]
    if not lines:
        continue
    if lines == ["---"]:
        out.append('<div style="break-before: page;"></div>')
        continue
    if all(re.fullmatch(r"!\[[^\]]*\]\([^)\s]+\)", l) for l in lines):
        imgs = "".join(
            f'<img src="{html.escape(m[2])}" alt="{html.escape(m[1])}" style="height: 34mm; width: auto; border: 1px solid #ddd; border-radius: 4px;">'
            for m in (re.fullmatch(r"!\[([^\]]*)\]\(([^)\s]+)\)", l) for l in lines))
        out.append(f'<p style="display: flex; gap: 4mm; margin: 0.4em 0 0.8em;">{imgs}</p>')
        continue
    if all(re.match(r"\d+\. ", l) for l in lines):
        items = [inline(re.sub(r"^\d+\. ", "", l)) for l in lines]
        out.append('<ol style="margin: 0.8em 0 0;">\n' + "\n".join("<li>" + i + "</li>" for i in items) + "\n</ol>")
        continue
    if all(l.startswith("- ") for l in lines):
        out.append("<ul>\n" + "\n".join(f"<li>{inline(l[2:])}</li>" for l in lines) + "\n</ul>")
        continue
    gap = "1.4em" if lines[0].startswith("**") else "0.8em"
    out.append(f'<p style="margin: {gap} 0 0;">' + "<br>\n".join(inline(l) for l in lines) + "</p>")

print('<section class="resume-appendix" style="break-before: page; word-break: keep-all;">\n\n' + "\n\n".join(out) + "\n\n</section>")
