"""Build site/index.html from qa/entries.json and qa/text/*.md.

    python3 qa/build.py          write site/index.html
    python3 qa/build.py --check  exit 1 if site/index.html is out of date

Standard library only.
"""
import html, json, re, sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
QA = ROOT / 'qa'
OUT = ROOT / 'site' / 'index.html'

E = json.loads((QA / 'entries.json').read_text(encoding='utf-8'))
PARTS = json.loads((QA / 'parts.json').read_text(encoding='utf-8'))
TEXT = {p.stem: p.read_text(encoding='utf-8') for p in (QA / 'text').glob('*.md')}

esc = lambda s: html.escape(s, quote=True)

# ---------------------------------------------------------------- inline text
def inline(s):
    """Escape, then apply `code`, **bold**, *italic* and [text](href)."""
    out, pos = [], 0
    for m in re.finditer(r'`([^`]+)`', s):
        out.append(_inline(s[pos:m.start()]))
        out.append('<code>' + esc(m.group(1)) + '</code>')
        pos = m.end()
    out.append(_inline(s[pos:]))
    return ''.join(out)

def _inline(s):
    s = esc(s)
    s = re.sub(r'\[([^\]]+)\]\((#[\w-]+|https?://[^)\s]+)\)', r'<a href="\2">\1</a>', s)
    s = re.sub(r'\*\*(.+?)\*\*', r'<strong>\1</strong>', s)
    s = re.sub(r'(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])', r'<em>\1</em>', s)
    return s

# ------------------------------------------------------------- source links
REPO = 'https://github.com/hughbe/cpr-lean/blob/main/'
LEG = 'https://www.legislation.gov.uk/uksi/1998/3132/'
_LEAN = {}

def lean_lines(path):
    if path not in _LEAN:
        f = ROOT / path
        _LEAN[path] = f.read_text(encoding='utf-8').split('\n') if f.is_file() else None
    return _LEAN[path]

DECL = r'^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial)\s+)*(?:theorem|lemma|def|abbrev|structure|inductive|class|instance)\s+'

def lean_line(path, name):
    """1-based line of `name` in the Lean file at `path`: a declaration, a
    structure field, a constructor or a `## ` heading. None if not found."""
    lines = lean_lines(path)
    if not lines or name.startswith('.') or not re.match(r"^(#+ .+|[A-Za-z_][\w'.]*)$", name):
        return None
    if name.startswith('#'):
        pats = [r'^\s*' + re.escape(name) + r'\s*$']
    else:
        last = name.split('.')[-1]
        pats = [DECL + re.escape(name) + r'(?![\w\'.])', DECL + r"(?:[\w']+\.)*" + re.escape(last) + r'(?![\w\'.])']
        if '.' not in name:
            pats += [r'^\s+' + re.escape(name) + r'\s*:(?!=)', r'^\s*\|\s*' + re.escape(name) + r'(?![\w\'.])']
    for pat in pats:
        for i, l in enumerate(lines):
            if re.match(pat, l):
                return i + 1
    if '.' in name and not name.startswith('#'):
        # `Type.field` or `Type.ctor`: the first field or constructor of that
        # name after the structure or inductive `Type`.
        *pre, last = name.split('.')
        head = DECL + r"(?:[\w']+\.)*" + re.escape(pre[-1]) + r'(?![\w\'.])'
        for i, l in enumerate(lines):
            if re.match(head, l) and re.search(r'\b(structure|inductive)\b', l):
                for j in range(i + 1, len(lines)):
                    if re.match(r'^\S', lines[j]) and not lines[j].startswith(('deriving', '--', '/-')):
                        break
                    if re.match(r'^\s+' + re.escape(last) + r'\s*:(?!=)', lines[j]) or re.match(r'^\s*\|\s*' + re.escape(last) + r'(?![\w\'.])', lines[j]):
                        return j + 1
    return None

