#!/usr/bin/env python3
"""枠を送る前と後の数え。
前: python3 okutta.py mae 枠.md 言葉.txt     （同じ置き場の kurabe.md・tanomi.tsv も見る）
後: python3 okutta.py ato "2026-12-28 20:11"
枠.md は一行ごとに頭へ札を付ける： 言1=本人の言葉1番の頼み / 事=見た事実 / 無=やらない事 / 済=済みの条件 / 守=無いと壊れる物（「壊れる：訳」を書く）
言葉.txt は「1<TAB>時刻<TAB>本人の一言を丸ごと」。公開の置き場には置かない。
数が全部0の時だけ、押すのに要る指紋を出す。"""
import re, sys, os, json, hashlib, subprocess
JUN = re.compile(r'の後|後に|後で|の前|前に|先に|より先|優先|一番先|次に|その次|待ち時間|済んだら|終わったら|済ませ|てから|順[：:]|の順|今すぐ|急ぎ|割り込')
MOSI = re.compile(r'もし|場合|念のため|万一|万が一|備え|予備')
KURI = re.compile(r'[一-龥々ァ-ヶー]{2,}|[A-Za-z]{2,}')
def git(*a):
    r = subprocess.run(['git', *a], capture_output=True)
    if r.returncode: sys.exit('git が読めない：' + r.stderr.decode('utf-8', 'replace')[:200])
    return r.stdout.decode('utf-8')
def gyou(t): return {m[1]: [c.strip() for c in m[0].strip().strip('|').split('|')] for m in re.finditer(r'^\| *枠 (\d+) *\|.*$', t, re.M)}
def mae(waku, koto):
    d = os.path.dirname(os.path.abspath(waku)); out = {}
    def ng(k, s): out.setdefault(k, []).append(s)
    K = {}
    for l in open(koto, encoding='utf-8'):
        p = l.rstrip('\n').split('\t')
        if len(p) == 3 and p[2].strip(): K[p[0]] = p[2].strip()
    if not K: ng('言葉', '本人の言葉が一つも無い')
    juno = any(JUN.search(v) for v in K.values()); tsukai = {}; ji = 0
    for l in open(waku, encoding='utf-8').read().splitlines():
        if not l.strip() or l.startswith('#'):
            if JUN.search(l) and not juno: ng('順', l)
            continue
        m = re.match(r'[-・ ]*(言(\d+)|事|無|済|守)[：: ](.*)', l)
        if not m: ng('隠し（札の無い行）', l); continue
        tag, n, s = m[1], m[2], m[3]; ji += len(s)
        if n:
            if n not in K: ng('言葉', l); continue
            tsukai[n] = tsukai.get(n, 0) + 1
            for q in re.findall('「(.*?)」', s):
                if q != K[n]: ng('切り取り', q)
            for w in KURI.findall(re.sub('「.*?」', '', s)):
                if w not in K[n]: ng('余り', f'{w} ← {l}')
        if tag == '守' and '壊れる：' not in s: ng('言葉', '守の訳が無い ' + l)
        if tag != '守' and JUN.search(s) and not (n and JUN.search(K[n])): ng('順', l)
        if MOSI.search(s) and not (n and MOSI.search(K[n])): ng('もし', l)
        if tag == '守': print('見る（守）：', s)
    for n, c in tsukai.items():
        if c > 1: ng('使い回し', f'言{n} を {c} 回')
    if not tsukai: ng('言葉', '本人の頼みの行が無い')
    if ji > 10 * max(1, sum(len(K[n]) for n in tsukai)): ng('量', f'{ji}字')
    kb = open(d + '/kurabe.md', encoding='utf-8').read(); kf = git('show', 'origin/senko:senko/kurabe.md')
    tn = open(d + '/tanomi.tsv', encoding='utf-8').read(); tf = git('show', 'origin/senko:senko/tanomi.tsv')
    if not (re.search(r'^送る枠: \d+$', kb, re.M) and re.search(r'^鈴の刻: \d{4}-\d\d-\d\d \d\d:\d\d$', kb, re.M)): ng('表の頭', '送る枠・鈴の刻')
    a, b = gyou(kb), gyou(kf)
    for n in b:
        if n not in a: ng('表の行抜け', '枠 ' + n)
    for n, c in a.items():
        if len(c) != 4 or c[2] not in ('先', '後'): ng('表の書き方', '枠 ' + n)
        elif c != b.get(n) and JUN.search(c[3]) and not juno: ng('順', f'比べ表 枠{n} {c[3]}')
    ta = [l for l in tn.splitlines() if l not in set(tf.splitlines())]
    if not ta: ng('控え', '頼みの行が足されていない')
    for l in ta:
        p = l.split('\t')
        if len(p) != 5: ng('控え', l); continue
        if JUN.search(p[3] + p[4]) and not juno: ng('順', '控え ' + l)
        kai = sum(1 for x in tn.splitlines() if x[:10] == l[:10] and x.split('\t')[1:2] == [p[1]] and x.split('\t')[2] != '0')
        if kai > 3: ng('重ね', f'枠{p[1]} の足しが今日 {kai} 回')
    tot = sum(map(len, out.values()))
    for k, v in out.items():
        print(f'{k} {len(v)}')
        for s in v[:20]: print('   ', s[:110])
    print('合わせて', tot)
    if tot: print('送らない'); return 1
    for f in ('tanomi.tsv', 'kurabe.md'):
        print(f'sha256:{hashlib.sha256(open(d + "/" + f, "rb").read()).hexdigest()}:{d}/{f}')
    return 0
def ato(t):
    git('fetch', '-q', 'origin'); j = json.loads(git('show', 'origin/main:state.json'))
    at = j.get('orderAt', ''); print('受け取り', at, j.get('order', ''))
    ok = at[:16] >= t[:16]
    kae = [w for w in (str(j.get('order', '')), str(j.get('warn', ''))) if '返' in w or '不備' in w]
    print('返された' if kae else '受け取られた' if ok else 'state にはまだ出ていない。橋の「受領」を見て決める'); return 0 if ok and not kae else 1
if __name__ == '__main__':
    if len(sys.argv) == 4 and sys.argv[1] == 'mae': sys.exit(mae(*sys.argv[2:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'ato': sys.exit(ato(sys.argv[2]))
    sys.exit(__doc__)
