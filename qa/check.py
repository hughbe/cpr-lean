"""Check qa/entries.json and its links to the Lean model.

    python3 qa/check.py

Checks the fields of every entry, the [-…-] and {+…+} markup, the links
within the page, that each Lean file named in a "model" field exists and
contains the names cited from it, and that the prose of the entries and of
qa/text does not describe the note's own making.
Standard library only.
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
E = json.loads((ROOT / 'qa' / 'entries.json').read_text(encoding='utf-8'))

AUD_GROUPS = {'committee': {'anomalies', 'rules', 'contents'}, 'tna': {'sca1981', 'editorial'}, 'moj': {'justice'}}
AUD_CATS = {'committee': {'A1', 'A2', 'A3'}, 'tna': {'A4'}, 'moj': {'B1', 'B2'}}
REQ = ['id', 'aud', 'group', 'part', 'ref', 'cat', 'conf', 'title', 'why']
SRCS = {'leg', 'justice', 'pd', 'si', 'statute'}
SELF = re.compile(r'\b((?<!enforcement )agents?|workers?|subagents?|this pass|QA pass|re-?checked|verified by|we checked|I checked|'
                  r'earlier (version|draft)|previous (version|draft)|was corrected|has been corrected|'
                  r'this note (was|has been) (revised|updated|corrected)|prototype|coordinator)\b', re.I)
CODE = re.compile(r'`([^`]+)`')
SECTION_IDS = {'committee', 'tna', 'moj', 'anomalies', 'rules', 'contents', 'sca1981', 'editorial', 'justice', 'b3',
               'annexes', 'annex-a', 'annex-b', 'annex-c', 'about'}
LINK = re.compile(r'\]\(#([\w-]+)\)')

errors = []
def err(e, msg):
    errors.append(f"{e.get('id', '?')}: {msg}")

ids = set()
for e in E:
    for k in REQ:
        if not e.get(k):
            err(e, f'missing {k}')
    if e.get('id') in ids:
        err(e, 'duplicate id')
    ids.add(e.get('id'))
    if not re.fullmatch(r'[a-z0-9]+(-[a-z0-9]+)*', e.get('id', '')):
        err(e, 'id must be lower-case letters, digits and hyphens')
    aud = e.get('aud')
    if aud not in AUD_GROUPS:
        err(e, f'bad aud {aud!r}'); continue
    if e.get('group') not in AUD_GROUPS[aud]:
        err(e, f'group {e.get("group")!r} not allowed for {aud}')
    if e.get('cat') not in AUD_CATS[aud]:
        err(e, f'category {e.get("cat")!r} not allowed for {aud}')
    if 'cat2' in e and (e['cat2'] not in AUD_CATS[aud] or e['cat2'] == e.get('cat')):
        err(e, f'bad cat2 {e["cat2"]!r}')
    if not re.match(r'(high|medium-high|medium|low)\b', e.get('conf', '')):
        err(e, 'conf must begin with high, medium-high, medium or low')
    for k in ('two', 'extra'):
        if any(not (isinstance(x, list) and len(x) == 2 and all(isinstance(y, str) for y in x)) for x in e.get(k, [])):
            err(e, f'{k} must be a list of pairs of strings')
    if e.get('id') in SECTION_IDS:
        err(e, 'id is a section id')
    if len(e.get('title', '')) > 130:
        err(e, 'title over 130 characters')
    if not e.get('texts') and not e.get('fix'):
        err(e, 'no quoted text and no fix')
    for t in e.get('texts', []):
        if t.get('src') not in SRCS:
            err(e, f'bad text src {t.get("src")!r}')
        if t.get('src') in ('pd', 'si', 'statute') and not t.get('cap'):
            err(e, f'{t["src"]} text has no caption')
        m = SELF.search(t.get('cap') or '')
        if m:
            err(e, f'caption describes the note itself: {m.group(0)!r}')
        for line in t.get('lines', []):
            if line.count('[-') != line.count('-]') or line.count('{+') != line.count('+}'):
                err(e, f'unbalanced markup: {line[:70]}')
            if re.search(r'\[-[^\]]*\{\+|\{\+[^}]*\[-', line):
                err(e, f'nested markup: {line[:70]}')
    prose = [e.get('title', ''), *e.get('why', []), *e.get('after', []), *e.get('steps', []), e.get('fix', ''),
             e.get('history', ''), e.get('justice', ''), e.get('model', ''),
             *[a + ' ' + b for a, b in e.get('two', [])], *[a + ' ' + b for a, b in e.get('extra', [])]]
    for p in prose:
        m = SELF.search(p)
        if m:
            err(e, f'describes the note itself: {m.group(0)!r}')
    # Lean pointers: every `CPR/....lean` must exist; every other `name` after it must occur in that file
    model = e.get('model', '')
    current = None
    for tok in CODE.findall(model):
        if tok.endswith('.lean'):
            current = ROOT / tok
            if not current.exists():
                err(e, f'no such file {tok}'); current = None
        elif current is not None:
            name = tok.split()[0].split('.')[-1]
            if re.fullmatch(r"[A-Za-z_][\w'!?]*", name) and name not in current.read_text(encoding='utf-8'):
                err(e, f'{name} not found in {current.relative_to(ROOT)}')

# Links within the page, and the prose rule for the note's own text.
ANCHORS = ids | SECTION_IDS
for e in E:
    for s in [e.get('title', ''), *e.get('why', []), *e.get('after', []), *e.get('steps', []), e.get('fix', ''),
              e.get('history', ''), e.get('justice', ''), e.get('model', '')]:
        for a in LINK.findall(s):
            if a not in ANCHORS:
                err(e, f'link to #{a}, which is not on the page')
for f in sorted((ROOT / 'qa' / 'text').glob('*.md')):
    text = f.read_text(encoding='utf-8')
    for a in LINK.findall(text):
        if a not in ANCHORS:
            errors.append(f'qa/text/{f.name}: link to #{a}, which is not on the page')
    m = SELF.search(text)
    if m:
        errors.append(f'qa/text/{f.name}: describes the note itself: {m.group(0)!r}')

# Two-way link with the Lean model. Every entry is tagged "[QA <id>]" in a
# Lean docstring; every tag names an entry, or a B3 line as "[QA b3-partNN]".
TAG = re.compile(r'\[QA ([a-z0-9]+(?:-[a-z0-9]+)*)\]')
tags = {}
for f in sorted((ROOT / 'CPR').rglob('*.lean')):
    text = f.read_text(encoding='utf-8')
    rel = str(f.relative_to(ROOT))
    for t in TAG.findall(text):
        tags.setdefault(t, set()).add(rel)
    if re.search(r'QA notes?\b', text):
        errors.append(f'{rel}: says "QA note" instead of naming an entry with [QA id]')
b3 = (ROOT / 'qa' / 'text' / 'b3.md').read_text(encoding='utf-8')
b3parts = {m.lower() for m in re.findall(r'\*\*Part (\d+[A-Z]?):\*\*', b3)}
for t, files in sorted(tags.items()):
    m = re.fullmatch(r'b3-part(\d+[a-z]?)', t)
    if m:
        if m.group(1).lstrip('0') not in b3parts:
            errors.append(f'{", ".join(sorted(files))}: [QA {t}] but the B3 list has no line for Part {m.group(1)}')
    elif t not in ids:
        errors.append(f'{", ".join(sorted(files))}: [QA {t}] names no entry')
for e in E:
    files = tags.get(e.get('id'), set())
    if not files:
        err(e, 'not tagged in any Lean file')
    for f in re.findall(r'`(CPR/[^`]+\.lean)`', e.get('model', '')):
        if files and f not in files:
            err(e, f'model names {f}, which has no [QA {e["id"]}] tag')

for x in errors:
    print(x)
print(f'{len(E)} entries, {len(errors)} problems')
sys.exit(1 if errors else 0)
