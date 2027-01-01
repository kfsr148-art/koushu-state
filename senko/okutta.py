#!/usr/bin/env python3
"""枠を送る前と後の数え。
前: python3 okutta.py mae 枠.md 言葉.txt     （同じ置き場の kurabe.md・tanomi.tsv も見る）
作る: python3 okutta.py tsukuru 枠番号 足し "件" 枠.md （控えと比べ表を、枠の印どおりに並べて作る。前の枠の行も自分で足す）
後: python3 okutta.py ato "2026-12-28 20:11"
印（速さ＝仕組み・上／その他＝下）は tsukuru が題から決めて枠に書き込む。人が付けたり変えたりすると送れない。
枠.md は一行ごとに頭へ札を付ける： 言1=本人の言葉1番の頼み / 事=見た事実 / 無=やらない事 / 済=済みの条件 / 守=無いと壊れる物（「壊れる：訳」を書く） / 終=終わりの形（「本人の手はN回。…が動く」・必ず一本）
見=現実に見た物（「枝:道」を書く。例 見：nidaime:kekka/1761-genba-wo-miru.md で写しの遅れを見た）。道具が置き場の刻と照らし、60分より古い物・無い物は通さない
二代目に直に置く紙: python3 okutta.py kami 紙.md    （「見：」の行が要る。頭に「読むだけ」と書いた、見に行くための紙だけは要らない）
貼る一行: python3 okutta.py tamesu 枠.txt 試しの命令…   （命令が 0 で終わった時だけ、試した字の指紋を控える）
          python3 okutta.py haru 枠.txt [落とす台本…]   （走った結果を共有の置き場 kekka/ へ自分で上げる一段が、枠か台本に無ければ出さない。控えと一字でも違えば出さない。頭の「!」も見る。出た物をそのまま返事に写す）
          python3 okutta.py terasu 枠.txt 返事.md       （返事の下書きの枠が、試した物と一字ずつ同じかを見る）
止めろと言われた時: python3 okutta.py tomare "本人の言葉"  （この後、枠も紙も貼る一行も待ちも、全部出せなくなる。止める物の一覧が出る）
次の頼みが来た時: python3 okutta.py ugoke "本人の次の頼み"  （止める言葉では開かない）
待つ時: python3 okutta.py matsu 枝:道                    （一回60秒まで。長く待つと「止めろ」が耳に届かない）
「入った・入ってない・できた・済んだ・止まった」を言う時: python3 okutta.py iu 枝:道 "記録の中の字" "言う文"
   （記録にその字が本当にあり、60分以内の物の時だけ、刻を付けて文を返す。返った文だけを言う）
見込みの時刻を言う時: python3 okutta.py mikomi kami       （二代目の紙の、置いてから返るまでの実測から出す）
                      python3 okutta.py mikomi 12,25,40  （時間の帳面の実測の分を三つから。無ければ見込みは言わない）
台=どの台にやらせるか（「二代目は今日N枚。この枠は二代目へ」の形・枠に必ず一本）。N は道具が置き場から数えた数と合わないと通らない（数は python3 okutta.py nanmai）
「貼った」と言われた時: python3 okutta.py hatta 一代目  （二代目 は 5 分、一代目 は 15 分経つまで、見に行く道具 matsu・iu が動かない）
本人に見てもらう・やってもらう前: python3 okutta.py tanomu "頼む事" 自分で見る命令…  （何時ごろ要るかが無いと頼めない。自分で見られても頼めない。落ちた時だけ頼む文を返す）
返事を出す前: python3 okutta.py henji 返事.txt 話=今の話の言葉,… [soudan]  （今決めている話の言葉が無い段落と、「それと」で始まる段落は出せない。相談の返事は soudan を付ける。想定の話は止めない。「こちらで見る」「後で渡す」「出たら押して」に何時ごろかが無いと出せない）
錠が要る仕事を止めた時: python3 okutta.py hazusu 錠の名 "訳"  （外した錠は帳面 hazushi.tsv に残り、その後は効かない。同じ名では作り直さない）
毎日の錠作り: python3 okutta.py jou 名 最優先か全部 "止める字の形（正規表現）" "訳" "今日の悪い行"
   （悪い行を止め、前に送った枠を一枚も止めない時だけ jou.tsv に入る。外した錠と同じ名・同じ形は入らない）
要る仕事を止めた時の控え: python3 okutta.py gotome 錠の名 枠 "訳"  （同じ錠が二回で、自動で外れる。本人が名指しで決めた錠 MAMORU だけは外さず知らせる）
止める・戻す・始める前: python3 okutta.py ugokasu 止める|戻す|始める "本人の言葉" "何を"  （何をするかが本人の言葉に入っていない時は止まる。「やめろ」だけの時は「全部」）
錠が何を何回止めたか: python3 okutta.py kazu
言葉.txt は「1<TAB>時刻<TAB>本人の一言を丸ごと」。公開の置き場には置かない。
数が全部0の時だけ、押すのに要る指紋を出す。"""
import re, sys, os, json, hashlib, subprocess
JUN = re.compile(r'の後|(?<!最)後に|(?<!最)後で|の前|前に|先に|より先|優先|一番先|次に|その次|待ち時間|済んだら|終わったら|済ませ|てから|順[：:]|の順|今すぐ|急ぎ|割り込')
MOSI = re.compile(r'もし|場合|念のため|万一|万が一|備え|予備')
KURI = re.compile(r'[一-龥々ァ-ヶー]{2,}|[A-Za-z]{2,}')
def git(*a):
    r = subprocess.run(['git', *a], capture_output=True)
    if r.returncode: sys.exit('git が読めない：' + r.stderr.decode('utf-8', 'replace')[:200])
    return r.stdout.decode('utf-8')
def gyou(t): return {m[1]: [c.strip() for c in m[0].strip().strip('|').split('|')] for m in re.finditer(r'^\| *枠 (\d+) *\|.*$', t, re.M)}
# 印は人が決めない。題の字から道具が決める。見せ方だけの物と、ゲームの中身だけが下。迷う物は上（埋もれさせない）
MISE = re.compile(r'パネルに.*出す|パネルの表|見た目|色|大きさ')
KIKAI = re.compile(r'一代目|二代目|三代目|三台|二台|再起動|見張り|振|置き場|止ま|詰ま|待ち|錠|門|同時に|一列|書き出し|作業場|決め|送れる|送り出し|シーソー|割り込|読むだけ|空い|5時間枠|使用量|予定')
GAME = re.compile(r'本体|麻雀|ミシシッピー|助言|声|言葉|セリフ|絵|YouTube|掘り出し|説明欄|物語|証拠|本を')
def kimeru(dai):
    if MISE.search(dai): return 'その他'
    if KIKAI.search(dai): return '速さ'
    return 'その他' if GAME.search(dai) else '速さ'
SAI = re.compile(r'最優先(?!って言)|一番先|マシマシ|ましまし|増し増し')   # 二台とも手を止めて、一気に仕上げる
YUU = re.compile(r'(?<!最)優先(?!って言|度)|(?<!マシ)(?<!方が)(?<!ほうが)マシ(?!マシ)(?=で|に|ね|な|、|。|$)|(?<!増し)増し(?!増し)で|(ニンニク|にんにく)(マシ|増し|まし)(?!マシ|増し|まし)')   # 手は止めず、列の一番上（最優先の下）に置く
KATA = re.compile(r'って言った時|っていう仕組み|そういう型')  # 型そのものを決める話は、最優先の頼みではない
ATO = re.compile(r'少なめ|最終(?!手段|目標|的)|後回し|優先度(が|の|は)?低|はけ切る|(後ろ|最後)の方(に|で|へ)')   # 最後の段：ほかが全部はけてから。勝手に上へ上げない（2026-12-29 本人「はけ切る最後の方で、やる作業」）
SONOTA = re.compile(r'ニンニク|にんにく|^(ああ、|うん、|いや、)?普通[。、だね]*$|普通に(入れ|送)|普通の(段|方)|普通で|ふつうで|その他|急ぎじゃ|急がな')   # 本人が段を言った時は、道具の見立てより本人の言葉
def kotoba_no(waku):
    p = os.path.join(os.path.dirname(os.path.abspath(waku)), re.sub(r'^waku', 'kotoba', os.path.basename(waku)).replace('.md', '.txt'))
    return p if p.endswith('.txt') and os.path.exists(p) else ''
def kimeru_waku(waku, koto=''):
    # 本人が「最優先」と言った枠は、本人の言葉から道具が見て最優先にする
    k = koto or kotoba_no(waku)
    kt = [l.split('\t')[2] for l in open(k, encoding='utf-8').read().splitlines() if l.count('\t') == 2] if k else []
    kt = [x for x in kt if not KATA.search(x)]
    if '段' not in dai(waku) and any(ATO.search(x) for x in kt): return '最後'
    if any(SAI.search(x) for x in kt): return '最優先'
    if any(YUU.search(x) for x in kt): return '優先'
    if any(SONOTA.search(x) for x in kt): return 'その他'
    return kimeru(dai(waku))
def dai(waku):
    m = re.search(r'^#+ *枠 .*?：(.*)$', open(waku, encoding='utf-8').read(), re.M)
    return m[1] if m else ''
def shirushi(waku, koto=''):
    m = re.findall(r'^印：(最優先|優先|速さ|その他|最後) *$', open(waku, encoding='utf-8').read(), re.M)
    return m[0] if len(m) == 1 and dai(waku) and m[0] == kimeru_waku(waku, koto) else ''
SHIKEN = os.environ.get('OKUTTA_SHIKEN') == '1'   # 古い試しだけが使う
DAN = ('最優先', '優先', '仕組み', 'その他', '最後')
def dan(c): return next((i for i, w in enumerate(DAN[:3]) if c[3].startswith(w)), 4 if c[3].startswith('最後') else 3)
def shikumi(c): return dan(c) < 3
def ran(k): return 4 if k.startswith('最後') else 0 if '最優先' in k else 1 if '優先' in k else 2 if '仕組み' in k else 3
JI = {'最優先': '先・最優先', '優先': '先・優先', '速さ': '先・仕組み', 'その他': 'その他', '最後': '最後'}
def tsukuru(n, tashi, ken, waku):
    import datetime
    w = open(waku, encoding='utf-8').read()
    if not dai(waku): sys.exit('枠の頭に「### 枠 番号（刻 センコ）：題」が無い。作らない')
    w = re.sub(r'^印：.*\n', '', w, flags=re.M); s = kimeru_waku(waku)
    open(waku, 'w', encoding='utf-8').write(re.sub(r'^(#+ *枠 .*\n)', lambda m: m[1] + '印：' + s + '\n', w, count=1, flags=re.M))
    d = os.path.dirname(os.path.abspath(waku)); git('fetch', '-q', 'origin')
    k = git('show', 'origin/senko:senko/kurabe.md'); t = git('show', 'origin/senko:senko/tanomi.tsv')
    ima = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=9))).strftime('%Y-%m-%d %H:%M')
    mae_n = re.search(r'^送る枠: (\d+)', k, re.M)[1]; g = gyou(k)
    if mae_n != n and mae_n not in g:
        d3 = [ran(l.split('\t')[3]) for l in t.splitlines() if l.count('\t') == 4 and l.split('\t')[1] == mae_n]
        up = min(d3) if d3 else 3
        g = {mae_n: ['枠 ' + mae_n, '触らない', '後' if up >= 3 else '先', DAN[up]], **g}
    g.pop(n, None) if mae_n != n else None
    r = sorted(g.values(), key=dan)
    kao = k[:re.search(r'^\| *枠 \d+ *\|', k, re.M).start()]
    kao = re.sub(r'^送る枠: .*$', '送る枠: ' + n, re.sub(r'^鈴の刻: .*$', '鈴の刻: ' + ima, kao, flags=re.M), flags=re.M)
    open(d + '/kurabe.md', 'w', encoding='utf-8').write(kao + '\n'.join('| ' + ' | '.join(c) + ' |' for c in r) + '\n')
    open(d + '/tanomi.tsv', 'w', encoding='utf-8').write(t.rstrip('\n') + f"\n{ima}\t{n}\t{tashi}\t{JI[s]}\t{ken}\n")
    print('鈴：', ima, '枠', n, '｜印', s, '｜上に並ぶ枠', [c[0] for c in r if shikumi(c)]); return 0
