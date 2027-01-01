#!/usr/bin/env python3
"""様子の一枚（1-1 10:16 本人・優先）：字の返りを出すたびに作り直し、記憶の /areas/yousu-ima.md に丸ごと書く。声はこれを刻付きで読む。
使い方: python3 ichimai.py 返り.txt [見=枝:道 …]  … 返り.txt は今回の返りの要点。錠を通らなければ何も出さない"""
import json,subprocess,datetime as D,time,sys,os,re
K=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,K); os.chdir(K)
sys.argv,A=[sys.argv[0]],sys.argv[1:]
import okutta
def g(r,*a): return subprocess.run(['git','-C',r]+list(a),capture_output=True,text=True).stdout
S=os.path.join(K,'..'); H='/tmp/t3/Desktop/mahjong/koushu-handan'
for r in (S,H): g(r,'fetch','-q')
J=D.timezone(D.timedelta(hours=9)); f=lambda s:D.datetime.fromtimestamp(s,J).strftime('%H:%M'); now=time.time()
t=open(A[0],encoding='utf-8').read().strip()
ng=okutta.nashi(t,[a[2:] for a in A[1:] if a.startswith('見=')])+okutta.jikimari(t)
if ng: print('\n'.join(ng)+'\n書かない'); sys.exit(1)
d=json.loads(g(S,'show','origin/main:state.json')); it=json.loads(g(S,'show','origin/nidaime:narabi/narabi.json'))['items']
N={'ichidai':'一代目','nidaime':'二代目'}; L=[]
for x in it:
    if x['tier']<0: continue
    if x['sumi']:
        if now-x['sumi']['at']<43200: L.append(f"- 枠{x['waku']}（{x['kami'][0][6:-3] if x.get('kami') else ''}）：列で済みの印 {f(x['sumi']['at'])}")
    else: L.append(f"- 枠{x['waku']}（{x['kami'][0][6:-3] if x.get('kami') else ''}）："+(f"{N[x['taken']['by']]}が持っている（{f(x['taken']['at'])} から）" if x['taken'] else '誰も取っていない'))
n2=int(g(S,'log','-1','--format=%ct','--grep=nidaime','origin/nidaime') or 0)
print(f"""---
name: yousu-ima
description: 仕事の様子の一枚。声で様子・「済んだ？」「戻った？」と訊かれたら、まずこれを開いて、見た刻を付けて読む
sources: [chat]
aliases: [様子の一枚, 試しの紙]
---
- [stated] asked to remember: 字の返りのたびに書き直す。声は見た刻を付けて読む。15分より古ければ読んだ上で見に行く（2027-01-01 10:16 本人「仕事の帰りの報告たんびに、書き直すっていう形にして」に「ニンニク増しで」）
- 見た刻：{D.datetime.now(J).strftime('%m-%d %H:%M')}
- 一代目：最後の記録 {f(d['at'])}（{int((now-d['at'])//60)}分前）
- 二代目：最後の記録 {f(n2)}（{int((now-n2)//60)}分前）
- 公開のもとのパネルの版（main の字）：{g(H,'show','origin/main:panel-ver.txt').strip()}

## 列
"""+'\n'.join(L)+'\n\n## 一番新しい返り\n'+'\n'.join('- '+l.strip() for l in t.split('\n') if l.strip()))