def lean_find(cur, name):
    """(path, line) of `name`, looked up in `cur`, or for a name that starts
    with a Part namespace such as `Part26.`, in that Part's files."""
    if (n := lean_line(cur, name)):
        return cur, n
    if (m := re.match(r'^Part(\d+[A-Z]?)\.(.+)$', name)):
        for f in sorted((ROOT / 'CPR' / f'Part{m.group(1)}').glob('*.lean')):
            rel = f.relative_to(ROOT).as_posix()
            if (n := lean_line(rel, m.group(2))):
                return rel, n
    return None

def model_inline(s):
    """Like inline(), but a `CPR/....lean` code span links to the file on
    GitHub, and a later code span naming a declaration, field, constructor or
    heading in that file links to its line."""
    out, pos, cur = [], 0, None
    for m in re.finditer(r'`([^`]+)`', s):
        out.append(_inline(s[pos:m.start()]))
        code, href = m.group(1), None
        if re.match(r'^CPR(/[\w.-]+)*\.lean$', code) and lean_lines(code):
            cur, href = code, REPO + code
        elif cur and (hit := lean_find(cur, code)):
            href = f'{REPO}{hit[0]}#L{hit[1]}'
        c = '<code>' + esc(code) + '</code>'
        out.append(f'<a href="{href}">{c}</a>' if href else c)
        pos = m.end()
    out.append(_inline(s[pos:]))
    return ''.join(out)

def leg_url(e):
    """The entry's rule, or failing that its Part, on legislation.gov.uk.
    None for practice directions, which legislation.gov.uk does not publish."""
    r = e['ref']
    if r.startswith('PD '):
        return None
    if m := re.match(r'^rr? (\d+[A-Z]?\.[A-Z]?\d+[A-Z]?)', r):
        return LEG + 'rule/' + m.group(1)
    if r.startswith(('Sch 1', 'RSC')):
        return LEG + 'schedule/1'
    if r.startswith(('Sch 2', 'CCR')):
        return LEG + 'schedule/2'
    if m := re.match(r'^Parts? (\d+[A-Z]?)', e['part'] or ''):
        return LEG + 'part/' + m.group(1)
    return None

def marked(s):
    """Rule text: escape, then [-deleted-] and {+inserted+}."""
    s = esc(s)
    s = re.sub(r'\[-(.*?)-\]', r'<del>\1</del>', s)
    s = re.sub(r'\{\+(.*?)\+\}', r'<ins>\1</ins>', s)
    return s

# ------------------------------------------------------------- block markdown
def md(src):
    """Small Markdown subset: paragraphs, nested - and 1. lists, tables."""
    lines = src.rstrip('\n').split('\n')
    out, i = [], 0
    while i < len(lines):
        l = lines[i]
        if not l.strip():
            i += 1; continue
        if l.startswith('|'):
            rows = []
            while i < len(lines) and lines[i].startswith('|'):
                rows.append([c.strip() for c in lines[i].strip().strip('|').split('|')]); i += 1
            head, body = rows[0], [r for r in rows[1:] if not re.match(r'^:?-+:?$', r[0])]
            out.append('<div class="scroll"><table><thead><tr>' + ''.join(f'<th>{inline(c)}</th>' for c in head)
                       + '</tr></thead><tbody>' + ''.join('<tr>' + ''.join(f'<td>{inline(c)}</td>' for c in r) + '</tr>' for r in body)
                       + '</tbody></table></div>')
            continue
        if re.match(r'^\s*(- |\d+\. )', l):
            block = []
            while i < len(lines) and (re.match(r'^\s*(- |\d+\. )', lines[i]) or (lines[i].startswith('  ') and lines[i].strip())
                                      or (not lines[i].strip() and i + 1 < len(lines) and lines[i + 1].startswith('  ') and lines[i + 1].strip())):
                block.append(lines[i]); i += 1
            out.append(listhtml(block)); continue
        para = []
        while i < len(lines) and lines[i].strip() and not lines[i].startswith('|') and not re.match(r'^\s*(- |\d+\. )', lines[i]):
            para.append(lines[i].strip()); i += 1
        out.append('<p>' + inline(' '.join(para)) + '</p>')
    return '\n'.join(out)

