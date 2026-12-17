#!/usr/bin/env python3
"""Builds the local web page from docs/source/*.md. Run: python3 build_docs.py
Output: index.html, glossary.html, traits/*.html, widgets/*.html, style.css, search.js
The pages use only relative links and no outside files, so they open straight from disk."""
import html, json, os, re

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "source")

# Navigation: (group, [(page, title)]). Page paths are relative to source/ without extension.
NAV = [
    (None, [("index", "Introduction")]),
    ("Alliances and victory", [
        ("traits/diplomacy", "Diplomacy"),
        ("traits/diplomacy-victory-conditions", "DiplomacyVictoryConditions"),
        ("traits/alliance-bot-module", "AllianceBotModule")]),
    ("Look and feel", [
        ("traits/relationship-selection-decorations", "RelationshipSelectionDecorations"),
        ("widgets/diplomacy-logic", "DiplomacyLogic"),
        ("widgets/production-tabs-blink-logic", "ProductionTabsBlinkLogic")]),
    ("Reference", [("glossary", "Glossary")]),
]
PAGES = [p for _, items in NAV for p, _ in items]


def slug(text):
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def inline(text):
    codes = []

    def stash(m):
        codes.append("<code>%s</code>" % html.escape(m.group(1)))
        return "\x00%d\x00" % (len(codes) - 1)

    t = re.sub(r"`([^`]+)`", stash, text)
    t = html.escape(t, quote=False)
    t = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", t)
    t = re.sub(r"\*([^*]+)\*", r"<em>\1</em>", t)
    t = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", lambda m: '<a href="%s">%s</a>' % (re.sub(r"\.md(#|$)", r".html\1", m.group(2)), m.group(1)), t)
    return re.sub(r"\x00(\d+)\x00", lambda m: codes[int(m.group(1))], t)


def render(md):
    lines = md.split("\n")
    out, toc, i = [], [], 0
    title = ""
    while i < len(lines):
        ln = lines[i]
        if not ln.strip():
            i += 1
            continue
        m = re.match(r"^(#{1,3}) (.*)$", ln)
        if m:
            level, text = len(m.group(1)), m.group(2)
            if level == 1:
                title = text
            if level == 2:
                toc.append((text, slug(text)))
            out.append('<h%d id="%s">%s<a class="anchor" href="#%s">&para;</a></h%d>' % (level, slug(text), inline(text), slug(text), level))
            i += 1
        elif ln.startswith("```"):
            i += 1
            code = []
            while i < len(lines) and not lines[i].startswith("```"):
                code.append(lines[i])
                i += 1
            i += 1
            out.append("<pre><code>%s</code></pre>" % html.escape("\n".join(code).expandtabs(2)))
        elif ln.startswith("|"):
            rows = []
            while i < len(lines) and lines[i].startswith("|"):
                rows.append([c.strip() for c in lines[i].strip().strip("|").split("|")])
                i += 1
            head, body = rows[0], rows[2:]
            t = "<table><thead><tr>%s</tr></thead><tbody>" % "".join("<th>%s</th>" % inline(c) for c in head)
            for r in body:
                t += "<tr>%s</tr>" % "".join("<td>%s</td>" % inline(c) for c in r)
            out.append(t + "</tbody></table>")
        elif ln.startswith(">"):
            block = []
            while i < len(lines) and lines[i].startswith(">"):
                block.append(lines[i][1:].strip())
                i += 1
            out.append('<div class="note">%s</div>' % "<br>".join(inline(b) for b in block))
        elif re.match(r"^\s*[*-] ", ln):
            out.append(list_html(lines, i))
            while i < len(lines) and (re.match(r"^\s*[*-] ", lines[i]) or (lines[i].startswith("  ") and lines[i].strip())):
                i += 1
        elif re.match(r"^\d+\. ", ln):
            items = []
            while i < len(lines) and re.match(r"^\d+\. ", lines[i]):
                items.append(re.sub(r"^\d+\. ", "", lines[i]))
                i += 1
            out.append("<ol>%s</ol>" % "".join("<li>%s</li>" % inline(t) for t in items))
        elif ln.startswith(": "):
            out.append('<div class="desc">%s</div>' % inline(ln[2:]))
            i += 1
        else:
            para = [ln]
            i += 1
            while i < len(lines) and lines[i].strip() and not re.match(r"^(#|```|\||>|\s*[*-] |\d+\. |: )", lines[i]):
                para.append(lines[i])
                i += 1
            text = " ".join(p.strip() for p in para)
            cls = ""
            if text.startswith("`["):
                cls = ' class="key"'
            elif text.startswith("*New in") or text.startswith("*Changed on"):
                cls = ' class="version"'
            out.append("<p%s>%s</p>" % (cls, inline(text)))
    return title, toc, "\n".join(out)


def list_html(lines, i):
    base = len(lines[i]) - len(lines[i].lstrip())
    html_out = "<ul>"
    while i < len(lines):
        ln = lines[i]
        if not ln.strip():
            break
        indent = len(ln) - len(ln.lstrip())
        if indent < base:
            break
        if indent > base:
            j = i
            while j < len(lines) and lines[j].strip() and len(lines[j]) - len(lines[j].lstrip()) > base:
                j += 1
            html_out = html_out[:-5] + list_html(lines[i:j], 0) + "</li>"
            i = j
            continue
        m = re.match(r"^\s*[*-] (.*)$", ln)
        if not m:
            break
        html_out += "<li>%s</li>" % inline(m.group(1))
        i += 1
    return html_out + "</ul>"


def page_html(page, title, toc, body, depth):
    root = "../" * depth
    nav = ""
    for group, items in NAV:
        if group:
            nav += "<h3>%s</h3>" % html.escape(group)
        nav += "<ul>"
        for p, t in items:
            cls = ' class="current"' if p == page else ""
            nav += '<li%s><a href="%s%s.html">%s</a></li>' % (cls, root, p, html.escape(t))
        nav += "</ul>"
    here = PAGES.index(page)
    prev_l = '<a href="%s%s.html">&laquo; %s</a>' % (root, PAGES[here - 1], titles[PAGES[here - 1]]) if here > 0 else ""
    next_l = '<a href="%s%s.html">%s &raquo;</a>' % (root, PAGES[here + 1], titles[PAGES[here + 1]]) if here < len(PAGES) - 1 else ""
    on_page = ""
    if toc:
        on_page = "<h3>On this page</h3><ul>%s</ul>" % "".join('<li><a href="#%s">%s</a></li>' % (s, inline(t)) for t, s in toc)
    return """<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>%(title)s - Apolyton Documentation</title>
<link rel="stylesheet" href="%(root)sstyle.css"></head>
<body><div class="side"><div class="logo"><a href="%(root)sindex.html">Apolyton<br><span>Documentation</span></a></div>
<div class="search"><input id="q" type="search" placeholder="Quick search" autocomplete="off"><ul id="results"></ul></div>
<nav>%(nav)s</nav>%(on_page)s</div>
<main><div class="pager">%(prev)s <span></span> %(next)s</div>%(body)s<div class="pager bottom">%(prev)s <span></span> %(next)s</div></main>
<script>var ROOT="%(root)s";</script><script src="%(root)ssearch.js"></script><script src="%(root)ssearch-ui.js"></script></body></html>
""" % dict(title=html.escape(title), root=root, nav=nav, on_page=on_page, body=body, prev=prev_l, next=next_l)


CSS = """
*{box-sizing:border-box}body{margin:0;font:15px/1.55 Georgia,'Times New Roman',serif;color:#222;background:#fff}
.side{position:fixed;top:0;left:0;bottom:0;width:270px;overflow:auto;background:#1f2a1f;color:#cfe6cf;padding:16px}
.side a{color:#9fe09f;text-decoration:none}.side a:hover{text-decoration:underline}
.side .logo a{font:bold 22px Georgia,serif;color:#e6ffe6}.side .logo span{font-size:13px;font-weight:normal;color:#9fb99f}
.side h3{margin:16px 0 4px;font:bold 12px Arial,sans-serif;text-transform:uppercase;letter-spacing:.06em;color:#7fa07f}
.side ul{list-style:none;margin:0;padding:0}.side li{padding:2px 0 2px 8px;font:14px Arial,sans-serif}
.side li.current{border-left:3px solid #5fd35f;padding-left:5px;background:#2a3a2a}
.search{margin:14px 0 4px}.search input{width:100%;padding:6px;border:1px solid #4a604a;background:#142014;color:#e6ffe6}
#results li{padding:4px 0}#results small{display:block;color:#8fa88f}
main{margin-left:270px;max-width:900px;padding:24px 40px 60px}
h1{font-size:30px;border-bottom:2px solid #5a8a5a;padding-bottom:6px;margin-top:8px}h2{font-size:22px;margin-top:32px;border-bottom:1px solid #ccd;padding-bottom:3px}h3{font-size:17px}
.anchor{visibility:hidden;margin-left:6px;color:#8a8;text-decoration:none}h1:hover .anchor,h2:hover .anchor,h3:hover .anchor{visibility:visible}
code{font:13px Consolas,Menlo,monospace;background:#eef3ee;padding:1px 4px;border-radius:3px}
pre{background:#f3f6f3;border:1px solid #cfdacf;padding:10px 12px;overflow:auto}pre code{background:none;padding:0;white-space:pre}
p.key{margin:22px 0 2px;padding:6px 8px;background:#edf4ed;border-left:4px solid #5a8a5a}p.key code{background:none;font-size:14px;font-weight:bold}
.desc{margin:0 0 8px 20px}p.version{color:#667;font-style:italic;font-size:13px}
table{border-collapse:collapse;margin:12px 0}th,td{border:1px solid #bcc8bc;padding:5px 10px;text-align:left;vertical-align:top}th{background:#e3ede3}
.note{margin:14px 0;padding:8px 12px;background:#fff7dc;border-left:4px solid #d8b400}
.pager{display:flex;justify-content:space-between;font:13px Arial,sans-serif}.pager.bottom{margin-top:40px;border-top:1px solid #ccc;padding-top:8px}
a{color:#1a6b1a}@media(max-width:800px){.side{position:static;width:auto}main{margin-left:0;padding:16px}}
"""

SEARCH_UI = """(function(){var q=document.getElementById('q'),r=document.getElementById('results');
q.addEventListener('input',function(){var w=q.value.toLowerCase().split(/\\s+/).filter(Boolean);r.innerHTML='';if(!w.length)return;
SEARCH_INDEX.filter(function(p){return w.every(function(x){return p.x.indexOf(x)>=0||p.t.toLowerCase().indexOf(x)>=0});}).slice(0,12).forEach(function(p){
var i=p.x.indexOf(w[0]),s=i>=0?p.x.substr(Math.max(0,i-30),80):'';var li=document.createElement('li');
var a=document.createElement('a');a.href=ROOT+p.u;a.textContent=p.t;li.appendChild(a);var sm=document.createElement('small');sm.textContent=s;li.appendChild(sm);r.appendChild(li);});});})();"""

titles = {p: t for _, items in NAV for p, t in items}
index = []
for page in PAGES:
    with open(os.path.join(SRC, page + ".md"), encoding="utf-8") as f:
        md = f.read()
    title, toc, body = render(md)
    depth = page.count("/")
    target = os.path.join(HERE, page + ".html")
    os.makedirs(os.path.dirname(target), exist_ok=True)
    with open(target, "w", encoding="utf-8", newline="\n") as f:
        f.write(page_html(page, title, toc, body, depth))
    plain = re.sub(r"<[^>]+>", " ", body)
    index.append({"t": title, "u": page + ".html", "x": html.unescape(re.sub(r"\s+", " ", plain)).lower()})

for name, content in (("style.css", CSS), ("search-ui.js", SEARCH_UI),
                      ("search.js", "var SEARCH_INDEX=" + json.dumps(index) + ";")):
    with open(os.path.join(HERE, name), "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
print("built", len(PAGES), "pages")
