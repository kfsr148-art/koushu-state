#!/usr/bin/env python3
# 言葉の直しの表を作る。使い方：python3 naoshi.py <koushu-handan の置き場> <koushu-state の置き場> [出す先の dir]
# 元の字は下の COMMIT の main から番号を振り直し、二代目の kekka/（1300〜1410＝拾い・1500〜1599＝見極め）と合わせる。先に koushu-state で git fetch origin nidaime:refs/remotes/origin/nidaime をしておく。
# 出す物：naoshi.tsv（番号・部品・行・判定・元の字・直した字）と naoshi-kata.md（まとめて直す型）と naoshi-hazushi.tsv（外した物と訳）
import re, ast, sys, subprocess, os
KH, KS = sys.argv[1], sys.argv[2]
OUT = sys.argv[3] if len(sys.argv) > 3 else '.'
COMMIT = '1d359591c92d8fcaa2d813f6e478b057928084f5'
def sh(d, *a): return subprocess.run(['git', '-C', d, *a], capture_output=True).stdout.decode('utf-8')
PARTS = [('70-tone-judge-facts', 'H'), ('40-advice-text', 'J'), ('90-misdiag-ledger-settings', 'S')]
BAD = re.compile(r'本体|パネル|枝|プッシュ|コミット|安定版|\bgit\b|push|commit|branch|merge|stable|ref=|heads/|koushu', re.I)

def strings(t):
    out = []; i = 0; n = len(t); line = 1
    while i < n:
        c = t[i]
        if t.startswith('//', i) and (i == 0 or t[i-1] in ' \t\n;{}(),'):
            j = t.find('\n', i); i = n if j < 0 else j; continue
        if t.startswith('/*', i):
            j = t.find('*/', i); j = n if j < 0 else j + 2; line += t.count('\n', i, j); i = j; continue
        if c in '\'"`':
            j = i + 1
            while j < n and t[j] != c:
                if t[j] == '\\': j += 1
                elif t[j] == '\n' and c != '`': break
                j += 1
            s = t[i+1:j]
            if len(s) < 4000 and re.search('[ぁ-ん]', s): out.append((line, s))
            line += t.count('\n', i, j); i = j + 1; continue
        if c == '\n': line += 1
        i += 1
    return out

IDX = {}
for f, p in PARTS:
    seen = set(); k = 0
    for ln, s in strings(sh(KH, 'show', f'{COMMIT}:parts/koushu-handan/{f}.js.part')):
        if s in seen or len(re.findall('[ぁ-んァ-ヶ一-龥]', s)) < 9: continue
        seen.add(s)
        if BAD.search(s.replace('枝豆', 'えだまめ')): continue
        k += 1; IDX[f'{p}{k}'] = (f, ln, s)

def kekka(pat):
    for f in sh(KS, 'ls-tree', '--name-only', 'origin/nidaime', 'kekka/').split():
        if re.search(pat, f): yield f, sh(KS, 'show', 'origin/nidaime:' + f).split('済み', 1)[-1]

R, G, N = {}, [], {}
for f, t in kekka(r'/1[34]\d\d-kotoba'):
    for l in t.split('\n'):
        m = re.match(r'[\s\-*|]*((?:[HJS]\d+[\s・、,〜]*)+)\s*[｜|]\s*([アイウエオ][・、アイウエオ]*)\s*[｜|](.*)', l)
        if not m: continue
        ids = re.findall(r'[HJS]\d+', m[1]); p = [x.strip() for x in re.split('[｜|]', m[3])]
        if len(ids) > 1: G.append((f, ids, m[2], p)); continue
        if len(p) >= 2: R[ids[0]] = p[1]
for f, t in kekka(r'/15\d\d-mikiwame'):
    for l in t.split('\n'):
        m = re.match(r'[\s\-*|]*([HJS]\d+)\s*[｜|]\s*(採る|戻す|替える)\s*[｜|](.*)', l)
        if m:
            p = [x.strip() for x in re.split('[｜|]', m[3])]
            N[m[1]] = (m[2], p[0], p[1] if len(p) > 1 else '')
hole = lambda s: sorted(re.findall(r'\{[^}]*\}', s))
rows, drop = [], []
key = lambda k: (k[0], int(k[1:]))
for i in sorted(R, key=key):
    if i not in IDX: drop.append((i, '元の字が見つからない', '')); continue
    f, ln, src = IDX[i]; j = N.get(i)
    if not j: drop.append((i, 'まだ見極めていない', src)); continue
    if j[0] == '戻す': drop.append((i, '戻す：' + j[1], src)); continue
    new = (j[2] if j[0] == '替える' else R[i]).strip().strip('「」') if (j[2] if j[0] == '替える' else R[i]).strip().startswith('「') and not src.startswith('「') else (j[2] if j[0] == '替える' else R[i]).strip()
    if '枝豆' in src: new = new.replace('えだまめ', '枝豆')
    why = ''
    if not new: why = '直した字が空'
    elif new == src: why = '元と同じ'
    elif hole(new) != hole(src): why = '穴の数か名が違う'
    elif '<' in src: why = '画面の飾りの字が入っているので手で直す'
    elif '…「' in new or '同上' in new or '他は' in new or 'ほかは' in new or '（例' in new: why = '全部が書かれていない'
    elif not (0.45 < len(new) / len(src) < 1.8): why = '長さが大きく変わる'
    if why: drop.append((i, why, src + ' → ' + new)); continue
    rows.append((i, f, str(ln), j[0], src, new))
os.makedirs(OUT, exist_ok=True)
w = lambda n, L: open(os.path.join(OUT, n), 'w', encoding='utf-8', newline='\n').write(L)
w('naoshi.tsv', '番号\t部品\t行\t判定\t元の字\t直した字\n' + ''.join('\t'.join(r) + '\n' for r in rows))
w('naoshi-hazushi.tsv', '番号\t訳\t字\n' + ''.join('\t'.join(x.replace('\t', ' ') for x in r) + '\n' for r in drop))
w('naoshi-kata.md', '# まとめて直す型\n\n' + ''.join(f'- {g[0][7:11]}・{g[2]}・{" ".join(g[1])}\n  - ' + '｜'.join(g[3]) + '\n' for g in G))
import collections
print('番号', len(IDX), '拾い', len(R), '見極め', len(N), '入れてよい直し', len(rows), '外した', len(drop), '型', len(G))
print(collections.Counter(d[1].split('：')[0] for d in drop))