def listhtml(block):
    base = len(block[0]) - len(block[0].lstrip())
    items = []
    for l in block:
        ind = len(l) - len(l.lstrip())
        m = re.match(r'^\s*(- |\d+\. )(.*)$', l)
        if m and ind == base:
            items.append([m.group(1).strip(), m.group(2), []])
        elif items:
            items[-1][2].append(l)
    tag = 'ol' if items[0][0][0].isdigit() else 'ul'
    res = []
    for _, text, sub in items:
        inner = ''
        if sub:
            cut = min(len(x) - len(x.lstrip()) for x in sub if x.strip())
            inner = md('\n'.join(x[cut:] for x in sub))
        res.append(f'<li>{inline(text)}{inner}</li>')
    start = items[0][0].rstrip('.')
    open_tag = f'<ol start="{start}">' if tag == 'ol' and start != '1' else f'<{tag}>'
    return open_tag + ''.join(res) + f'</{tag}>'

# --------------------------------------------------------------------- data
AUD = [
    ('committee', 'For the Civil Procedure Rule Committee', 'Civil Procedure Rule Committee',
     'Defects in the rules themselves. Where the slip is in the amending instrument as made, a correcting instrument is needed; where it is not, the publisher can correct it.'),
    ('tna', 'For The National Archives', 'The National Archives',
     'Editorial points on legislation.gov.uk: amendments in force but not applied, applied in the wrong place, or wrongly annotated.'),
    ('moj', 'For the Ministry of Justice', 'Ministry of Justice',
     'Places where the rules pages on justice.gov.uk differ from the law.'),
]
GROUPS = {
    'committee': [('anomalies', 'Anomalies in effect', 'The text, read as written, gives a result that may not be intended. Each entry gives a worked example.'),
                  ('rules', 'Drafting slips and stale references', 'Wrong cross-references, missing or surplus words, wrong lettering, and references to repealed or renamed Acts and bodies.'),
                  ('contents', 'Contents tables that no longer match the rules', None)],
    'tna': [('sca1981', 'References to the “Supreme Court Act 1981”', None),
            ('editorial', 'legislation.gov.uk editorial points', None)],
    'moj': [('justice', 'justice.gov.uk out of step with legislation.gov.uk', None)],
}
CATNAME = {'A1': 'Drafting slip', 'A2': 'Stale reference', 'A3': 'Anomaly in effect', 'A4': 'legislation.gov.uk editorial',
           'B1': 'justice.gov.uk out of date', 'B2': 'justice.gov.uk error'}
SUMCATS = {'committee': [('A1', 'drafting slips'), ('A2', 'stale references'), ('A3', 'anomalies in effect')],
           'tna': [('A4', 'legislation.gov.uk editorial')],
           'moj': [('B1', 'out of date'), ('B2', 'errors')]}
SRC_CAP = {'leg': None, 'justice': 'justice.gov.uk, marked to match legislation.gov.uk'}

def partkey(p):
    m = re.search(r'(\d+)([A-Z]?)', p or '')
    return (int(m.group(1)), m.group(2)) if m else (999, '')

def refkey(r):
    """Rules in number order; anything else (practice directions, contents
    entries) keeps the order of entries.json after the rules of its Part."""
    m = re.match(r'^rr? (\d+)[A-Z]?\.(\d+)([A-Z]*)', r)
    return (0, int(m.group(2)), m.group(3)) if m else (1, 0, '')

def partnum(p):
    m = re.search(r'(\d+[A-Z]?)', p or '')
    return m.group(1) if m else None

def partlist(p):
    """Every Part number in an entry's `part`, or the name of a practice
    direction that supplements no Part."""
    head = (p or '').split(':')[0]
    return re.findall(r'\d+[A-Z]?', head) or ([head] if head else [])