TOME = os.environ.get('OKUTTA_TOME') or os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tomatteru.txt')
TOMERU = re.compile(r'やめろ|やめて|止めろ|止めて|とめろ|止まれ|書くな|動くな|送るな|出すな|取り消せ|ストップ')
def tomatteru():
    if not os.path.exists(TOME): return False
    print('止まっている：' + open(TOME, encoding='utf-8').read().strip() + '\n次の頼みが来るまで、何も出さない'); return True
def tomare(k):
    import datetime
    open(TOME, 'a', encoding='utf-8').write(f"{datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=9))):%Y-%m-%d %H:%M} 「{k}」\n")
    print('錠を掛けた。今すぐ全部止めて、止まったのを見てから「止めた」と言う：\n 1 この会話で動かしている待ちと手伝い\n 2 この会話の予約（見張り・答え合わせ）\n 3 橋に出したばかりの頼み（取りやめを書く）\n 4 二代目に置いて、まだ取られていない紙\n 5 貼ってと頼んだ枠（貼らないでと言う）\n 6 声の側の頼み')
    return 0
def ugoke(k):
    if not k.strip() or TOMERU.search(k): print('次の頼みではない。開けない'); return 1
    if os.path.exists(TOME): os.remove(TOME)
    print('開けた：' + k); return 0
def matsu(x):
    import time
    if tomatteru() or machi_nokori(): return 1
    b, f = x.split(':', 1); t = time.time()
    while time.time() - t < 60:
        git('fetch', '-q', 'origin')
        if subprocess.run(['git', 'cat-file', '-e', f'origin/{b}:{f}'], capture_output=True).returncode == 0: print(git('show', f'origin/{b}:{f}')); return 0
        time.sleep(10)
    print('まだ。話が来ていないかを見てから、もう一回'); return 3
def iu(x, ji, bun):
    if machi_nokori(): return 1
    git('fetch', '-q', 'origin'); ng = mita('見：' + x)
    if re.search(r'(^|:)(state\.json|brief\.txt)$|(^|[:/])(okurimono|bell|kurabe|tanomi)', x): ng.append('印や自分の控えは、中身を直に示す記録ではない')
    if len(ji.strip()) < 4: ng.append('記録の中の字が短すぎる（4字から）')
    if not ng:
        b, f = x.split(':', 1)
        if ji not in git('show', f'origin/{b}:{f}'): ng.append('その字は記録の中に無い')
    if ng: print('\n'.join(ng)); print('言わない。「まだ見ていない」と言う'); return 1
    t = git('log', '-1', '--date=format-local:%H:%M', '--format=%cd', 'origin/' + b, '--', ':/' + f).strip()
    print(f'{t} の記録で、{bun}'); return 0
def mikomi(x):
    import math, statistics
    if x == 'kami':
        git('fetch', '-q', 'origin'); oki = {}; kae = {}
        for l in git('log', '-n', '400', '--format=%x01%ct', '--name-only', 'origin/nidaime').split('\x01')[1:]:
            q = l.split('\n'); t = int(q[0])
            for f in q[1:]:
                m = re.match(r'(shigoto|kekka)/(.+\.md)$', f)
                if m: (oki if m[1] == 'shigoto' else kae)[m[2]] = t   # 新しい順に来るので、一番古い刻が残る
        a = [(kae[k] - oki[k]) / 60 for k in sorted(kae, key=lambda k: -kae[k]) if k in oki and kae[k] > oki[k]][:7]
    else: a = [float(v) for v in re.findall(r'\d+(?:\.\d+)?', x)]
    if len(a) < 3: print('実測が三つ無い。見込みは言わない。「実測が無くて分からない」と言う'); return 1
    n = int(math.ceil(max(statistics.median(a), sorted(a)[-2]) / 15) * 15)
    print('実測（分）：' + '・'.join(f'{v:.0f}' for v in a)); print(f'言う文：あと{n}分くらい'); return 0
def nanmai():
    import datetime
    git('fetch', '-q', 'origin'); J = datetime.timezone(datetime.timedelta(hours=9))
    z = datetime.datetime.now(J).replace(hour=0, minute=0, second=0, microsecond=0).isoformat()
    return len({f for f in git('log', '--since=' + z, '--diff-filter=A', '--name-only', '--format=', 'origin/nidaime', '--', ':/kekka').splitlines() if f.endswith('.md')})
HATTA = os.environ.get('OKUTTA_HATTA') or os.path.join(os.path.dirname(os.path.abspath(__file__)), 'hatta.txt')
MACHI = {'一代目': 15, '二代目': 5}
def hatta(d):
    import time
    if d not in MACHI: print('一代目 か 二代目'); return 1
    open(HATTA, 'w', encoding='utf-8').write(f'{time.time():.0f} {d}'); print(f'{d}に貼った。{MACHI[d]}分は見に行かない'); return 0
def machi_nokori():
    import time
    if not os.path.exists(HATTA): return False
    t, d = open(HATTA, encoding='utf-8').read().split(); n = MACHI[d] - (time.time() - int(t)) / 60
    if n <= 0: return False
    print(f'{d}に貼ってから、まだ{MACHI[d]}分経っていない（あと{n:.0f}分）。見に行かない'); return True
def te_no_koku(t, tanomi=False):
    # 錠「手の刻」：本人の手が要る物は、何時ごろ要るかが無ければ出さない（2026-12-29 本人「時間を言え」「そういうのが大事なんだよ」）。返りは駄目な訳
    if '手の刻' in {x[1] for x in yomu(HAZUSHI)}: return []
    if not tanomi and not re.search(r'許しの窓|許可の窓|UAC|本人が[^。\n]*(押す|貼る|触る)', t): return []
    n = os.environ.get('OKUTTA_IMA') or ima_s()[11:]; now = int(n[:2]) * 60 + int(n[3:])
    ls = [t] if tanomi else [l for l in t.splitlines() if '本人' in l]
    if tanomi and re.search(r'今すぐ|今出ている', t): return []
    for l in ls:
        for h, m in re.findall(r'(?<!\d)(\d{1,2})(?::|時)(\d{2})?', l):
            if (int(h) * 60 + int(m or 0) - now) % 1440 <= 720: return []
    return ['本人の手が要るのに、何時ごろ要るかが無い（例「13:20〜13:30 に出る」）。二代目の紙は、置いてから窓が出るまでの実測から出す']
ATODE = re.compile(r'(こちら|こっち|自分)で(も)?[^。\n]{0,12}見(る|ます|とく|ておく|ておきます)|もう一度見(る|ます)|(後|あと)で(見|言|伝|知らせ|渡)|(済んだら|出来たら|できたら|決まったら|終わったら|見てから)[^。\n]{0,20}(渡|言|伝|知らせ)')
TE = re.compile(r'(出たら|出てきたら|出来たら|できたら|済んだら)[^。\n]*(お願い|押し|貼っ)')
KAMO = re.compile(r'(窓|画面)[^。\n]*(出るかもしれ|出るなら|出た時だけ|出たら)|(もし|また)[^。\n]*(窓|画面)[^。\n]*出')
SOUTEI = re.compile(r'もし[^。\n]*(なら|たら|れば)|(聞かれたら|出たら|残っていたら|違う[^。\n]{0,8}なら|出なければ|出ていなければ|の場合は|時だけ)[^。\n]*(クリック|ください|お願い|大丈夫|教えて|押)')
BETSU = re.compile(r'^(それと|それから|あと|ちなみに|ついでに|もう一つ|別の話|話は変わ|ところで)')
def betsu(t, hanashi):
    # 錠「別の話」：今決めている話だけを言う。hanashi＝今の話の言葉（読点区切り）。どれも入っていない段落、「それと」で始まる段落は出さない（2026-12-29 本人「今これから決める話に集中したい」）
    if '別の話' in {x[1] for x in yomu(HAZUSHI)}: return []
    k = [w for w in re.split(r'[,、]', hanashi) if w.strip()]
    if not k: return ['今の話が何かが無い（例 話=停電,サインイン）']
    d = []
    for p in re.split(r'\n\s*\n', t.strip()):
        if d and re.match(r'([-・*]|\d+\.)\s|```', p): d[-1] += '\n' + p
        else: d.append(p)
    return ['別の話。今は言わない：' + p.strip()[:60] for p in d if BETSU.search(p.strip()) or not any(w in p for w in k)]
KIKI = re.compile(r'(ニンニク|にんにく|普通)(で|に)(いい|する|入れて(も)?いい)[？?]|どの段(で|に)|段は(何|どれ)')
JIKI = re.compile(r'(照らし|確かめ|調べ|選ん|選び終え|見極め|裏取りし)(て|で|た後|たら)(から)?(に)?、?(送|押|出|頼|振)|(終わっ|済ん|空い|切れ|はけ|落ち着い)(て|た|だ|で|たら)?(ところ|所|から|後(に|で|、)|のを待)|(終わる|済む|空く|切れる|はける)まで|(まで|間は)(は)?(、)?(待つ|待って|やらない|しない|触らない|送らない)|(という|っていう)(決まり|決め)(だから|なので|で)|見てから(やる|送る|消す|始める)')
def jikimari(t):   # 錠「自分の決まり」（1-1 02:12 本人・普通「俺の言ってないことを勝手に決めてさ、勝手に作ってんじゃねえよ」「そういうのを数値化して正確に入れて」）：待つ・後にする決まりは、同じ一文に本人の言葉「…」が無ければ、言わせない・守らせない
    if '自分の決まり' in {x[1] for x in yomu(HAZUSHI)}: return []
    return ['本人の言っていない決まり：' + x.strip()[:80] for x in re.split(r'(?<=[。\n])', t) if JIKI.search(x) and not re.search(r'「[^」]{4,}」', x) and not re.search(r'(てた|ていた|だった|外した|やめた|無くした|止まった|直した)[^。]*。?\s*$', x)]
