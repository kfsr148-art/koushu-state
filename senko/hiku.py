#!/usr/bin/env python3
"""山から引く道具（取りこぼしの帳面とつなぐ）。
 置き場の写しを作る : hiku.py atsume <koushu-handan の置き場> <koushu-state の置き場>
 引く               : hiku.py hiku <場面番号> <種類> "止まった物の言葉（日本語と英語を両方）"
 札を付ける         : hiku.py fuda <場面番号> <物の番号> 効いた|外れ|まだ
 数を見る           : hiku.py kazu [YYYY-MM-DD から]
記録は、環境の値 HIKU_LOG の名（無ければ hiku-log.tsv）へ書き、読む時は同じ箱の hiku-log*.tsv を全部合わせて数える。
記録には、場面番号・種類・物の番号だけを書く。場面の中身や個人の話は書かない。"""
import sys,os,re,json,math,glob,subprocess,collections,datetime,hashlib
D=os.path.dirname(os.path.abspath(__file__)); Y=os.path.join(D,'yama'); L=os.path.join(D,os.path.basename(os.environ.get('HIKU_LOG') or 'hiku-log.tsv'))
for _o in (sys.stdout,sys.stderr): _o.reconfigure(encoding='utf-8',errors='replace')
FUDA=('効いた','外れ','まだ'); KAZU=5; SHIZUMU=3
def now(): return datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=9))).strftime('%Y-%m-%d %H:%M')
def atsume(h,s):
    os.makedirs(Y,exist_ok=True)
    def git(r,*a): return subprocess.run(['git','-C',r,*a],check=True,capture_output=True,encoding='utf-8',errors='replace').stdout
    def toru(r): git(r,'fetch','-q',*(['--depth','1'] if git(r,'rev-parse','--is-shallow-repository').strip()=='true' else []),'origin','main')  # 浅い写しの時だけ浅く取る
    toru(h); hh=git(h,'rev-parse','FETCH_HEAD').strip()
    out=[]
    for f in git(h,'ls-tree','-r','--name-only',hh,'reports/horidashi/okiba').split():
        if not re.search(r'items-\d+\.jsonl$',f): continue
        for l in git(h,'show',hh+':'+f).splitlines():
            d=json.loads(l)
            if (d.get('ichi') or {}).get('drop'): continue
            out.append(dict(id=d['id'],yama='掘り',t=d['title'],x=d['text'],u=d['url'],s=d.get('stars') or 0))
    n=len(out)
    toru(s); sec=''; cur=None
    for l in git(s,'show','FETCH_HEAD:senko/yoten.md').splitlines():
        if l.startswith('## '): sec=l[3:].split('（')[0]; cur=None
        elif l.startswith('### '):
            t=l[4:]; cur=dict(id='y'+hashlib.sha1(t.encode()).hexdigest()[:10],yama='要点',t=t,x='見分け:'+sec+' ',u='',s=0); out.append(cur)
        elif cur is not None:
            m=re.search(r'https?://\S+',l)
            if m and not cur['u']: cur['u']=m.group(0).rstrip('）)')
            cur['x']+=l.strip()+' '
    open(os.path.join(Y,'all.json'),'w',encoding='utf-8',errors='replace').write(json.dumps(out,ensure_ascii=False))
    print(f'掘り {n} 件・要点 {len(out)-n} 本')
STOP=set('the a an of to in for and or is it on with your you my by from as at be this that are claude code ai agent agents'.split())
def tok(s):
    s=s.lower(); r=[]
    for w in re.findall(r'[a-z][a-z0-9]+',s):
        if w in STOP: continue
        for e in ('ing','ed','es','s'):
            if w.endswith(e) and len(w)-len(e)>=4: w=w[:-len(e)]; break
        r.append(w)
    for w in re.findall(r'[ァ-ヶー]{2,}|[一-龥]+|[一-龥ぁ-ん]+',s):
        if re.fullmatch(r'[ァ-ヶー]+',w): r.append(w)
        else: r+= [w[i:i+2] for i in range(len(w)-1) if re.search('[一-龥]',w[i:i+2])]
    return r
def log():
    r=[]
    for f in glob.glob(os.path.join(D,'hiku-log*.tsv')):
        r+=[l.rstrip('\r\n').split('\t') for l in open(f,encoding='utf-8') if l.strip() and not l.startswith('刻')]
    return sorted(r,key=lambda x:x[0])
