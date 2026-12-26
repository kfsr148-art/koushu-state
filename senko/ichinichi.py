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
    B=blobs([f'{h}:{f}' for _,h in c for f in('state.json','brief.txt')]);X=[];Q=[]
    for k,(t,_) in enumerate(c):
        try: s=json.loads(B[2*k])
        except Exception: continue
        Q.append((t,s))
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
    out.update(five(ds,a,b,Q,X))
    return out

ORD=re.compile(r'\b(second|third|fourth|fifth|sixth|seventh|eighth|re-?(?:verify|review|check))\b|\(\d(?:st|nd|rd|th)\)|[2-9]回目|[二三四五六]度目|再',re.I)
FIX=re.compile(r'\bfix(?:es)?\b.*(?:review|verif|findings|fails|holes|failures|second round)|(?:review|verif|findings).*\bfix(?:es)?\b|fixes, |不合格の直し',re.I)
def five(ds,a,b,Q,X):
    """頼んでから手が付くまで・台ごとの働いた割合・30分以上の止まりに知らせが出たか・やり直しの割合・公開と直し直し"""
    o={};U={};hm=lambda t:(lambda l:l.hour*60+l.minute)(datetime.fromtimestamp(t,JST))
    def at(x,ref):
        q=re.search(r'(\d+):(\d+)$',x)
        if '/' in x or not q: return None
        d=datetime.fromtimestamp(ref,JST).replace(hour=int(q[1]),minute=int(q[2]),second=0).timestamp()
        return d-86400 if d>ref+120 else d
    for t,s in Q:
        sub=(s.get('ura') or {}).get('sub') or {}
        for x in (sub.get('items') or [])+(sub.get('recent') or []):
            u=U.setdefault(x['id'],{})
            for k in('type','desc','frame'):
                if x.get(k): u[k]=x[k]
            if x.get('start') and not u.get('st'): u['st']=x.get('startAt') or at(x['start'],t)
            if x.get('end') and not u.get('en'): u['en']=at(x['end'],t)
    L=[u for u in U.values() if u.get('st') and u['st']>=a-3600]
    T=R2=0
    for u in L:
        m=((u.get('en') or min(b,u['st']+900))-u['st'])/60
        if not 0<=m<=180: m=15
        T+=m;d=u.get('desc','')
        if (u.get('type')=='uradori' and ORD.search(d)) or (u.get('type')!='uradori' and FIX.search(d)): R2+=m
    o['手伝いの本数']=len(L);o['やり直しの割合%']=round(R2/T*100) if T else None
    w=n=0
    for p,q in zip(X,X[1:]):
        d=q[0]-p[0]
        if d>5400 or 325<=hm(p[0])<380: continue
        n+=d;w+=d if p[1]>0 or p[2]=='作業中' else 0
    o['一代目の働き%']=round(w/n*100) if n else None
    # 二代目：終わりの行の長さを重ねずに足す（記録は 12-26 16:32 から）
    v=[]
    for l in git('show',f'{NI}:iki/iki-log.tsv').decode('utf8','replace').split('\n'):
        c=l.split('\t')
        if len(c)>11 and c[7]=='end' and c[11] not in('none','') and c[10]:
            e=datetime.fromisoformat(c[0]).timestamp();v.append((max(a,e-float(c[10])*60),min(b,e)))
    lo=max(a,datetime(2026,12,26,16,32,tzinfo=JST).timestamp());s2=0;end=lo
    for p,q in sorted(v):
        p=max(p,end)
        if q>p: s2+=q-p;end=q
    o['二代目の働き%']=round(s2/(b-lo)*100) if b-lo>3600 else None
    # 頼んでから手が付くまで
    B1={}
    for (t,h),x in zip(BC,BT):
        m=re.search(r'枠 ?([\d・]+)',x or '')
        if m:
            for k in re.findall(r'\d{3,4}',m[1]): B1.setdefault(int(k),t)
    H={}
    for u in L:
        if u.get('frame'): H[u['frame']]=min(H.get(u['frame'],9e12),u['st'])
    for t,s in Q:
        m=re.match(r'枠 ?(\d{3,4})',s.get('subj') or '')
        if m and s.get('stat')=='作業中' and '届いた' not in s['subj']: H[int(m[1])]=min(H.get(int(m[1]),9e12),t)
    z=sorted(max(0,(H[k]-t)/60) for k,t in B1.items() if a<=t<b and k in H and H[k]>=t-60)
    y=sum(1 for k,t in B1.items() if a<=t<b and k not in H)
    o['手が付くまで分']=round(z[len(z)//2]) if z else None;o['その日に手が付かず']=y
    # 30分以上の止まり（8分までの途切れはつなぐ）と、その間に止まりの知らせが出たか
    NT={}
    for x in blobs([f'{h}:{f}' for _,h in thin([(t,h) for t,h in commits(M,a,b)],7200)+commits(M,a,b)[-1:] for f in('notices.json','notices-archive.json')]):
        try:
            for k in json.loads(x or '[]'): NT[k['time'],k['title'][:90]]=1
        except Exception: pass
    P=re.compile('窓が止ま|起こしても進まない|入力欄の止まり|待ち手が居ない|開いて窓が動いているか')
    run=None;S3=[]
    for p,q in zip(X,X[1:]):
        r=325<=hm(p[0])<380
        idle=not(p[1]>0 or p[2]=='作業中' or r or (p[4] or 0)>=98 or (p[3] or 0)>=100 or q[0]-p[0]>5400)
        if idle: run=run or [p[0],0];run[1]=q[0]
        elif run and (q[0]-run[1]>480 or r): S3.append(run);run=None
    if run: S3.append(run)
    S3=[r for r in S3 if r[1]-r[0]>=1800]
    hit=[min((t for t,x in NT if r[0]+60<=t<=r[1]+300 and P.search(x)),default=None) for r in S3]
    g=[(h-r[0])/60 for h,r in zip(hit,S3) if h]
    o['30分以上の止まり']=len(S3);o['知らせが出た']=len(g);o['知らせまで分']=round(sorted(g)[len(g)//2]) if g else None
    return o
def pub(ds,a,b,P):
    """公開した版の数と、前の公開を直した版の数（字で見分けるので少なめに出る）"""
    x=subprocess.run(['git','-C',P,'log','--format=%s',f'--since={int(a)}',f'--until={int(b)}','origin/HEAD'],capture_output=True,text=True).stdout.split('\n')
    v=[l for l in x if re.match(r'(?:panel |パネル )?v\d{3,4}\b',l)]
    return {'公開した版':len(v),'前の公開の直し':sum(bool(re.search('検査落ち|落ちていた|はみ出し|戻す|を直した',l)) for l in v)}
R=sys.argv[1];D=[x for x in sys.argv[2:] if x[:2]=='20'];PB=next((x for x in sys.argv[2:] if x[:2]!='20'),None)
for br in('main','senko','nidaime'): git('fetch','-q',f'--shallow-since={(datetime.strptime(min(D),"%Y-%m-%d")-timedelta(days=1)).date()}','origin',f'+{br}:refs/kazu/{br}')
M,S,NI='refs/kazu/main','refs/kazu/senko','refs/kazu/nidaime'
BC=commits(S,0,datetime.now().timestamp(),['senko/bell.txt']);BT=blobs([f'{h}:senko/bell.txt' for _,h in BC]) if BC else []
for ds in D:
    r=day(ds)
    if PB:
        a=datetime.strptime(ds,'%Y-%m-%d').replace(tzinfo=JST).timestamp();r.update(pub(ds,a,a+86400,PB))
    print(json.dumps(r,ensure_ascii=False))