def okure(tano, oku, tashi, nani):   # 数「受け答え」（1-1 02:25 本人・優先「だったらそういうのを数値化して、受け答えのところ、情かけろ」）：頼まれた刻・送った刻・言われていない手順の数
    import datetime as D
    a, b = (D.datetime.strptime(x, '%Y-%m-%d %H:%M') for x in (tano, oku)); m = int((b - a).total_seconds() // 60)
    open(os.environ.get('OKUTTA_OKURE') or os.path.join(KOKO, 'okure.tsv'), 'a', encoding='utf-8').write(f'{tano}\t{oku}\t{m}\t{int(tashi)}\t{nani}\n'); print(f'{m}分・言われていない手順 {tashi}'); return 0
NAI = re.compile(r'(口|道具|仕組み|台本|決まり|機能|設定|錠|記録|作り|道)[^。、\n]{0,12}?(が|は|も)?(まだ|そもそも|全然)?(?<!じゃ)(?<!では)(なかった|無かった|なくて|無くて|ない|無い)(?!か)|(作り|仕組み|道具|台本|一代目|二代目|1台目|2台目)の(せい|問題)(?!(じゃ|では)な)|しかできな|できない作り')
def nashi(t, mita):   # 錠「見ずに無い」（1-1 09:59 本人・優先「そういうの直せよ。性格を数値化して」）：「口がなかった」「作りのせい」は、見た記録（見=枝:道 か 見=commit の番号）が本当に在る時だけ書ける
    t2 = re.sub(r'「[^」]*」', '', t); hit = [x.strip() for x in re.split(r'(?<=[。\n])', t2) if NAI.search(x)]
    if not hit: return []
    ng = [m for m in mita if subprocess.run(['git', '-C', os.path.dirname(KOKO), 'cat-file', '-e', ('origin/' + m) if ':' in m else m + '^{commit}'], capture_output=True).returncode]
    if mita and not ng: return []
    return ['見た記録が付いていない：' + x[:70] for x in hit] + ['その記録は置き場に無い：' + m for m in ng]
def henji(f, soudan=False, hanashi='', mita=()):
    ns = nashi(open(f, encoding='utf-8').read(), mita)
    if ns: print('\n'.join(ns)); print('出さない'); tome('見ずに無い'); return 1
    # 錠「段」の聞き方：聞き返す言葉は「ニンニク入れますか？」に揃える（2026-12-29 15:52 本人「ニンニク入れますかに変えられる」）
    kk = KIKI.search(open(f, encoding='utf-8').read())
    if kk and '段' not in {x[1] for x in yomu(HAZUSHI)}: print('聞き方が違う：' + kk[0] + ' → ニンニク入れますか？'); print('出さない'); tome('段'); return 1
    jk = jikimari(open(f, encoding='utf-8').read())
    if jk: print('\n'.join(jk)); print('出さない'); tome('自分の決まり'); return 1
    bt = betsu(open(f, encoding='utf-8').read(), hanashi)
    if bt: print('\n'.join(bt)); print('出さない'); tome('別の話'); return 1
    # 錠「手の刻」の返事の側：「こちらで見る」「後で渡す」「出たら押して」と書いたのに、その一文か隣の文に刻が無ければ出さない（2026-12-29 本人「それちゃんと時間いった？」）
    if '手の刻' in {x[1] for x in yomu(HAZUSHI)}: print('外してある'); return 0
    b = re.split(r'(?<=[。\n])', open(f, encoding='utf-8').read()); ng = []
    for i, x in enumerate(b):
        if (ATODE.search(x) or TE.search(x)) and not re.search(r'\d{1,2}(:\d{2}|時)', ''.join(b[max(0, i - 1):i + 2])): ng.append(x.strip())
    km = [x.strip() for x in b if KAMO.search(x)]   # 出るか分からない窓は、出てから言う（2026-12-29 本人「出てから言うようにしてくれよ」）
    for x in km: print('出てから言う：' + x[:70])
    for x in ng: print('刻が無い：' + x[:70])
    so = [] if soudan else [x.strip() for x in b if SOUTEI.search(x) and x.strip() not in km]   # 想定の話は先に並べない。今の事と次の一手だけ（2026-12-29 本人「前もってその情報いらない」）
    for x in so: print('想定の話。起きてから言う：' + x[:70])
    ng += km + so
    if ng: print('出さない'); tome('手の刻'); return 1
    print('出してよい'); return 0
def tanomu(k, cmd):
    ng = te_no_koku(k, True)
    if ng: print(ng[0]); print("頼まない"); tome("手の刻"); return 1
    q = subprocess.run(cmd, capture_output=True); o = (q.stdout + q.stderr).decode('utf-8', 'replace').strip()[-300:]
    if q.returncode == 0: print('自分で見られた。頼まない：\n' + o); return 1
    print('自分では見られなかった（' + ' '.join(cmd)[:80] + '）：' + o + '\n頼む文：' + k); return 0
KOKO = os.path.dirname(os.path.abspath(__file__))
HAZUSHI = os.environ.get('OKUTTA_HAZUSHI') or os.path.join(KOKO, 'hazushi.tsv'); TOMELOG = os.environ.get('OKUTTA_TOMELOG') or os.path.join(KOKO, 'tome-log.tsv')
def tome(na):
    open(TOMELOG, 'a', encoding='utf-8').write(f'{ima_s()}\t-\t{na}\n')
def ima_s():
    import datetime
    return datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=9))).strftime('%Y-%m-%d %H:%M')
def yomu(f): return [l.split('\t') for l in open(f, encoding='utf-8').read().splitlines()] if os.path.exists(f) else []
def hazusu(na, wake):
    if not wake.strip(): print('訳が無い'); return 1
    if na in {x[1] for x in yomu(HAZUSHI)}: print('もう外してある'); return 1
    kata = next((x[2] for x in yomu(JOU) if x[0] == na), '')
    open(HAZUSHI, 'a', encoding='utf-8').write(f'{ima_s()}\t{na}\t{wake}\t{kata}\n'); print('外した：' + na); return 0
def kazu():
    n = {}
    for x in yomu(TOMELOG): n[x[2]] = n.get(x[2], 0) + 1
    for k, v in sorted(n.items(), key=lambda q: -q[1]): print(v, k)
    print('外した錠：', [x[1] for x in yomu(HAZUSHI)]); return 0
JOU = os.environ.get('OKUTTA_JOU') or os.path.join(KOKO, 'jou.tsv'); GOTOME = os.environ.get('OKUTTA_GOTOME') or os.path.join(KOKO, 'gotome.tsv')
MAMORU = ('決めが上', '見ずに無い', '片言', '入った物', 'ねじれ', '声の案', '元の言葉', '安全のつもり', 'もしの備え', '勝手な順', '要らない手', '問い', 'その後', '足した条件', '残り', '続', '写し', '手の刻', '版', '検', '別の話', '段', '最優先が開いている', '現実を見ていない', '見届け', '終わりの形', '言葉')
def gyou_jou(l, kata): return not re.match(r'[-・ ]*(言\d+|守)[：: ]', l) and re.search(kata, l)
def jou(na, dare, kata, wake, warui):
    import glob
    hz = yomu(HAZUSHI); ng = []
    try: re.compile(kata)
    except re.error as e: print('形が読めない', e); return 1
    if dare not in ('最優先', '全部') or not wake.strip(): ng.append('相手か訳が無い')
    if any('\t' in x or '\n' in x for x in (na, kata, wake)): ng.append('タブか改行がある')
    if na in {x[1] for x in hz} or kata in {x[3] for x in hz if len(x) > 3 and x[3]}: ng.append('前に外した錠と同じ。掛け直さない')
    if na in {x[0] for x in yomu(JOU)}: ng.append('同じ名がもうある')
    if not gyou_jou(warui, kata): ng.append('今日の悪い行を止められない')
    for f in sorted(glob.glob(os.path.join(KOKO, 'waku-*.md'))):
        for l in open(f, encoding='utf-8').read().splitlines():
            if l != warui and gyou_jou(l, kata): ng.append(f'前に送った枠を止める {os.path.basename(f)}：{l[:50]}')
    if ng: print('\n'.join(ng[:6])); print('入れない'); return 1
    open(JOU, 'a', encoding='utf-8').write(f'{na}\t{dare}\t{kata}\t{wake}\t{ima_s()}\n'); print('入れた：' + na); return 0
def gotome(na, waku, wake):
    open(GOTOME, 'a', encoding='utf-8').write(f'{ima_s()}\t{na}\t{waku}\t{wake}\n')
    c = len({x[2] for x in yomu(GOTOME) if x[1] == na}); print(f'{na}：要る仕事を止めたのが {c} 枠')
    if c < 2: return 0
    if na in MAMORU: print('本人が名指しで決めた錠なので、自分では外さない。本人に一行で言う'); return 0
    return hazusu(na, '要る仕事を二回止めた：' + wake)
SEKASU = re.compile(r'今すぐ|急いで|急ぎ|至急|大至急|すぐに|早く|さっさと')
def onaji_dai(d, t, n, ima=''):
    import datetime
    f = lambda x: datetime.datetime.strptime(x, '%Y-%m-%d %H:%M'); now = f(ima or ima_s()); r = []
    for w in ('一代目', '二代目', '三代目'):
        if w not in d: continue
        q = [p[1] for p in (l.split('\t') for l in t.splitlines()) if len(p) == 5 and p[2] == '0' and p[1] != n and w in p[4] and 0 <= (now - f(p[0])).total_seconds() <= 3600]
        if len(q) >= 2: r += q
    return sorted(set(r))
MITA_FUN = 60
def mita(txt):
    # 「見：枝:道」を、置き場にある本物の刻と照らす。書いただけの刻は信じない。返りは駄目な訳の一覧
    import time
    ls = re.findall(r'^[-・ ]*見[：: ](.*)$', txt, re.M); ng = []; yoi = 0
    if not ls: return ['「見：」の行が無い（現実に見た物を「枝:道」で書く）']
    for l in ls:
        ms = re.findall(r'(main|nidaime|senko|sandaime-oki):([\w./-]+)', l)
        if not ms: ng.append('「枝:道」が無い ' + l); continue
        for b, f in ms:
            if f.startswith(('shigoto/', 'iki/')): ng.append(f'{b}:{f} は自分の頼みか息の印で、中身を見た事にならない'); continue
            t = git('log', '-1', '--format=%ct', 'origin/' + b, '--', ':/' + f).strip()
            if not t: ng.append(f'{b}:{f} は置き場に無い'); continue
            m = int((time.time() - int(t)) / 60)
            if m > MITA_FUN: ng.append(f'{b}:{f} は {m} 分前の物（{MITA_FUN} 分まで）'); continue
            yoi += 1
    return ng if yoi or ng else ['見た物が無い']
HANDAN = os.environ.get('OKUTTA_HANDAN') or '/tmp/t3/Desktop/mahjong/koushu-handan'
def kensa(t):   # 錠「検」（12-29 20:47 本人・優先）：画面を動かす紙は、動かす物を見ている検査（panel-check.js）を数えて、一緒に合わせると書く
    #   動かす物＝「動：」の行の、釦や箱の id と画面の字（、区切り）。その字が載っている検査の行を、本物の main から数える
    r = subprocess.run(['git', '-C', HANDAN, 'show', 'origin/main:panel-check.js'], capture_output=True)
    if r.returncode: return None, []
    m = re.search(r'^[-・ ]*動[：:](.*)$', t, re.M); na = [x.strip(' 　`。「」') for x in re.split(r'[、,]', m[1])] if m else []
    ls = r.stdout.decode('utf-8', 'replace').splitlines()
    return [x for x in na if x], [(i + 1, l) for i, l in enumerate(ls) if any(x and x in l for x in na) and not re.match(r'\s*(/\*|//|\*)', l)]
def ken(t):
    if not re.search(r'push-mine|公開の|押し直', t) or not re.search(r'panel\.html|parts/panel|パネル|panel-core', t): return []
    na, hit = kensa(t)
    if na is None: return ['検査の本物（koushu-handan の origin/main）が読めない。読めてから置く']
    if not na: return ['画面で動かす・消す・替える物が書いていない。「動：id・画面の字、…」の一行を足す（画面を変えない紙は「動：無し」）']
    if na[0].startswith('無し'): return []
    m = re.search(r'^[-・ ]*検[：:].*?(\d+) ?か所', t, re.M)
    if not m or int(m[1]) != len(hit): return [f'動かす物を見ている検査は {len(hit)} か所（panel-check.js の {"・".join(str(i) for i, _ in hit[:40])} 行）。読んでから「検：… {len(hit)} か所」と、合わせ方を書く']
    return []