def ima():
    """場面と物の組ごとの、いちばん新しい札"""
    m={}
    for k,b,sh,i,f in log():
        if f!='引いた' or (b,i) not in m: m[(b,i)]=(k,sh,f)
    return m
def add(rows):
    new=not os.path.exists(L)
    with open(L,'a',encoding='utf-8',newline='\n') as o:
        if new:o.write('刻\t場面\t種類\t物\t札\n')
        for r in rows:o.write('\t'.join(r)+'\n')
def hiku(b,sh,q):
    if not re.fullmatch(r'[A-Za-z0-9-]+',b): sys.exit('場面番号は英数字だけ')
    A=json.load(open(os.path.join(Y,'all.json'),encoding='utf-8')); T=[tok(d['t']+' '+d['t']+' '+d['x']) for d in A]
    df=collections.Counter(w for t in T for w in set(t)); N=len(A); av=sum(map(len,T))/N; qs=set(tok(q))
    m=ima(); hit=collections.Counter(); hitall=collections.Counter(); miss=collections.Counter()
    for (bb,i),(k,s,f) in m.items():
        if f=='効いた': hitall[i]+=1; hit[(s,i)]+=1
        elif f=='外れ': miss[i]+=1
    r=[]
    for d,t in zip(A,T):
        c=collections.Counter(t); sc=0; got=0
        for w in qs:
            if c[w]: got+=1; sc+=math.log(1+(N-df[w]+.5)/(df[w]+.5))*c[w]*2.2/(c[w]+1.2*(.25+.75*len(t)/av))
        if got<min(2,len(qs)): continue
        sc*=1+min(math.log10(1+d['s'])/20,.25)                 # 使う人の多い物を少しだけ上へ
        if hit[(sh,d['id'])]: sc*=1+hit[(sh,d['id'])]          # 同じ種類で効いた物は先に
        elif hitall[d['id']]: sc*=1.3
        elif miss[d['id']]>=SHIZUMU: sc*=.2                    # 三回引いて一度も効かない物は沈める
        r.append((sc,d))
    r.sort(key=lambda x:-x[0]); out=[]; seen=set()
    for s,d in r:
        k=re.sub(r'\W','',d['x'])[:60]
        if k in seen: continue
        seen.add(k); out.append((s,d))
        if len(out)==KAZU: break
    add([[now(),b,sh,d['id'],'引いた'] for s,d in out] or [[now(),b,sh,'-','無し']])
    for s,d in out: print(f"{s:5.1f} [{d['yama']}] {d['id']} ★{d['s']} {d['t'][:110]}\n      {d['x'][:330]}\n      {d['u']}")
    if not out: print('近い物は無い')
def fuda(b,i,f):
    if f not in FUDA: sys.exit('札は '+'・'.join(FUDA))
    m=ima()
    if (b,i) not in m: sys.exit('その場面で引いていない物には付けない')
    add([[now(),b,m[(b,i)][1],i,f]])
def kazu(since=''):
    m={k:v for k,v in ima().items() if v[0][:10]>=since}
    B=collections.defaultdict(list)
    for (b,i),(k,s,f) in m.items(): B[(s,b)].append(f)
    S=collections.defaultdict(lambda:[0,0,0])
    for (s,b),fs in B.items():
        for key in (s,'全部'): S[key][0]+=1; S[key][1]+='効いた' in fs; S[key][2]+=('効いた' not in fs and any(f in('まだ','引いた') for f in fs))
    print('種類\t止まった場面\t山から道が出た\tまだ確かめ中\t割合')
    for k,(a,b,c) in S.items(): print(f'{k}\t{a}\t{b}\t{c}\t{100*b//a}%')
    I=collections.defaultdict(collections.Counter)
    for (b,i),(k,s,f) in m.items():
        if i!='-': I[i][f]+=1; I[i]['回']+=1
    print('\n物\t引かれた\t効いた\t外れ')
    for i,c in sorted(I.items(),key=lambda x:(-x[1]['効いた'],-x[1]['回']))[:15]: print(f"{i}\t{c['回']}\t{c['効いた']}\t{c['外れ']}")
if __name__=='__main__':
    a=sys.argv[1:]
    try: {'atsume':atsume,'hiku':hiku,'fuda':fuda,'kazu':kazu}[a[0]](*a[1:])
    except (IndexError,KeyError,TypeError): sys.exit(__doc__)