# ------------------------------------------------------------------ render
def entry(e):
    pn = partnum(e['part'])
    pl = '|'.join(partlist(e['part']))
    ptitle = PARTS.get(pn, '') if pn and e['part'].startswith('Part ') and ' and ' not in e['part'] else ''
    cat = CATNAME[e['cat']] + f" ({e['cat']}" + (f", {e['cat2']}" if e.get('cat2') else '') + ')'
    side = [f'<a class="ref" href="#{esc(e["id"])}">{esc(e["ref"])}</a>',
            f'<p>{esc(e["part"])}{": " + esc(ptitle) if ptitle else ""}</p>',
            f'<p>{esc(cat)}</p>', f'<p>Confidence: {inline(e["conf"])}</p>']
    if (u := leg_url(e)):
        side.append(f'<p><a class="leg" href="{u}">Text on legislation.gov.uk</a></p>')
    texts = []
    for t in e.get('texts', []):
        cap = t.get('cap') or SRC_CAP.get(t.get('src'))
        body = ''.join(f'<p class="i{(len(l) - len(l.lstrip(" "))) // 2}">{marked(l.strip())}</p>' for l in t['lines'])
        texts.append(f'<div class="text">{"<p class=cap>" + inline(cap) + "</p>" if cap else ""}{body}</div>')
    main = [f'<h3>{inline(e["title"])}</h3>', *texts, *[f'<p>{inline(p)}</p>' for p in e.get('why', [])]]
    if e.get('steps'):
        main.append('<ol class="steps">' + ''.join(f'<li>{inline(s)}</li>' for s in e['steps']) + '</ol>')
    if e.get('two'):
        main.append('<div class="two">' + ''.join(f'<div><b>{inline(a)}</b>{inline(b)}</div>' for a, b in e['two']) + '</div>')
    main += [f'<p>{inline(p)}</p>' for p in e.get('after', [])]
    if e.get('fix'):
        main.append(f'<p class="fix"><span>Suggested fix.</span> {inline(e["fix"])}</p>')
    det = [(k, e[f]) for k, f in (('History', 'history'), ('justice.gov.uk', 'justice'), ('Model', 'model')) if e.get(f)]
    det += [tuple(x) for x in e.get('extra', [])]
    if det:
        main.append('<details><summary>Details</summary><dl>' + ''.join(f'<dt>{inline(k)}</dt><dd>{model_inline(v) if k == "Model" else inline(v)}</dd>' for k, v in det) + '</dl></details>')
    words = ' '.join([e['id'], e['ref'], e['part'], ptitle, e['title'], e['cat'], e.get('cat2', ''), *e.get('why', []),
                      *[' '.join(t['lines']) for t in e.get('texts', [])], *e.get('steps', []), *e.get('after', []),
                      *[a + ' ' + b for a, b in e.get('two', [])], e.get('fix', ''), e.get('history', ''),
                      e.get('justice', ''), e.get('model', ''), *[a + ' ' + b for a, b in e.get('extra', [])]])
    words = re.sub(r'\[-|-\]|\{\+|\+\}|`|\*', '', words).lower()
    return (f'<article id="{esc(e["id"])}" data-p="{esc(pl)}" data-s="{esc(words)}">'
            f'<div class="side">{"".join(side)}</div><div class="main">{"".join(main)}</div></article>')