def han(t):   # 錠「版」（12-29 20:20 本人・優先）：公開に出す紙は、版の番号を上げると書いてあるか。pre-commit は panel.html・koushu-handan.html を入れる commit に版の上げを求める
    if not re.search(r'push-mine|公開の|押し直', t) or not re.search(r'panel\.html|parts/panel|パネル|panel-core|koushu-handan\.html|本体', t): return []
    ng = []; t = re.sub(r'「[^」\n]*」', '', t)   # 引いた字（前の紙の言葉）は見ない
    if re.search(r'版(の番号)?[はを][^。\n]{0,12}(のまま|上げない|上げなくて|変えない)', t): ng.append('版を上げないと書いている。panel.html・koushu-handan.html を入れる commit は、小さい直しでも版を上げないと門（.githooks/pre-commit）で止まる')
    if not re.search(r'版(の番号)?[をはの][^。\n]{0,16}(上げ(?!な)|揃え|\d{3,4})', t): ng.append('版の番号を上げると書いていない（門 .githooks/pre-commit を読んでから書く）')
    return ng
def douji(t):   # 錠「同時」（12-30 21:54 本人・優先）：何人も動く台の仕組みを作る・直す紙は、本物の人数で同時に動かす試しと、無駄の数え方を先に書く
    #   人数は ninzu.txt（二代目が今同時に働く数。増やしたら書き替える）。当たるかは題だけで見る
    if not re.search(r'二代目|一代目|二台|見張り|台本|作業場|働き手|台帳|錠|hook|仕組み|列|ぶつか|止まり', t.split('\n')[0]): return []
    n = int(open(os.path.join(KOKO, 'ninzu.txt')).read()); ng = []
    m = re.search(r'^[-・ ]*同[：:](.*)$', t, re.M)
    if not m: return [f'同時に動かす試しが書いていない。「同：{n}人同時で二回」の形の一行を足す（同時に動かない物は「同：無し（訳）」）']
    if re.match(r' *無し（.{4,}）', m[1]): pass
    else:
        k = re.search(r'(\d+) ?人同時', m[1])
        if not k or int(k[1]) < n: ng.append(f'「同：」の人数が、今働く {n} 人に足りない')
    if not re.search(r'^[-・ ]*無駄[：:].*(数|回|分|秒)', t, re.M): ng.append('無駄の数え方が書いていない。「無駄：入れた後に、何（止まり・待ち・打ち直し・やり直し）をいつ数えるか」の一行を足す')
    return ng
NOKORI = os.path.join(KOKO, 'nokori.tsv')
NOKO_JI = r'使えない|塞が|書きかけ|気になる所|^#+ *残り|MARK: TOCHUU|取られ|待ち続け'
def kaeri():
    ls = [f for f in git('ls-tree', '--full-tree', '-r', '--name-only', 'origin/nidaime', 'kekka/').split('\n') if f.endswith('.md')]
    kizami = set(git('log', '--since=3 hours ago', '--format=', '--name-only', 'origin/nidaime', '--', ':/kekka').split('\n'))
    return [f for f in ls if f in kizami and '読むだけ' not in f and not os.path.basename(f).startswith('w1246')]
def nokori(muke=True):   # 錠「残り」（12-31 20:06 本人・優先）：直近3時間の返りに出ている残り・塞がりを、今の話に当てて一件ずつ判じるまで、紙も枠も貼る物も出さない
    zumi = {x[1] for x in yomu(NOKORI) if len(x) > 2 and len(x[2]) >= 6}; r = []
    for f in kaeri():
        b = os.path.basename(f)
        if b in zumi: continue
        h = [l.strip()[:200] for l in git('show', 'origin/nidaime:' + f).splitlines() if re.search(NOKO_JI, l)]
        if h:
            r.append(f'返り {b} の残りをまだ判じていない')
            if muke: print('==', b); print('\n'.join('   ' + x for x in h[:8]))
    return r
def hanjiru(b, wake):
    if len(wake) < 6: print('今の話に効くか・効かないかと、その訳を書く'); return 1
    if not git('ls-tree', '--full-tree', 'origin/nidaime', 'kekka/' + b).strip(): print('その返りが無い'); return 1
    open(NOKORI, 'a', encoding='utf-8').write(f'{ima_s()}\t{b}\t{wake}\n'); print('書いた'); return 0
def tsuzuki(t):   # 錠「続」（12-31・同じ頼み）：「続：N」は N が OWARI になるまで取られない。途中で返った紙や無い番号を待つと、30分で台が再起動する
    ng = []
    for n in re.findall(r'^[-・ ]*続[：:] *(\d+)', t, re.M):
        ls = [os.path.basename(f) for f in git('ls-tree', '--full-tree', '-r', '--name-only', 'origin/nidaime', 'kekka/', 'shigoto/').split('\n') if os.path.basename(f).startswith(n + '-')]
        if not ls: ng.append(f'続：{n} の紙が無い'); continue
        for b in sorted(set(ls)):
            k = git('show', 'origin/nidaime:kekka/' + b) if git('ls-tree', '--full-tree', 'origin/nidaime', 'kekka/' + b).strip() else ''
            if k and 'MARK: TOCHUU' in k.strip().splitlines()[-1] and not any(x.startswith(b[:-3] + '-tsuzuki-') for x in ls): ng.append(f'{b} は途中で返っている。続：を書くと誰も取らない。紙の名を {b[:-3]}-tsuzuki-1.md にする')
    return ng
TASHI_JI = r'\d+ ?秒[^。]{0,8}待|(終わっ|済ん|空い|切れ|はけ)(て|た|だ|で|たら)?(から|後(に|で|、)|のを待)|(途中|間)(は|、)[^。]{0,14}待つ|除く|除き|除外|数えない|見なさない|ただし|(の|た|る|い)(時|場合)(は|だけ)|一回(のまま|だけ|まで)|以外|例外|見送|(最優先|マシマシ)[^。、]{0,4}は移さ|これから作る物として'   # 終わりの二つは 1-1 23:36 のすり抜け（悪い例10・11）
def jouken(t):   # 錠「足した条件」（12-31 22:03 本人・優先）：仕組みを作る・直す枠と紙は、本人の言葉に無い条件を足していないと書く。足すなら、本人に聞いた刻を書く
    if not re.search(r'二代目|一代目|三代目|二台|再起動|見張り|台本|作業場|働き手|台帳|錠|hook|仕組み|列|ぶつか|止ま', t.split('\n')[0]): return []
    m = re.search(r'^[-・ ]*条件[：:](.*)$', t, re.M)
    if not m: return ['「条件：」の行が無い。本人の言葉のままなら「条件：本人の言葉のまま・足した物は無し」、足すなら「条件：…（本人に聞いた HH:MM）」と書く']
    kiita = re.search(r'本人に聞いた ?\d\d?:\d\d', m[1]); nashi = re.search(r'足した物は無し', m[1]); ng = []
    if not kiita and not nashi: ng.append('「条件：」が、足した物は無しでも、本人に聞いた刻でもない')
    if not kiita: ng += ['本人の言葉に無い条件らしい字：' + l.strip()[:90] for l in t.split('\n')[1:] if not re.match(r'[-・ ]*(言\d+|見|条件|台|前の返り|本人の頼み|本人の言葉|決め)[：:（]', l) and re.search(TASHI_JI, l)]
    return ng
def sonoato(t, kami_ka):   # 錠「その後」（12-31 22:09 本人・優先）：ひとりでに動く決めは、一回動いた後に同じ様子が続いたらどうなるかを、30分・1時間・2時間で書く
    b = '\n'.join(l for l in t.split('\n') if not re.match(r'[-・ ]*(言\d+|見|前の返り|本人の(頼み|言葉).*)[：:]', l))
    if not re.search(r'(止まっ|空い|落ち|切れ|無かっ|過ぎ|超え|越え)[^\n]{0,12}(たら|時も?|ら)[^\n]{0,24}(再起動|鳴ら|起こす|起こし|送る|走らせ)|\d+ ?(分|時間|日)(おき|ごと)に|毎(分|時|日|朝|晩|週|月)[^\n]{0,16}(動かす|走らせ|起こす|鳴らす|送る)|自動で[^\n]{0,16}(再起動|起こす|鳴らす|送る|消す)', b): return []
    m = re.search(r'^[-・ ]*後[：:](.*)$', t, re.M)
    if not m: return ['ひとりでに動く決めなのに「後：」の行が無い。一回動いた後に同じ様子が続いたら、30分・1時間・2時間でそれぞれどうなるかを書く']
    ng = [f'「後：」に {w} 続いた時が書いていない' for w in ('30分', '1時間', '2時間') if w not in m[1]]
    if kami_ka and not re.search(r'早回し', t): ng.append('写しで時間を早回しして、動いた回数を数える試し（早回し）が書いていない')
    return ng
TOI = os.path.join(KOKO, 'toi.tsv')
JIBUN = lambda l: re.match(r"\d+\. 枠 ?\d+[:：](?!.*(\byou\b|\?))[ -~]+$", l.strip()) or re.match(r"\d+\. (?!.*(\byou|\?|paste|approve|allow|decide))[ -~]+$", l.strip(), re.I) or re.search(r'(着手します|待っています|見ます|閉じます|取ります|書きます|続けます|外します|出します|押します)。?\s*$|→[^→]*札\s*$|控えへ移す（作法\d+）\s*$|(結果|戻り)の?待ちです。?\s*$|札に書いて出す|直す。?\s*$|札を出す。?\s*$|commit する。?\s*$', l) and not re.search(r'あなた|本人|(?<!人)手待ち|よい|いいか|ですか|？|\?|貼|打つ|打って|足すこと|許し', l)   # 一代目が自分で続ける物は問いではない
def toi_more():   # 錠「問い」（12-31 22:12 本人・優先）：一代目が本人の答えを待っている物で、一覧 toi.tsv に載っていない物を出す
    t = git('show', 'origin/main:last-reply.txt'); m = re.search(r'^残り ?\d+ ?件[^\n]*\n(.*?)(\n\n|\Z)', t, re.M | re.S)
    if not m: return []
    nori = ' '.join(x[2] for x in yomu(TOI) if len(x) > 4)
    return ['一代目の問いが一覧に載っていない：' + l.strip()[:120] for l in m[1].split('\n') if re.match(r'\d+\. ', l) and not JIBUN(l) and not any(n in nori for n in re.findall(r'(?:枠 ?|[Ff]rame |[（・])(\d{3,})', l) or ['-'])]
def toi():
    git('fetch', '-q', 'origin'); r = toi_more(); a = [x for x in yomu(TOI) if len(x) > 4 and x[4] == '待ち']
    print(f'答え待ち {len(a)}件'); print('\n'.join('  ' + '｜'.join((x[0], x[1], x[2], x[3])) for x in a)); print('\n'.join(r)); return 1 if r else 0
def toi_tasu(moto, bun):
    x = yomu(TOI); n = max([int(y[0]) for y in x] or [0]) + 1
    open(TOI, 'a', encoding='utf-8').write(f'{n}\t{ima_s()}\t{moto}\t{bun}\t待ち\t\n'); print('載せた', n); return 0
