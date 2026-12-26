#!/usr/bin/env python3
"""一日分の数を koushu-state の履歴から数える（Claude は要らない・読むだけ）。
使い方: python3 ichinichi.py <koushu-state の置き場> 2026-12-26 [2026-12-27 ...]
出す物: 週の使用量の減り・止まった時間・一番長い止まり・鈴の数と一発の枠・止まってるかもの空振り・返った紙の数
元が足りない日は「－」。"""
import json,re,subprocess,sys
from collections import Counter
from datetime import datetime,timedelta,timezone
JST=timezone(timedelta(hours=9))
def git(*a,i=None): return subprocess.run(['git','-C',R,*a],input=i,capture_output=True,timeout=1500).stdout
def blobs(names):
    d=git('cat-file','--batch',i='\n'.join(names).encode()+b'\n');o=[];p=0
    while p<len(d):
        e=d.find(b'\n',p);h=d[p:e].split()
        if h[-1]==b'missing' or len(h)<3: o.append(None);p=e+1;continue
        n=int(h[2]);o.append(d[e+1:e+1+n].decode('utf8','replace'));p=e+2+n
    return o
def commits(ref,a,b,path=()):
    x=git('log','--reverse','--format=%H %ct',f'--since={int(a)-1}',f'--until={int(b)}',ref,'--',*path).decode().split('\n')
    return [(int(l.split()[1]),l.split()[0]) for l in x if l]
def thin(c,s):
    o=[]
    for t,h in c:
        if not o or t-o[-1][0]>=s: o.append((t,h))
    return o
def day(ds):
    a=datetime.strptime(ds,'%Y-%m-%d').replace(tzinfo=JST).timestamp();b=min(a+86400,datetime.now(JST).timestamp())
    c=thin(commits(M,a,b),240);out={'日':ds,'見た点':len(c)}
    if len(c)<40: return {**out,'注':'元が足りない'}
    B=blobs([f'{h}:{f}' for _,h in c for f in('state.json','brief.txt')]);X=[]
    for k,(t,_) in enumerate(c):
        try: s=json.loads(B[2*k])
        except Exception: continue
        r=s.get('rl') or {};m=re.search(r'下請け\s*(\d+)本',B[2*k+1] or '')
        w=r.get('wf') if r.get('wf') is not None else r.get('w');u=r.get('sf') if r.get('sf') is not None else r.get('s')
        X.append((t,int(m[1]) if m else 0,s.get('stat'),w,u))
    g=0;W=[x[3] for x in X if x[3] is not None]
    for p,q in zip(W,W[1:]):
        if q-p<-20: g+=q            # 週が戻った
        elif q>p: g+=q-p
    # 小数と整数が混ざる揺れを抑えるため、戻りが無い日は頭と尻の差を使う
    if W and all(q-p>-20 for p,q in zip(W,W[1:])): g=max(W)-W[0]
    stop=best=run=unseen=0
    for p,q in zip(X,X[1:]):
        d=(q[0]-p[0])/60;l=datetime.fromtimestamp(p[0],JST);hm=l.hour*60+l.minute
        if d>90: unseen+=d;run=0
        elif p[1]>0 or p[2]=='作業中' or (p[4] or 0)>=98 or (p[3] or 0)>=100 or 325<=hm<380: run=0   # 再起動の帯は 05:25〜06:20
        else: stop+=d;run+=d;best=max(best,run)
    out.update({'週の減り%':round(g,1),'止まり時間':round(stop/60,1),'一番長い止まり分':round(best),'見えない時間':round(unseen/60,1)})
    # 止まってるかも：前後15分に使用量が増えたか手伝いが居れば空振り
    N={}
    for x in blobs([f'{h}:{f}' for _,h in thin(c,7200)+c[-1:] for f in('notices.json','notices-archive.json')]):
        try:
            for n in json.loads(x or '[]'):
                if a<=n['time']<b and '止まっとるかも' in n['title']: N[n['time'],n['title'][:60]]=1
        except Exception: pass
    air=0
    for t,_ in N:
        v=[x for x in X if abs(x[0]-t)<=900]
        if any(x[1]>0 or x[2]=='作業中' for x in v): air+=1
    out['止まってるかも']=f'{len(N)}回中{air}空振り'
    F=Counter()
    for x in blobs([f'{h}:senko/bell.txt' for _,h in commits(S,a,b,['senko/bell.txt'])]):
        m=re.search(r'枠 ?([\d・]+)',x or '')
        if m: F.update(re.findall(r'\d{3,4}',m[1]))
    out.update({'鈴':sum(F.values()),'枠':len(F),'一発':sum(v==1 for v in F.values())})
    k={}
    for l in git('log','--format=%s',f'--since={int(a)}',f'--until={int(b)}',NI).decode().split('\n'):
        if l.startswith('kekka '): k[l]=1
    out['返った紙']=len(k)
    return out
R=sys.argv[1];D=sys.argv[2:]
for br in('main','senko','nidaime'): git('fetch','-q',f'--shallow-since={(datetime.strptime(min(D),"%Y-%m-%d")-timedelta(days=1)).date()}','origin',f'+{br}:refs/kazu/{br}')
M,S,NI='refs/kazu/main','refs/kazu/senko','refs/kazu/nidaime'
for ds in D: print(json.dumps(day(ds),ensure_ascii=False))