def build():
    counts = Counter(e['cat'] for e in E)
    total = len(E)
    by_aud = {a: sum(counts[c] for c, _ in SUMCATS[a]) for a, *_ in AUD}
    mx = max(by_aud.values())
    rows = []
    for a, _, short, _ in AUD:
        segs = ''.join(f'<span style="flex:{counts[c]}" title="{esc(n)}: {counts[c]}">{counts[c]}</span>' for c, n in SUMCATS[a] if counts[c])
        rows.append(f'<div class="row"><a href="#{a}">{esc(short)}</a><div class="bar" style="width:{by_aud[a] / mx * 100:.1f}%">{segs}</div>'
                    f'<small>{by_aud[a]} entries: {", ".join(f"{n} {counts[c]}" for c, n in SUMCATS[a])}</small></div>')
    used = {p for e in E for p in partlist(e['part'])}
    parts_used = sorted((p for p in used if p[0].isdigit()), key=partkey)
    named = sorted(p for p in used if not p[0].isdigit())
    opts = ''.join(f'<option value="{esc(p)}">Part {esc(p)}{": " + esc(PARTS[p]) if p in PARTS else ""}</option>' for p in parts_used)
    opts += ''.join(f'<option value="{esc(p)}">{esc(p)}</option>' for p in named)

    secs = []
    for a, name, _, blurb in AUD:
        sub = []
        for g, gname, gblurb in GROUPS[a]:
            es = sorted((e for e in E if e['aud'] == a and e['group'] == g), key=lambda e: (partkey(e['part']), e['part'] if partkey(e['part'])[0] == 999 else '', refkey(e['ref'])))
            if not es: continue
            intro = md(TEXT[f'{g}-intro']) if f'{g}-intro' in TEXT else (f'<p>{esc(gblurb)}</p>' if gblurb else '')
            sub.append(f'<section class="grp" id="{g}"><h3 class="gh">{esc(gname)}</h3><div class="intro">{intro}</div>{"".join(entry(e) for e in es)}</section>')
        if a == 'moj':
            sub.append(f'<section class="grp" id="b3"><h3 class="gh">Cosmetic differences (B3), one line per Part</h3><div class="prose">{md(TEXT["b3"])}</div></section>')
        secs.append(f'<section class="aud" id="{a}"><h2>{esc(name)}</h2><p class="blurb">{esc(blurb)}</p>{"".join(sub)}</section>')

    annex = (f'<section class="aud annex" id="annexes"><h2>Annexes</h2>'
             f'<section class="grp" id="annex-a"><h3 class="gh">A. Observations that are not findings</h3><div class="prose">'
             f'<h4>Part 26 and Practice Direction 51ZE</h4>{md(TEXT["annex-a-pd51ze"])}<h4>Part 35</h4>{md(TEXT["annex-a-part35"])}</div></section>'
             f'<section class="grp" id="annex-b"><h3 class="gh">B. Currency of sources</h3><div class="prose">{md(TEXT["annex-b"])}</div></section>'
             f'<section class="grp" id="annex-c"><h3 class="gh">C. Points considered and not raised</h3><div class="prose">{md(TEXT["annex-c"])}</div></section>'
             f'<section class="grp" id="about"><h3 class="gh">D. About this note</h3><div class="prose">'
             f'{md(TEXT["purpose"])}<h4>Categories</h4>{md(TEXT["categories"])}<h4>Method and limits</h4>{md(TEXT["method"])}'
             f'<h4>The two websites</h4>{md(TEXT["websites"])}</div></section></section>')

    tpl = (QA / 'template.html').read_text(encoding='utf-8')
    page = (tpl.replace('{{TOTAL}}', str(total))
               .replace('{{HEAD}}', md(TEXT['head']))
               .replace('{{ROWS}}', ''.join(rows))
               .replace('{{POINTS}}', md(TEXT['points']))
               .replace('{{PARTS}}', opts)
               .replace('{{SECTIONS}}', ''.join(secs) + annex))
    assert '{{' not in page
    return page

if __name__ == '__main__':
    page = build()
    if '--check' in sys.argv:
        if not OUT.exists() or OUT.read_text(encoding='utf-8') != page:
            print('site/index.html is out of date: run python3 qa/build.py'); sys.exit(1)
        print('site/index.html is up to date'); sys.exit(0)
    OUT.parent.mkdir(exist_ok=True)
    OUT.write_text(page, encoding='utf-8')
    print(f'wrote {OUT.relative_to(ROOT)}: {len(E)} entries, {len(page) // 1024} KiB')