def toi_kotae(n, kotoba):   # 消すのは本人の答えの言葉が在る時だけ。行は残し、済みにする
    x = yomu(TOI); h = [y for y in x if y[0] == n]
    if not h or len(kotoba.strip()) < 2: print('番号が無いか、本人の言葉が無い'); return 1
    h[0][4] = '済み'; h[0][5:] = [f'{ima_s()} 本人「{kotoba.strip()}」']
    open(TOI, 'w', encoding='utf-8').write(''.join('\t'.join(y) + '\n' for y in x)); print('済みにした', n); return 0
NAZASHI = re.compile(r'一代目だけ|二代目だけ|ichidai-dake|(この|その)?(枠|紙|仕事)は[一二]代目へ|^- 台[：:]', re.M)
def nazashi(f):   # 錠「名指し」（1-1 09:49 本人・優先・例外なし）：仕事は台を決めずに共通の列へ。橋に書く枠は一代目にしか届かないので、もう送れない
    b = os.path.basename(f); t = open(os.path.join(KOKO, f), encoding='utf8').read(); ng = []
    if not re.match(r'w\d{4}-[a-z0-9-]+\.md$', b): ng.append('紙の名が w<枠4桁>-….md でない。この名でないと列に入らない')
    for l in t.split('\n'):
        if not re.match(r'[-・ ]*(言\d+|見|本人の言葉)', l) and NAZASHI.search(l): ng.append('台を名指ししている：' + l[:80])
    return ng

OKURI_KIME = os.path.join(KOKO, 'okuri-kime.txt')   # 送る時の決め（本人の言葉つき）
def kimeue(t):   # 錠「決めが上」（1-1 10:04 本人・優先「ああ、それ下に置いて」）：送る前に決めを開いて全部出す。紙には、その決めの言葉と、自分の判断を書く。自分の判断は「無し」だけ（10:07 に、小さい事も決めない形へ）
    k = open(OKURI_KIME, encoding='utf-8').read(); print('送る時の決め：\n' + k.strip()); ng = []
    m = re.search(r'^- 決め：「([^」]{4,})」[ 　]*$', t, re.M); j = re.search(r'^- 自分の判断：(.+)$', t, re.M)
    if not m or '「' + m[1] + '」' not in k: ng.append('「- 決め：「…」」の行が無いか、送る時の決めに無い言葉')
    if not j: ng.append('「- 自分の判断：」の行が無い')
    elif j[1].strip() != '無し': ng.append('センコは小さい事も決めない。判断は消して、決めに無い細かい事は取った台に任せる：' + j[1][:60])   # 1-1 10:07 本人・優先「小さいこともダメだ。」「クロードコードの方で判断してやってくれるだろ、仕事の方は。」
    if not re.search(r'^- 細かい事：取った台が決める[ 　]*$', t, re.M): ng.append('「- 細かい事：取った台が決める」の行が無い')
    return ng
def kami(f):
    _k = kimeue(open(f, encoding='utf-8').read())
    if _k: print('\n'.join('    ' + x for x in _k) + '\n置かない（錠「決めが上」）'); tome('決めが上'); return 1
    _n = nazashi(f)
    if _n: print('\n'.join('    ' + x for x in _n) + '\n置かない（錠「名指し」）'); return 1
    git('fetch', '-q', 'origin'); t = open(f, encoding='utf-8').read()
    if '読むだけ' in t.split('\n')[0]: ng = [] if '何も変え' in t else ['読むだけの紙なのに「何も変えない」が書いていない']
    else:
        ng = mita(t); tk = te_no_koku(t); hn = han(t); kn = ken(t); dj = douji(t); tz = tsuzuki(t); nk = nokori(); jk = jouken(t); sa = sonoato(t, True); tm = toi_more(); te = te_kami(t); mt = moto(t); ng += tk + hn + kn + dj + tz + nk + jk + sa + tm + te + [x[1] for x in mt]; ka = koe_an(t, os.path.dirname(os.path.abspath(f))); it = ireta(t); kk = katakoto_waku(t, re.findall('「(.*?)」', '\n'.join(l for l in t.split('\n') if re.match(r'[-・ ]*本人の(頼み|言葉)', l)))); ng += ka + it + kk
        if kk: tome('片言')
        if it: tome('入った物')
        if ka: tome('声の案')
        if not ng:
            nj = nejire(t); ng += nj
            if nj: tome('ねじれ')
        for x in {x[0] for x in mt}: tome(x)
        if te: tome('要らない手')
        if tm: tome('問い')
        if sa: tome('その後')
        if jk: tome('足した条件')
        if tz: tome('続')
        if nk: tome('残り')
        if dj: tome('同時')
        if kn: tome('検')
        if hn: tome('版')
        if tk: tome('手の刻')
    for x in ng: print('   ', x)
    if ATO_T: print('\n'.join(ATO_T))
    if ng: print('置かない'); return 1
    if len(open(f, encoding='utf-8').read()) < 2000: print('OK：2000字未満。sha256 では送れない。本文を直に書いて置き、置けたのを git で見る'); return 0
    print(f'sha256:{hashlib.sha256(open(f, "rb").read()).hexdigest()}:{os.path.abspath(f)}'); return 0
TE_LOG = os.environ.get('OKUTTA_TE') or os.path.join(KOKO, 'te.tsv')   # 刻 台 指紋 見張りの字
MIHARI = r'settings(\.local)?\.json|hooks?[-\\/]|\.githooks|permissions|autoMode|block-wait|push-mine\.ps1|tome-issho|tome-kiroku|sumi-gate|secret-gate|pre-push|pre-commit|shomei|署名|gh auth'
def te_kami(t):   # 錠「要らない手」（12-31 22:37 本人・優先）：本人に貼らせる紙と枠は、替える見張りの名が書いてある時だけ出せる。見張りに触らない直しは台が自分で入れる
    b = '\n'.join(l for l in t.split('\n') if not re.match(r'[-・ ]*(言\d+|見|条件|前の返り|本人の(頼み|言葉).*)[：:（]', l))
    b = re.sub(r'(本人に)?貼ら(せ|ず)[^\n。]{0,8}|貼るの(を|は)?(一回|無し)|本人の一日一回の貼りに回す', '', b)
    if not re.search(r'本人[^\n。]{0,30}貼(る|って|り)|貼る一行[^\n。]{0,20}(作|出|足|直)', b): return []
    m = re.search(r'^[-・ ]*見張り[：:](.*)$', t, re.M)
    if not m: return ['本人に貼らせる物なのに「見張り：」の行が無い。替える見張りの名を書く。見張りに触らないなら、本人に貼らせず台が自分で入れる形に書き直す']
    if not re.search(MIHARI, m[1]): return ['「見張り：」に書いた物が見張りの字でない。台が自分で入れる形に書き直す：' + m[1].strip()[:60]]
    return []
def te_haru(f, t, dai):   # 同じ錠の、貼る一行を出す所：台本が見張りの字を本当に触っているか
    al = t + '\n' + '\n'.join('\n'.join(l for l in open(x, encoding='utf-8', errors='replace').read().split('\n') if not re.match(r'\s*(#|//)', l)) for x in dai)
    hit = sorted({m.group(0) for m in re.finditer(MIHARI, al)})
    if not hit: return ['見張りの字を触っていない。本人に貼らせず、台が自分で入れる紙にする'], ''
    kyo = ima_s()[:10]; mae = [x for x in yomu(TE_LOG) if len(x) > 2 and x[0].startswith(kyo) and x[1] == '貼' and x[2] != yubi(f)]
    if mae: print(f'（今日はもう {len(mae)} 回貼ってもらっている。束ねられる物は束ねる。どうしても要る物は出してよい）')   # 一日一回で止める条件は、本人の言葉に無いので外した（12-31 22:4x）
    return [], '・'.join(hit)
KIME = os.environ.get('OKUTTA_KIME') or os.path.join(KOKO, 'kime-kotoba.txt')   # 前から生きている本人の言葉（手元だけ。公開の枝へ押さない）
ITSUMO = r'断られ|timeout|--no-verify|reset --hard|settings\.json|~/\.claude|hook|MARK|stable|検査は緩めない|(ファイル|物)(は|に|には)?(消さ|触ら)ない|書き方は使わない|再起動は(させ|し)ない'   # いつもの守り
SASHIZU = r'(する|外す|入れる|取る|消す|足す|見る|並べる|作る|送る|閉じる|始める|直す|分ける|数える|書く|しない|止める|残す)[。]?$'
def moto_aru(l, koto):   # 行の終わりの（言：「…」）か（決：「…」）が、本当に本人の言葉に在るか
    m = re.search(r'（(言|決)[：:]「([^」]{4,})」）[。]?\s*$', l)
    if not m: return False
    return m[2] in (koto if m[1] == '言' else open(KIME, encoding='utf-8').read() if os.path.exists(KIME) else '')
def moto(t):   # 錠「元の言葉」（12-31 22:46 本人・優先）：紙のする事と守る事の一行ずつに、元になった本人の言葉が付いていないと置けない
    koto = '\n'.join(l for l in t.split('\n') if re.match(r'[-・ ]*本人の(頼み|言葉)', l)); koto = '\n'.join(re.findall('「(.*?)」', koto)); ng = []; k = ''; suru = 0
    for l in t.split('\n'):
        if l.startswith('## '): k = l[3:].strip(); continue
        if re.match(r'\d+\. ', l) and k.startswith('する事'):
            suru += 1
            q = re.search(r'（(?:言|決)[：:]「([^」]+)」', l); c = re.search(TASHI_JI, re.sub(r'（(言|決)[：:].*$', '', l))
            if q and c and c[0] not in q[1] and not re.search(r'条件[^。]{0,12}(外す|消す)[。]?$', re.sub(r'（(言|決)[：:].*$', '', l).strip()): ng.append(('安全のつもり', f'元の言葉に無い条件「{c[0]}」：' + l[:70]))
            if not moto_aru(l, koto): ng.append(('元の言葉', '元の本人の言葉が付いていない（言：「…」か 決：「…」）：' + l[:70]))
        if re.match(r'[-・] ', l) and k.startswith('守る事') and not re.search(ITSUMO, l) and not moto_aru(l, koto): ng.append(('安全のつもり', 'いつもの守りに無い条件で、元の言葉も無い：' + l[:70]))
        b = re.sub('「.*?」', '', l)
        if MOSI.search(b) and not re.match(r'[-・ ]*(見|条件|本人の(頼み|言葉))', l): ng.append(('もしの備え', '起きていない事への備え：' + l[:70]))
        if re.search(r'(紙|枠) ?\d+[^。\n]{0,8}(の後|の前|より先|済んでから|が済んだら)', b): ng.append(('勝手な順', '言われていない順：' + l[:70]))
    if not suru: ng.append(('元の言葉', '「## する事」に番号の行が無い'))
    return ng
def moto_waku(t, koto):   # 枠の「事：」のうち、やれと書いた行
    ks = '\n'.join(x[2] for x in yomu(koto) if len(x) > 2)
    return ['やれと書いた「事：」に、元の本人の言葉が付いていない：' + l[:70] for l in t.split('\n') if re.match(r'[-・ ]*事[：:]', l) and (any(re.search(SASHIZU, b.strip()) for b in re.sub(r'（(言|決)[：:].*$', '', l).split('。')) and not moto_aru(l, ks))]
NEJI = os.environ.get('OKUTTA_NEJIRE') or os.path.join(KOKO, 'nejire.tsv')   # 指紋 刻 番 合・違 一言（別の働き手が書く）
def sagyou(t):   # 照らす行：紙は「する事」の番号の行と、いつもの守りに無い守る事。枠は「事：」「守：」「終：」
    k = ''; r = []
    for l in t.split('\n'):
        if l.startswith('## '): k = l[3:].strip(); continue
        if (re.match(r'\d+\. ', l) and k.startswith('する事')) or (re.match(r'[-・] ', l) and k.startswith('守る事') and not re.search(ITSUMO, l)) or re.match(r'[-・ ]*(事|守|終)[：:]', l): r.append(re.sub(r'^(\d+\.|[-・]) *', '', l).strip())
    return r
def nejire_kami(t, koto):   # 別の働き手に読ませる字。こちらの訳や見込みは入れない
    kw = '\n'.join(l for l in t.split('\n') if re.match(r'[-・ ]*(本人の(頼み|言葉)|訊いた事|言\d+)', l))
    return '本人の言葉：\n' + kw + '\n\n頼む行：\n' + '\n'.join(f'{i}. {l}' for i, l in enumerate(sagyou(t), 1))
def nejire_yubi(t): return hashlib.sha256(nejire_kami(t, '').encode()).hexdigest()[:16]
def nejire_dasu(f):
    t = open(f, encoding='utf-8').read(); print('指紋 ' + nejire_yubi(t) + '\n' + nejire_kami(t, '')); return 0
def nejire_kaku(yu, ban, han, wake):
    if han not in ('合', '違') or not re.fullmatch(r'[0-9a-f]{16}', yu) or not ban.isdigit() or len(wake.strip()) < 4: print('形が違う'); return 1
    open(NEJI, 'a', encoding='utf-8').write(f"{yu}\t{ima_s()}\t{ban}\t{han}\t{wake.strip()[:120]}\n"); print('書いた'); return 0
ATO_T = []
def nejire(t):   # 錠「ねじれ」（12-31 22:49 本人・優先）：本人の言葉と頼む行だけを別の働き手が読み、全部の行が「合」の時だけ出せる。字が一つでも替われば読み直し
    y = nejire_yubi(t); r = {}
    for x in yomu(NEJI):
        if len(x) > 4 and x[0] == y: r.setdefault(x[2], []).append((x[3], x[4]))
    ng = []
    for i, l in enumerate(sagyou(t), 1):
        q = r.get(str(i))
        if not q: ATO_T.append(f'後で照らす（出すのは止めない） {i}：' + l[:60])   # 1-1 02:25 本人・優先：照らしは送った後にする。頼まれた事を待たせない
        elif any(a == '違' for a, _ in q): ng.append(f'言葉の意味と違う {i}：' + l[:50] + '｜' + [b for a, b in q if a == '違'][0][:60])
    return ng
def niteru(a, b):
    g = lambda z: {z[i:i+2] for i in range(len(z) - 1)}; x, y = g(re.sub(r'（(言|決)[：:].*$|[\s。、「」`]', '', a)), g(re.sub(r'（(言|決)[：:].*$|[\s。、「」`]', '', b))
    return len(x & y) / max(1, min(len(x), len(y)))
def koe_an(t, d):   # 錠「声の案」（同じ頼み）：声で出した案は、一行ずつ本人の言葉が付くかを照らす。付かない行は消し、消した行が紙や枠に戻っていれば止める
    m = re.search(r'^[-・ ]*声の案[：:] *(.*)$', t, re.M)
    if not m: return ['「声の案：」の行が無い。声で案を出していなければ「声の案：無し」、出していれば案を一行ずつ書いた紙の名を書く']
    if m[1].strip() == '無し': return []
    f = os.path.join(d, m[1].strip())
    if not os.path.exists(f): return ['声の案の紙が無い ' + m[1].strip()]
    koto = '\n'.join(re.findall('「(.*?)」', '\n'.join(l for l in t.split('\n') if re.match(r'[-・ ]*(本人の(頼み|言葉)|言\d+)', l)))); ng = []
    for a in [z.strip() for z in open(f, encoding='utf-8').read().split('\n') if z.strip()]:
        if moto_aru(a, koto): continue
        for l in sagyou(t):
            if niteru(a, l) >= 0.5: ng.append('声の案のうち、本人の言葉が付かずに消した行が戻っている：' + a[:40] + '｜' + l[:50])
    return ng
IRETA = os.environ.get('OKUTTA_IRETA') or os.path.join(KOKO, 'ireta.tsv')   # 刻 名 合・違 足された物 訳（別の働き手が書く）
IRETA_NAOSHI = os.environ.get('OKUTTA_IRETA_NAOSHI') or os.path.join(KOKO, 'ireta-naoshi.tsv')   # 刻 名 悪い例の番 本人に言った字
WARUI = os.environ.get('OKUTTA_WARUI') or os.path.join(KOKO, 'warui.tsv')   # 番 元の本人の言葉 すり抜けた行
IRETA_HAJIME = '2026-12-31 22:00 +0900'
def ireta_na():   # 照らす物：二代目の返り（番号の紙・読むだけは除く）と、一代目が枠の札を書いた返事
    r = []
    for f in sorted(set(git('log', 'origin/nidaime', '--since=' + IRETA_HAJIME, '--diff-filter=A', '--name-only', '--format=', '--', ':(top)kekka').split())):
        b = os.path.basename(f)
        if re.match(r'w1\d{3}-', b): b = re.sub(r'-tsuzuki-\d+\.md$', '.md', b)   # 1-1 23:3x：列の紙（w1264-… の形）が一枚も載っていなかった。続きは元の一枚にまとめる
        if b in r: continue
        if re.match(r'\d{4}-|w1\d{3}-', b) and git('ls-tree', '--full-tree', 'origin/nidaime', 'shigoto/' + b).strip() and '読むだけ' not in git('show', 'origin/nidaime:shigoto/' + b).split('\n')[0]: r.append(b)
    for c in git('log', 'origin/main', '--since=' + IRETA_HAJIME, '--format=%h', '--', ':(top)last-reply.txt').split():
        m = re.search(r'^件名: *枠 ?(\d+)[^\n]*札', git('show', c + ':last-reply.txt'), re.M)
        if m and '枠' + m[1] not in r: r.append('枠' + m[1])
    return r
def ireta_dasu(na):   # 働き手に読ませる字：本人の言葉と、入った物の返りだけ。こちらの訳は渡さない
    import glob
    if na.startswith('枠'):
        n = na[1:]; k = [x[2] for f in sorted(glob.glob(os.path.join(KOKO, f'kotoba-{n}*.txt'))) for x in yomu(f) if len(x) > 2]
        b = next((git('show', c + ':last-reply.txt') for c in git('log', 'origin/main', '--since=' + IRETA_HAJIME, '--format=%h', '--', ':(top)last-reply.txt').split() if re.search(r'^件名: *枠 ?' + n + r'\D', git('show', c + ':last-reply.txt'), re.M)), '')
        print('本人の言葉：\n' + '\n'.join('「' + x + '」' for x in dict.fromkeys(k)))
    else:
        t = git('show', 'origin/nidaime:shigoto/' + na)
        ks = [f for f in git('ls-tree', '-r', '--full-tree', '--name-only', 'origin/nidaime', 'kekka').split() if re.match(re.escape(na[:-3]) + r'(-tsuzuki-\d+)?\.md$', os.path.basename(f))]
        b = '\n\n'.join(git('show', 'origin/nidaime:' + f)[:9000 // max(1, len(ks)) + 3000] for f in ks)
        print('本人の言葉：\n' + '\n'.join(l for l in t.split('\n') if re.match(r'[-・ ]*(本人の(頼み|言葉)|訊いた事|条件)', l)))
    print('\n入った物の返り：\n' + b[:20000]); return 0
def ireta_kaku(na, han, tashi, wake):
    if han not in ('合', '違') or len(wake.strip()) < 4 or (han == '違' and len(tashi.strip()) < 4): print('形が違う'); return 1
    open(IRETA, 'a', encoding='utf-8').write(f'{ima_s()}\t{na}\t{han}\t{tashi.strip()[:160]}\t{wake.strip()[:160]}\n'); print('書いた'); return 0
def warui_tameshi():   # すり抜けた行を全部、今の錠に掛ける。止まらない物の番を返す
    nuke = []
    for x in yomu(WARUI):
        if len(x) < 3: continue
        t = f'# 紙 1：試し\n- 本人の言葉：「{x[1]}」\n- 声の案：無し\n## する事\n1. {x[2]}（言：「{x[1]}」）\n'
        if not moto(t) and not any('言葉の意味と違う' in z for z in nejire(t)): nuke.append(x[0])
    return nuke
def warui_dasu(ban):   # 字の錠で止まらない悪い例を、ねじれの働き手に読ませる紙にする
    for x in yomu(WARUI):
        if x[0] == ban: print(f'# 紙 1：試し\n- 本人の言葉：「{x[1]}」\n- 声の案：無し\n## する事\n1. {x[2]}（言：「{x[1]}」）'); return 0
    print('その番は無い'); return 1
def ireta_naosu(na, koto, gyou, itta):   # すり抜けを悪い例に足す。今の錠で止まるようになるまで、直ったことにしない
    r = yomu(WARUI); ban = next((x[0] for x in r if len(x) > 2 and x[1:3] == [koto, gyou]), None)
    if len(itta.strip()) < 8: print('本人に言った字を書く'); return 1
    if not ban:
        ban = str(len(r) + 1); open(WARUI, 'a', encoding='utf-8').write(f'{ban}\t{koto}\t{gyou}\n')
    if ban in warui_tameshi(): print(f'悪い例 {ban} を、今の錠がまだ通す。錠を直すまで直ったことにしない'); return 1
    open(IRETA_NAOSHI, 'a', encoding='utf-8').write(f'{ima_s()}\t{na}\t{ban}\t{itta.strip()[:200]}\n'); print('直った'); return 0
def ireta(t=''):   # 錠「入った物」（12-31 22:52 本人・優先）：入った物を別の働き手が本人の言葉と照らすまで、足しが見つかれば錠を直して本人に言うまで、次の紙も枠も出せない
    han = {}
    for x in yomu(IRETA):
        if len(x) > 4: han[x[1]] = x
    nao = {x[1] for x in yomu(IRETA_NAOSHI) if len(x) > 3 and x[1] in han and x[0] >= han[x[1]][0]}   # 後からまた「違」が付いた物は、前の直しでは通さない（1-1 01:08）
    menjo = set(re.findall(r'^[-・ ]*直し[：:] *(\S+)', t, re.M)); ng = []
    if any(b in han and han[b][2] == '違' and b not in nao for b in menjo): return []   # すり抜けを外す紙と枠そのものは通す（二つ在っても互いに塞がない）
    for b in ireta_na():
        if b not in han: ATO_T.append(f'後で照らす（出すのは止めない） {b}') if t else ng.append(f'入った物をまだ照らしていない {b}')
        elif han[b][2] == '違' and b not in nao: ng.append(f'言われていない物が入っている {b}：{han[b][3][:70]}')
    return ng + [f'悪い例 {x} を今の錠が通す' for x in warui_tameshi()]
KUSE = (('もしの備え', ('もしの備え', 'もし')), ('安全のつもり・勝手な条件', ('安全のつもり', '足した条件')), ('勝手な順', ('勝手な順', '順')), ('頭の中の形で作る', ('現実を見ていない', '検', '版')), ('元の言葉が無い', ('元の言葉', 'ねじれ', '声の案', '余り', '言葉', '隠し（札の無い行）')), ('本人の手に回す', ('要らない手', '手の刻')))
def kuse(hi):   # 余計な足しの元になる癖を、一日ごとに数える。止めた数だけで、すり抜けた数は帳面に手で書く
    r = [x for x in yomu(TOMELOG) if len(x) > 2 and x[0].startswith(hi)]
    for na, ks in KUSE: print(f'{hi}\t{na}\t止めた {sum(x[2] in ks for x in r)}')
    return 0
KATALOG = os.environ.get('OKUTTA_KATAKOTO') or os.path.join(KOKO, 'katakoto.tsv')   # 刻 する事 本人の言葉 何を 通・止
YAMERU = r'やめ(ろ|て|る|と|な)|止め(ろ|て|と)|とめろ|とめて|書くな|動くな|送るな|出すな|取り(消|やめ)|いらない|要らない|なくて(も)?いい|ストップ|中止'
KATA_KOTO = {'止める': YAMERU, '戻す': r'戻(せ|し|す)|消(せ|し|す)|取り消', '始める': r'(書|行|聞|置)(け|い)|送(れ|っ)|入れ(ろ|て)|作(れ|っ)|直(せ|し)|や(れ|っ)|調べ(ろ|て)|見(ろ|て)|出(せ|し)|変え(ろ|て)|足(せ|し)'}
def nani_aru(nani, k): return bool({c for c in re.findall(r'[一-龥]', nani)} - set('止戻始事物件今全部中') & set(k) or any(w in k for w in re.findall(r'[ァ-ヶー]{2,}|[A-Za-z0-9]{2,}', nani)))
def katakoto(suru, k, nani):   # 錠「片言」（12-31 23:29 本人・優先）：あやふやな一言では、止めない・戻さない・始めない。何をするかが本人の言葉に入っている時だけ通す
    if suru == '止める' and nani == '全部' and TOMERU.search(k): return True   # 「やめろ」「止めろ」は全部の意味（決めの6番・12-28）
    if suru == '始める' and (SAI.search(k) or YUU.search(k) or ATO.search(k) or SONOTA.search(k)): return True   # 案への段の返事
    return bool(re.search(KATA_KOTO[suru], k)) and nani_aru(nani, k)
def ugokasu(suru, k, nani):
    if suru not in KATA_KOTO or not nani.strip(): print('する事は 止める・戻す・始める。何をを書く'); return 1
    ok = katakoto(suru, k, nani)
    open(KATALOG, 'a', encoding='utf-8').write('\t'.join((ima_s(), suru, k.replace('\t', ' '), nani, '通' if ok else '止')) + '\n')
    if ok: print(f'通った：{nani}を{suru}'); return 0
    tome('片言'); print(f'何を{suru}かが、本人の言葉に入っていない。今やっている事をそのまま続け、言葉に入るまで待つ：「{k}」'); return 1
TORI = re.compile(r'(取りやめ(る|にする)?|取り消す|中止する|元に戻す)(?=[。、（ ]|$)')
def katakoto_waku(t, koto):   # 枠と紙：取りやめる・元に戻す行は、本人の言葉に何をやめるかが入っている時だけ
    ng = []
    if re.search(r'^[-・ ]*直し[：:] *\S', t, re.M): return ng   # 自分の足しを外す紙と枠は、22:52 の本人の言葉で通る
    for l in t.split('\n'):
        b = re.sub('「.*?」|（(言|決)[：:].*$', '', l)
        if not re.match(r'[-・ ]*(事[：: ]|\d+\. )', l) or not TORI.search(b): continue
        su = '戻す' if '戻す' in b else '止める'
        if not any(katakoto(su, k, TORI.sub('', b)) for k in koto): ng.append('何をやめるかが、本人の言葉に入っていない：' + l[:70])
    return ng
HIKAE = os.environ.get('OKUTTA_TAMESHI') or os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tameshi.tsv')
def yubi(f): return hashlib.sha256(open(f, 'rb').read().rstrip(b'\n')).hexdigest()
def tamesu(f, cmd):
    import datetime
    a = yubi(f); c = subprocess.run(cmd).returncode
    if c or yubi(f) != a: print(f'試しが通っていない（{c}）。控えない'); return 1
    open(HIKAE, 'a', encoding='utf-8').write(f"{a}\t{datetime.datetime.now():%Y-%m-%d %H:%M}\t{' '.join(cmd)[:120]}\n"); print('試しが通った。控えた'); return 0
def haru(f, dai=()):
    t = open(f, encoding='utf-8').read().rstrip('\n'); ng = []
    if yubi(f) not in (open(HIKAE, encoding='utf-8').read() if os.path.exists(HIKAE) else ''): ng.append('試しで通した字と違う（tamesu を通す）')
    if not t.startswith('! '): ng.append('頭が「! 」でない（一文字目は ' + repr(t[:1]) + '）')
    if '\n' in t: ng.append('一行でない')
    for x in dai:
        if os.path.basename(x) not in t: ng.append('枠がその台本を呼んでいない ' + x)
    if not any('kekka/' in z for z in [t] + [open(x, encoding='utf-8', errors='replace').read() for x in dai]): ng.append('走った結果を kekka/ へ自分で上げる一段が無い')
    git('fetch', '-q', 'origin'); nk = nokori(); ng += nk
    if nk: tome('残り')
    tn, hit = te_haru(f, t, dai); ng += tn
    if tn: tome('要らない手')
    if ng: print('\n'.join(ng)); print('出さない'); return 1
    if not any(len(x) > 2 and x[2] == yubi(f) for x in yomu(TE_LOG)): open(TE_LOG, 'a', encoding='utf-8').write(f'{ima_s()}\t貼\t{yubi(f)}\t{hit}\n')
    print('```\n' + t + '\n```'); return 0
def terasu(f, h, dai=()):
    if haru(f, dai): return 1
    t = open(f, encoding='utf-8').read().rstrip('\n'); w = re.findall(r'^```[^\n]*\n(.*?)\n```', open(h, encoding='utf-8').read(), re.M | re.S)
    if w != [t]: print(f'返事の枠が試した物と違う（枠 {len(w)} 個）。出さない'); return 1
    print('一字ずつ同じ'); return 0
HORI = os.path.join(KOKO, 'hori-kotoba.tsv')
def utsushi(t):   # 錠「写し」（12-30 00:36 本人・優先）：掘り出しを起こす枠は、残りの言葉と本数が、決めた表（hori-kotoba.tsv）と一字も違わない時だけ送れる
    b = [l for l in t.splitlines() if not re.match(r'[-・ ]*言\d+[：:]', l)]; bt = '\n'.join(b)
    if not re.search(r'horidashi\.yml|(掘り|掘りの言葉|掘り出し).{0,20}(起こす|に直す)', bt): return []
    ko = [x[0] for x in yomu(HORI) if len(x) > 1 and x[1] == '残']; ng = []
    if not ko: return ['決めた言葉の表 hori-kotoba.tsv に残りが無い。先に表へ書く']
    ng += [f'英語が入っていない言葉「{w}」は、英語の置き場に当たらない' for w in ko if not re.search(r'[A-Za-z]{3,}', w)]
    na = [w for w in ko if '「' + w + '」' not in bt]
    if na: ng.append(f'表の残りの言葉が書いていない（{len(na)}本）：' + '・'.join(na))
    n = [int(x) for x in re.findall(r'(\d+) ?本', b[0])] if b else []
    if any(x != len(ko) for x in n) or f'{len(ko)}本' not in bt: ng.append(f'残りの本数が表と違う（表は {len(ko)}本）')
    return ng
def mae(waku, koto):
    d = os.path.dirname(os.path.abspath(waku)); out = {}
    def ng(k, s): out.setdefault(k, []).append(s)
    K = {}
    for l in open(koto, encoding='utf-8'):
        p = l.rstrip('\n').split('\t')
        if len(p) == 3 and p[2].strip(): K[p[0]] = p[2].strip()
    if not K: ng('言葉', '本人の言葉が一つも無い')
    shi = shirushi(waku, koto)
    if '段' not in {x[1] for x in yomu(HAZUSHI)} and not SHIKEN and not any(p.search(v) for v in K.values() for p in (SAI, YUU, ATO, SONOTA)):
        ng('段', '「入れて」だけで段を聞いていない。送る前に「ニンニク入れますか？」と一拍置き、段の名が返るまで送らない（「うん」は段の返事ではない）。本人がニンニクマシ（優先）・ニンニクマシマシ（最優先）・ニンニク少なめ（最終）と足したらその段にする')   # 2026-12-29 本人「入れてって言っちゃうんだよ、その癖で」
    if not shi: ng('印', '印が無いか、道具の決めた印と違う（tsukuru に付けさせる）')
    kiita = re.findall(r'^[-・ ]*訊いた事[：:](.*?)→ *本人「[^」]+」', open(waku, encoding='utf-8').read(), re.M)   # 本人に聞いて返事をもらった形の順は、本人の順と同じに扱う
    kju = {m for v in list(K.values()) + kiita for m in JUN.findall(v)}   # 本人が自分で使った順の言葉は、枠でも使ってよい
    juno = any(JUN.search(v) for v in K.values()); tsukai = {}; ji = 0
    for l in open(waku, encoding='utf-8').read().splitlines():
        if re.match(r'印：(最優先|優先|速さ|その他|最後) *$', l): continue
        if not l.strip() or l.startswith('#'):
            if JUN.search(l) and not juno: ng('順', l)
            continue
        if re.match(r'[-・ ]*(条件|後|見張り|声の案|訊いた事|直し)[：:]', l): continue   # 錠「足した条件」「その後」が見る行
        m = re.match(r'[-・ ]*(言(\d+)|事|無|済|守|終|見|台|別)[：: ](.*)', l)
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
        if tag != '守' and set(JUN.findall(s)) - kju: ng('順', l)
        if MOSI.search(s) and not (n and MOSI.search(K[n])): ng('もし', l)
        if tag == '守': print('見る（守）：', s)
    # 終わりの形：全部済んだ時に、本人の手が何回で、何が動いているか。部品が出来ただけの書き方は通さない
    ow = re.findall(r'^[-・ ]*終[：: ](.*)$', open(waku, encoding='utf-8').read(), re.M)
    if len(ow) != 1: ng('終わりの形', f'「終：」の行が {len(ow)} 本（一本だけ書く）')
    elif not re.search(r'本人の手は\d+回', ow[0]) or not re.search(r'(動く|動いている|使える|見える|聞ける|仕上げる|出る)[。]?$', ow[0]): ng('終わりの形', '「本人の手はN回」と、最後に動く物が書いていない ' + ow[0])
    elif shi == '最優先' and int(re.search(r'本人の手は(\d+)回', ow[0])[1]) > 1: ng('終わりの形', '最優先は本人の手を一回までに、一つにまとめる ' + ow[0])
    if shi == '最優先':   # 最優先は、終わりの形を枠の一番上に書く
        ue = [l for l in open(waku, encoding='utf-8').read().splitlines() if l.strip() and not l.startswith(('#', '印：'))]
        if not ue or not re.match(r'[-・ ]*終[：: ]', ue[0]): ng('終わりの形', '最優先なのに「終：」が一番上に無い')
    if not SHIKEN:
        git('fetch', '-q', 'origin')
        sm = re.findall(r'^[-・ ]*済[：: ](.*)$', open(waku, encoding='utf-8').read(), re.M)
        if not any(re.search(r'(動いた|仕上げた|出た|届いた|見えた|聞けた|使えた).*(見た|読んだ)', x) for x in sm): ng('見届け', '「済：」に、最後の物が動いたのを記録で見る所が無い（例 済：二代目が一つ仕上げたのを記録で見た刻）')
        for x in mita(open(waku, encoding='utf-8').read()): ng('現実を見ていない', x)
        dl = re.findall(r'^[-・ ]*台[：: ](.*)$', open(waku, encoding='utf-8').read(), re.M); nm = nanmai()
        dm = re.search(r'二代目は今日(\d+)枚.*この枠は(一代目|二代目|三代目|二台|三台)', dl[0]) if len(dl) == 1 else None
        if not dm: ng('二代目の枚数を見ていない', f'「台：二代目は今日{nm}枚。この枠は…へ」の行を書く')
        elif int(dm[1]) != nm: ng('二代目の枚数を見ていない', f'書いた数 {dm[1]} と、置き場の数 {nm} が違う')
    for n, c in tsukai.items():
        if c > 1: ng('使い回し', f'言{n} を {c} 回')
    if not tsukai: ng('言葉', '本人の頼みの行が無い')
    for x in ([] if '写し' in {y[1] for y in yomu(HAZUSHI)} else utsushi(open(waku, encoding='utf-8').read())): ng('写し', x)
    if ji > 10 * max(1, sum(len(K[n]) for n in tsukai)): ng('量', f'{ji}字')
    kb = open(d + '/kurabe.md', encoding='utf-8').read(); kf = git('show', 'origin/senko:senko/kurabe.md')
    tn = open(d + '/tanomi.tsv', encoding='utf-8').read(); tf = git('show', 'origin/senko:senko/tanomi.tsv')
    if not (re.search(r'^送る枠: \d+$', kb, re.M) and re.search(r'^鈴の刻: \d{4}-\d\d-\d\d \d\d:\d\d$', kb, re.M)): ng('表の頭', '送る枠・鈴の刻')
    a, b = gyou(kb), gyou(kf)
    ima_n = (re.search(r'^送る枠: (\d+)$', kb, re.M) or [0, ''])[1]
    for n in b:
        if n not in a and n != ima_n: ng('表の行抜け', '枠 ' + n)
    for n, c in a.items():
        if len(c) != 4 or c[2] not in ('先', '後'): ng('表の書き方', '枠 ' + n)
        elif c != b.get(n) and JUN.search(c[3]) and not juno and not any(l.split('\t')[1:2] == [n] and ran(l.split('\t')[3]) == dan(c) for l in tf.splitlines() if l.count('\t') == 4): ng('順', f'比べ表 枠{n} {c[3]}')   # 前に送った時の段と同じなら、足した順ではない
    # 最優先が開いている間は、ほかの枠を一枚も出さない（控えに「済」の行が付くと閉じる）
    aki = {}
    for p in (l.split('\t') for l in tf.splitlines()):
        if len(p) == 5: aki[p[1]] = False if p[3] == '済' else aki.get(p[1], False) or p[3] == '先・最優先'
    for n in (n for n, v in aki.items() if v and n != ima_n and not SHIKEN): ng('最優先が開いている', f'枠 {n} が済むまで、枠 {ima_n} は出せない')
    ka = {p[1] for p in (l.split('\t') for l in tn.splitlines()) if len(p) == 5 and '仕組み' in p[3]}
    shita = False; mdan = 0
    for n, c in a.items():
        if len(c) != 4: continue
        if dan(c) < mdan and dan(c) < 2: ng('並び', f'枠 {n} は{DAN[dan(c)]}なのに、上に無い')
        mdan = max(mdan, dan(c))
        if shikumi(c):
            if shita: ng('並び', f'枠 {n} は仕組みなのに、その他より下')
            if c[2] != '先': ng('並び', f'枠 {n} は仕組みなのに「後」')
        else:
            shita = True
            if n in ka and not c[3].startswith(('済', '取り消し', '後回し')): ng('並び', f'枠 {n} は仕組みの印なのに、表に出ていない')
    ta = [l for l in tn.splitlines() if l not in set(tf.splitlines())]
    if not ta: ng('控え', '頼みの行が足されていない')
    for l in ta:
        p = l.split('\t')
        if len(p) != 5: ng('控え', l); continue
        if JUN.search(('' if shi and p[3] == JI[shi] else p[3]) + p[4]) and not juno: ng('順', '控え ' + l)   # 段の印は、本人の段の言葉と合う事を「段」「印」で見ている（2026-12-29 「ニンニク増し」の優先を順と取り違えた）
        if shi and p[3] != JI[shi]: ng('印', '枠の印と控えの印が違う ' + l)
        kai = sum(1 for x in tn.splitlines() if x[:10] == l[:10] and x.split('\t')[1:2] == [p[1]] and x.split('\t')[2] != '0')
        if kai > 3: ng('重ね', f'枠{p[1]} の足しが今日 {kai} 回')
    if not SHIKEN:
        for l in nokori(): ng('残り', l)
        for l in jouken(open(waku, encoding='utf-8').read()): ng('足した条件', l)
        for l in toi_more(): ng('問い', l)
        for l in te_kami(open(waku, encoding='utf-8').read()): ng('要らない手', l)
        for l in moto_waku(open(waku, encoding='utf-8').read(), koto): ng('元の言葉', l)
        for l in koe_an(open(waku, encoding='utf-8').read(), d): ng('声の案', l)
        for l in nejire(open(waku, encoding='utf-8').read()): ng('ねじれ', l)
        for l in ireta(open(waku, encoding='utf-8').read()): ng('入った物', l)
        for l in katakoto_waku(open(waku, encoding='utf-8').read(), list(K.values())): ng('片言', l)
        for l in sonoato(open(waku, encoding='utf-8').read(), False): ng('その後', l)
        if shi == '最優先':
            for l in open(waku, encoding='utf-8').read().splitlines():
                if not re.match(r'[-・ ]*(言\d+|守)[：: ]', l) and SEKASU.search(l): ng('急かしている', l)
        if shi != '最優先':
            bt = ' '.join(re.findall(r'^[-・ ]*別[：: ](.*)$', open(waku, encoding='utf-8').read(), re.M))
            for n in [n for n in onaji_dai(dai(waku), tf, ima_n) if n not in bt]: ng('同じ件を分けている', f'1時間の内に、同じ台の枠 {n} も出ている。一つにまとめるか、「別：枠 {n} とは…が違う」と書く')
        for x in yomu(JOU):
            if x[1] == '全部' or shi == x[1]:
                for l in open(waku, encoding='utf-8').read().splitlines():
                    if gyou_jou(l, x[2]): ng(x[0], l)
        for k in {x[1] for x in yomu(HAZUSHI)}: out.pop(k, None)
        if out: open(TOMELOG, 'a', encoding='utf-8').write(''.join(f'{ima_s()}\t{ima_n}\t{k}\n' for k in out))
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
    if sys.argv[1:2] and sys.argv[1] in ('mae', 'tsukuru', 'kami', 'tamesu', 'haru', 'terasu', 'tanomu') and tomatteru(): sys.exit(1)
    if len(sys.argv) == 4 and sys.argv[1] == 'mae': print('送らない（錠「名指し」）：橋の枠は一代目にしか届かない。紙 w<枠>-….md にして retsu.sh で共通の列に入れる'); sys.exit(1)
    if len(sys.argv) == 6 and sys.argv[1] == 'tsukuru': sys.exit(tsukuru(*sys.argv[2:]))
    if len(sys.argv) == 2 and sys.argv[1] == 'ireta': git('fetch', '-q', 'origin'); r = ireta(); print('\n'.join(r) or '残り無し'); sys.exit(1 if r else 0)
    if len(sys.argv) == 3 and sys.argv[1] == 'ireta-dasu': sys.exit(ireta_dasu(sys.argv[2]))
    if len(sys.argv) == 6 and sys.argv[1] == 'ireta-kaku': sys.exit(ireta_kaku(*sys.argv[2:]))
    if len(sys.argv) == 6 and sys.argv[1] == 'ireta-naosu': sys.exit(ireta_naosu(*sys.argv[2:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'warui-dasu': sys.exit(warui_dasu(sys.argv[2]))
    if len(sys.argv) == 3 and sys.argv[1] == 'nejire-dasu': sys.exit(nejire_dasu(sys.argv[2]))
    if len(sys.argv) == 6 and sys.argv[1] == 'nejire-kaku': sys.exit(nejire_kaku(*sys.argv[2:]))
    if len(sys.argv) == 5 and sys.argv[1] == 'ugokasu': sys.exit(ugokasu(*sys.argv[2:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'kuse': sys.exit(kuse(sys.argv[2]))
    if len(sys.argv) == 3 and sys.argv[1] == 'tomare': sys.exit(tomare(sys.argv[2]))
    if len(sys.argv) == 3 and sys.argv[1] == 'ugoke': sys.exit(ugoke(sys.argv[2]))
    if len(sys.argv) == 3 and sys.argv[1] == 'matsu': sys.exit(matsu(sys.argv[2]))
    if len(sys.argv) == 5 and sys.argv[1] == 'iu': os.environ['TZ'] = 'Asia/Tokyo'; sys.exit(iu(*sys.argv[2:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'kami': sys.exit(kami(sys.argv[2]))
    if len(sys.argv) >= 4 and sys.argv[1] == 'tamesu': sys.exit(tamesu(sys.argv[2], sys.argv[3:]))
    if len(sys.argv) >= 3 and sys.argv[1] == 'haru': sys.exit(haru(sys.argv[2], sys.argv[3:]))
    if len(sys.argv) == 4 and sys.argv[1] == 'hazusu': sys.exit(hazusu(*sys.argv[2:]))
    if len(sys.argv) == 7 and sys.argv[1] == 'jou': sys.exit(jou(*sys.argv[2:]))
    if len(sys.argv) == 5 and sys.argv[1] == 'gotome': sys.exit(gotome(*sys.argv[2:]))
    if len(sys.argv) == 2 and sys.argv[1] == 'kazu': sys.exit(kazu())
    if len(sys.argv) == 2 and sys.argv[1] == 'nanmai': print(nanmai()); sys.exit(0)
    if len(sys.argv) == 3 and sys.argv[1] == 'hatta': sys.exit(hatta(sys.argv[2]))
    if len(sys.argv) >= 3 and sys.argv[1] == 'henji': sys.exit(henji(sys.argv[2], 'soudan' in sys.argv[3:], next((a[2:] for a in sys.argv[3:] if a.startswith('話=')), ''), [a[2:] for a in sys.argv[3:] if a.startswith('見=')]))
    if len(sys.argv) >= 4 and sys.argv[1] == 'tanomu': sys.exit(tanomu(sys.argv[2], sys.argv[3:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'mikomi': sys.exit(mikomi(sys.argv[2]))
    if len(sys.argv) >= 4 and sys.argv[1] == 'terasu': sys.exit(terasu(sys.argv[2], sys.argv[3], sys.argv[4:]))
    if len(sys.argv) == 2 and sys.argv[1] == 'toi': sys.exit(toi())
    if len(sys.argv) == 4 and sys.argv[1] == 'toi-tasu': sys.exit(toi_tasu(*sys.argv[2:]))
    if len(sys.argv) == 4 and sys.argv[1] == 'toi-kotae': sys.exit(toi_kotae(*sys.argv[2:]))
    if len(sys.argv) == 2 and sys.argv[1] == 'nokori': git('fetch', '-q', 'origin'); sys.exit(1 if nokori() else 0)
    if len(sys.argv) == 6 and sys.argv[1] == 'okure': sys.exit(okure(*sys.argv[2:]))
    if len(sys.argv) == 4 and sys.argv[1] == 'hanjiru': sys.exit(hanjiru(*sys.argv[2:]))
    if len(sys.argv) == 3 and sys.argv[1] == 'ato': sys.exit(ato(sys.argv[2]))
    sys.exit(__doc__)
