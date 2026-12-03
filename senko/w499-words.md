# 枠 499：麻雀の言葉の行と ADV_W477 の写し

本体：koushu-handan.html の data-ver="1567"（2行目 `<html lang="ja" data-ver="1567">`）。行番号はこの版のもの。写しは字のまま（手を入れていない）。

## 1、言葉の行を組む所

手の形から当たる語（98語・ADV_WORD_ENGINE）を段の高い順に拾い（advWordCands）、その中から直近4語を避けてくじで一語を選ぶ（advWordPick）。選んだ語の行は advWordParts が組む：方言×人格の書いた字（ADV_WORD_LIT）があればそれ、無ければ部品 `advw-<語>` の人格の字（advParts）。
「〜と申します。〜という事でございます」の型は、型の表で差し込む作りではなく、語ごとに人格七人分の文を書き切って持つ（advRow7・98行）。方言ごとの型の表は無い。方言は、組んだ後に advTalk の方言の層（advDialAll・人格×方言の決め ADV_PERSONA_DIAL／ADV_KIND_LIT）が語尾を替える。書き切った方言の字は ADV_WORD_LIT の三組（bushi:french・yoji:blunt・osaka:lady）だけ。
advice-tone-core.js（正本。本体の ADV_TONE_BEGIN〜ADV_TONE_END に同じ字面で貼る）にも同じ物がある：ADV_WORDS 1366行・advRow7("advw-w001"…"advw-w105") 1367〜1464行・ADV_WORD_LIT 1465行。

### 1-1 人格の並びと advRow／advRow7（2126〜2127・3408〜3410）
```js
2126: const ADV_TONE_ORDER = ['butler', 'strategist', 'lady', 'french', 'ichihime', 'sensei'];
2127: function advRow(id, b, g, l, m, i, s) { [b, g, l, m, i, s].forEach(function (t, n) { ADV_TONE[ADV_TONE_ORDER[n]][id] = t; }); }
3408: /* ---- v1506 の部品の字（人格六人＋ずんだ。ずんだは ADV_BLUNT_NEW へ） ---- */
3409: const ADV_BLUNT_NEW = {};
3410: function advRow7(id, a) { advRow(id, a[0], a[1], a[2], a[3], a[4], a[5]); ADV_BLUNT_NEW[id] = a[6]; }
```

### 1-2 語の表 ADV_WORDS（3482）
一行 8,428 字。頭だけ写す（形：[番号, 段, 種類, 言葉, 意味]）。全部は 3482行。
```js
3482: const ADV_WORDS = [["w001",0,"本物","第一打牌にすべての鍵あり","最初の捨て牌に手の読みがある"],["w002",1,"本物","手を見ずに場を見よ","自分の手より場の様子を見る"],["w003",1,"本物","好牌先打","使いやすい浮き牌は早めに切る"],["w004",1,"本物","配牌見たら三色探せ","配牌で三色の芽を見る"],["w005",1,"本物","孤立牌から切れ" …（以下略）
```

### 1-3 型の文（語ごとの人格七人分の文）— 標準（方言なし）
3483〜3580行の98行（advw-w001〜advw-w105。行の無い番号は w025・w027・w028・w052・w083・w092・w093）。並びは [執事 butler, 軍師 strategist, お嬢様 lady, マダム french, 一姫 ichihime, 先生 sensei, ずんだ blunt]。頭の3行と終わりの2行を全文で写す。残り（3486〜3578）は同じ形で、キーは `advw-w004`〜`advw-w103`。
```js
3483: advRow7("advw-w001", ["「第一打牌にすべての鍵あり」と申します。最初の捨て牌に手の読みがあるという事でございます。","「第一打牌にすべての鍵あり」と言う。最初の捨て牌に手の読みがあるという事だ。","「第一打牌にすべての鍵あり」と申しますわ。最初の捨て牌に手の読みがあるという事ですわ。","「第一打牌にすべての鍵あり」と申しますの。最初の捨て牌に手の読みがあるという事ですの。","「第一打牌にすべての鍵あり」と言うにゃ。最初の捨て牌に手の読みがあるって事だにゃ。","「第一打牌にすべての鍵あり」と言います。最初の捨て牌に手の読みがあるという事です。","「第一打牌にすべての鍵あり」と言うのだ。最初の捨て牌に手の読みがあるってことなのだ。"]);
3484: advRow7("advw-w002", ["「手を見ずに場を見よ」と申します。自分の手より場の様子を見るという事でございます。","「手を見ずに場を見よ」と言う。自分の手より場の様子を見るという事だ。","「手を見ずに場を見よ」と申しますわ。自分の手より場の様子を見るという事ですわ。","「手を見ずに場を見よ」と申しますの。自分の手より場の様子を見るという事ですの。","「手を見ずに場を見よ」と言うにゃ。自分の手より場の様子を見るって事だにゃ。","「手を見ずに場を見よ」と言います。自分の手より場の様子を見るという事です。","「手を見ずに場を見よ」と言うのだ。自分の手より場の様子を見るってことなのだ。"]);
3485: advRow7("advw-w003", ["「好牌先打」と申します。使いやすい浮き牌は早めに切るという事でございます。","「好牌先打」と言う。使いやすい浮き牌は早めに切るという事だ。","「好牌先打」と申しますわ。使いやすい浮き牌は早めに切るという事ですわ。","「好牌先打」と申しますの。使いやすい浮き牌は早めに切るという事ですの。","「好牌先打」と言うにゃ。使いやすい浮き牌は早めに切るって事だにゃ。","「好牌先打」と言います。使いやすい浮き牌は早めに切るという事です。","「好牌先打」と言うのだ。使いやすい浮き牌は早めに切るってことなのだ。"]);
…（3486〜3578 同じ形）
3579: advRow7("advw-w104", ["二五八は鳴くなとも申しますが、終盤に出やすい牌は鳴かない。ただの言い伝えでございます。","二五八は鳴くなと言うが、終盤に出やすい牌は鳴かない。ただの言い伝えだ。","二五八は鳴くなと申しますが、終盤に出やすい牌は鳴かないものですわ。ただの言い伝えですわ。","二五八は鳴くなと申しますが、終盤に出やすい牌は鳴かない。ただの言い伝えですの。","二五八は鳴くなって言うけど、終盤に出やすい牌は鳴かない。ただの言い伝えだにゃ。","二五八は鳴くなと言いますが、終盤に出やすい牌は鳴かない。ただの言い伝えです。","二五八は鳴くなって言うけど、終盤に出やすい牌は鳴かない。ほんとかはわからないのだ。"]);
3580: advRow7("advw-w105", ["「真ん中が多い」と申します。4・5・6の牌が五枚以上という事でございます。","「真ん中が多い」と言う。4・5・6の牌が五枚以上という事だ。","「真ん中が多い」と申しますわ。4・5・6の牌が五枚以上という事ですわ。","「真ん中が多い」と申しますの。4・5・6の牌が五枚以上という事ですの。","「真ん中が多い」と言うにゃ。4・5・6の牌が五枚以上って事だにゃ。","「真ん中が多い」と言います。4・5・6の牌が五枚以上という事です。","「真ん中が多い」と言うのだ。4・5・6の牌が五枚以上ってことなのだ。"]);
```

ずんだ（blunt）の字は ADV_TEXT（2119行・一行 191,421 字）の中にも `advw-*` で98件ある。そこから抜いた字のまま：
```js
"advw-w001":"「第一打牌にすべての鍵あり」と言うのだ。最初の捨て牌に手の読みがあるってことなのだ。"
"advw-w002":"「手を見ずに場を見よ」と言うのだ。自分の手より場の様子を見るってことなのだ。"
"advw-w003":"「好牌先打」と言うのだ。使いやすい浮き牌は早めに切るってことなのだ。"
"advw-w004":"「配牌見たら三色探せ」と言うのだ。配牌で三色の芽を見るってことなのだ。"
"advw-w005":"「孤立牌から切れ」と言うのだ。つながらない牌から先に切るってことなのだ。"
"advw-w006":"「字牌は早めに整理」と言うのだ。使わない字牌は早いうちに切るってことなのだ。"
"advw-w007":"「愚形を嫌え」と言うのだ。嵌張や辺張が多い手は伸びにくいってことなのだ。"
"advw-w008":"「両面を残せ」と言うのだ。良い形のまとまりを崩さないってことなのだ。"
"advw-w009":"「急がば回れ」と言うのだ。一向聴まで遠い手は形を整えるってことなのだ。"
"advw-w010":"「金持ち喧嘩せず」と言うのだ。点棒に余裕があれば無理をしないってことなのだ。"
"advw-w011":"「中ぶくれ」と言うのだ。真ん中がふくらんだ形ってことなのだ。"
"advw-w012":"「五連形」と言うのだ。5枚つながった形ってことなのだ。"
"advw-w013":"「嵌張はツモが遠い」と言うのだ。真ん中が空いた待ちは出にくいってことなのだ。"
"advw-w014":"「辺張だらけ」と言うのだ。1・2や8・9の辺張が複数ってことなのだ。"
"advw-w015":"「飛び対子は間を落とせ」と言うのだ。2・4・6の対子は真ん中を切るってことなのだ。"
"advw-w016":"「対子の重なり」と言うのだ。同じ数の対子が二つ以上ってことなのだ。"
"advw-w017":"「対子が三つ以上は七対子も見る」と言うのだ。対子が多ければ七対子に寄せる道があるってことなのだ。"
"advw-w018":"「七対子の入り口」と言うのだ。対子が四つ以上ってことなのだ。"
"advw-w019":"「暗刻持ち」と言うのだ。三枚そろった刻子を持っているってことなのだ。"
"advw-w020":"「暗刻が二つ」と言うのだ。刻子が二組、対々和の道も見えるってことなのだ。"
"advw-w021":"「もう一枚で槓」と言うのだ。同じ牌が四枚そろったってことなのだ。"
"advw-w022":"「一気通貫の芽」と言うのだ。同じ色で123・456・789のどれかが二つ以上そろう気配ってことなのだ。"
"advw-w023":"「三色同順の入り口」と言うのだ。三つの色で同じ並びが見えるってことなのだ。"
"advw-w024":"「三色の芽が二色まで」と言うのだ。同じ並びが二色でそろっているってことなのだ。"
"advw-w026":"「混一色の道」と言うのだ。一色＋字牌で11枚以上ってことなのだ。"
"advw-w029":"「一色は三色に勝る」と言うのだ。一色に寄る手は強いってことなのだ。"
"advw-w030":"「断么九の素材」と言うのだ。2〜8の牌ばかりってことなのだ。"
"advw-w031":"「ポン材」と言うのだ。役牌の対子は鳴きの材料ってことなのだ。"
"advw-w032":"「役牌が二組」と言うのだ。三元牌の対子が二つってことなのだ。"
"advw-w033":"「大三元の入り口」と言うのだ。白發中が三種そろって、うち一つが対子以上ってことなのだ。"
"advw-w034":"「小三元の気配」と言うのだ。三元牌の対子と一枚で二種以上、もう一種ありってことなのだ。"
"advw-w035":"東發つきものって言うけど、東と發はセットで来ると言われる。ほんとかはわからないのだ。"
"advw-w036":"東發つきもの・両方対子って言うけど、東と發の対子が両方。ほんとかはわからないのだ。"
"advw-w037":"「風牌は客風」と言うのだ。南西北の対子は役にならない風の気配ってことなのだ。"
"advw-w038":"「風牌が四種そろい」と言うのだ。東南西北が全部あるってことなのだ。"
"advw-w039":"四喜の夢って言うけど、風牌の対子が二種以上。ほんとかはわからないのだ。"
"advw-w040":"「白ポッチ」って呼ぶ人もいるのだ。"
"advw-w041":"「發は緑のやつ」って呼ぶ人もいるのだ。"
"advw-w042":"「北はペー」って呼ぶ人もいるのだ。"
"advw-w043":"「中はチュン」って呼ぶ人もいるのだ。"
"advw-w044":"「字牌が五枚以上」と言うのだ。字牌が多い手ってことなのだ。"
"advw-w045":"「字牌だらけ」と言うのだ。字牌が八枚以上ってことなのだ。"
"advw-w046":"「字一色の香り」と言うのだ。字牌が七枚以上＋同じ字牌の対子が複数ってことなのだ。"
"advw-w047":"「字牌は一枚ずつ」と言うのだ。字牌の対子が一つも無く四枚以上ってことなのだ。"
"advw-w048":"「雀頭は字牌で」と言うのだ。字牌の対子が一つ、他に対子なしってことなのだ。"
"advw-w049":"「老頭牌のあだ名」と言うのだ。1と9の数牌がまとまるってことなのだ。"
"advw-w050":"「端牌が多い手」と言うのだ。1・9の数牌が四枚以上ってことなのだ。"
"advw-w051":"「混老頭の気配」と言うのだ。1・9の数牌と字牌ばかりってことなのだ。"
"advw-w053":"「端のターツ」と言うのだ。1・2か8・9の組が二つ以上ってことなのだ。"
"advw-w054":"「純全帯の芽」と言うのだ。数牌の面子が全部端を含む気配ってことなのだ。"
"advw-w055":"「ドラ持ち」と言うのだ。ドラを一枚持っているってことなのだ。"
"advw-w056":"「ドラ暗刻・対子」と言うのだ。ドラが二枚以上ってことなのだ。"
"advw-w057":"「ドラ三枚」と言うのだ。ドラが三枚以上ってことなのだ。"
"advw-w058":"「ドラ浮き」と言うのだ。ドラが他の牌とつながらず浮いているってことなのだ。"
"advw-w059":"「ドラそば」と言うのだ。ドラの隣の牌を持っているってことなのだ。"
"advw-w060":"「ドラは字牌」と言うのだ。ドラが字牌で、対子で持っているってことなのだ。"
"advw-w061":"「ドラが字牌の浮き牌」と言うのだ。ドラの字牌が一枚だけってことなのだ。"
"advw-w062":"「赤五を持つ」と言うのだ。赤い五を持っているってことなのだ。"
"advw-w063":"「赤が二枚」と言うのだ。赤い五を二枚持っているってことなのだ。"
"advw-w064":"「赤ドラ三枚」と言うのだ。赤い五を三枚持っているってことなのだ。"
"advw-w065":"「打点が見える」と言うのだ。役がある上にドラが乗るってことなのだ。"
"advw-w066":"「配牌一向聴は天の恵み」と言うのだ。配牌から一向聴以下ってことなのだ。"
"advw-w067":"配牌聴牌は夢物語って言うけど、配牌から聴牌の形。ほんとかはわからないのだ。"
"advw-w068":"天和を和がると死ぬって言うけど、運を使い果たすと言われる。ほんとかはわからないのだ。"
"advw-w069":"「三向聴は見切り所」と言うのだ。三向聴以上は早めに見切る手もってことなのだ。"
"advw-w070":"「四向聴はほぼ配り直し」と言うのだ。四向聴以上ってことなのだ。"
"advw-w071":"「五向聴は祈るだけ」と言うのだ。五向聴以上ってことなのだ。"
"advw-w072":"「二向聴は押し所」と言うのだ。二向聴で攻めってことなのだ。"
"advw-w073":"「二向聴は引き所」と言うのだ。二向聴で守りってことなのだ。"
"advw-w074":"「受け入れが広い」と言うのだ。有効牌の種類が多い手ってことなのだ。"
"advw-w075":"「受け入れが狭い」と言うのだ。有効牌の種類が少ない手ってことなのだ。"
"advw-w076":"「受け入れ二十枚以上」と言うのだ。有効牌の枚数が特に多い手ってことなのだ。"
"advw-w077":"「手広く構える」と言うのだ。有効牌が多く、まとまりも多いってことなのだ。"
"advw-w078":"「ブロック不足」と言うのだ。まとまりが少ない手ってことなのだ。"
"advw-w079":"「まとまりが六つ」と言うのだ。まとまりが六つ以上ってことなのだ。"
"advw-w080":"「ベタオリの準備」と言うのだ。安全牌が多い守りの手ってことなのだ。"
"advw-w081":"「安全牌を温存」と言うのだ。字牌が一枚ずつで守りに向くってことなのだ。"
"advw-w082":"「現物はまだ無い」と言うのだ。守りだが安全牌が少ないってことなのだ。"
"advw-w084":"「回し打ちの構え」と言うのだ。守りだが一向聴まで遠くないってことなのだ。"
"advw-w085":"「降りる勇気」と言うのだ。守りで手がとても遠いってことなのだ。"
"advw-w086":"「降りて正解の手」と言うのだ。守りで安全牌が多く手がとても遠いってことなのだ。"
"advw-w087":"「壁は頼りになる」と言うのだ。同じ牌を四枚近く抱えて守るってことなのだ。"
"advw-w088":"「七対子の道」と言うのだ。七対子の形が見えるってことなのだ。"
"advw-w089":"「七対子は一向聴から」と言うのだ。対子が五つ以上ってことなのだ。"
"advw-w090":"「対々和の形」と言うのだ。刻子と対子が多い手ってことなのだ。"
"advw-w091":"「タンヤオの形」と言うのだ。2〜8で作る手ってことなのだ。"
"advw-w094":"「混一色の道・字牌多め」と言うのだ。一色＋字牌が多いってことなのだ。"
"advw-w095":"「猫牌が出た」と言うのだ。猫牌があるってことなのだ。"
"advw-w096":"「猫牌が二枚」と言うのだ。猫牌が二枚以上ってことなのだ。"
"advw-w097":"「猫牌が四枚」と言うのだ。猫牌が四枚以上ってことなのだ。"
"advw-w098":"辺張ツモなら即立直って言うけど、辺張で聴牌したら勢いがあると言われる。ほんとかはわからないのだ。"
"advw-w099":"早い立直は一・四索って言うけど、早いリーチは一索・四索待ちが多いと言われる。ほんとかはわからないのだ。"
"advw-w100":"裏目牌は当たり牌って言うけど、裏目を引くと、その牌が当たりになると言われる。ほんとかはわからないのだ。"
"advw-w101":"五索は縁起がいいって言うけど、五索を二枚以上持つと運が向くと言われる。ほんとかはわからないのだ。"
"advw-w102":"九萬が来れば和了るって言うけど、九萬を二枚持つと和了ると言われる。ほんとかはわからないのだ。"
"advw-w103":"東南西北そろえば運が回るって言うけど、風牌の四種がそろうと運が回ると言われる。ほんとかはわからないのだ。"
"advw-w104":"二五八は鳴くなって言うけど、終盤に出やすい牌は鳴かない。ほんとかはわからないのだ。"
"advw-w105":"「真ん中が多い」と言うのだ。4・5・6の牌が五枚以上ってことなのだ。"
```

### 1-4 方言×人格の書いた字 ADV_WORD_LIT（3581）
一行 32,729 字。キーは `bushi:french`・`yoji:blunt`・`osaka:lady` の三つだけ（各々 w001〜 の語ごとの字）。頭だけ写す。全部は 3581行。
```js
3581: const ADV_WORD_LIT = {"bushi:french":{"w001":"「第一打牌にすべての鍵あり」と申しますの。最初の捨て牌に手の読みがあるという事ですわ。","w002":"「手を見ずに場を見よ」と申しますの。自分の手より場の様子を見るという事ですわ� …（以下略）
```

### 1-5 語を拾う・選ぶ・行を組む（4093〜4094・4240〜4273）
```js
4093:   /* v1506：麻雀の言葉（手の形で選ぶ98語）。条件は配られた13枚・判定の結果・ドラだけ。段（細かさ）が一番高い当たりを出し、同じ段が複数なら前に出した物を避ける。 */
4094:   const ADV_WORD_ENGINE = (function(){
    …（4095〜4239：98語の条件 add(...)）
4240:     const DROP = { w025: 1, w027: 1, w052: 1, w092: 1, w093: 1 };
4241:     return { W: W.filter(function(x){ return !DROP[x.id]; }), feats: feats };
4242:   })();
4243:   function advWordCands(a, tiles){   // 当たる語の番号を、段の高い順に（同じ段は並びのまま）
4244:     try {
4245:       const f = ADV_WORD_ENGINE.feats(tiles, a, a.doraCode || null), hit = [];
4246:       ADV_WORD_ENGINE.W.forEach(function(x){ let ok = false; try { ok = !!x.test(f); } catch(e){} if(ok) hit.push([x.id, x.tier]); });
4247:       const top = hit.reduce(function(m, x){ return Math.max(m, x[1]); }, -1);
4248:       return hit.filter(function(x){ return x[1] === top; }).map(function(x){ return x[0]; });
4249:     } catch(e){ return []; }
4250:   }
4251:   const _advWordMem = { recent: [] }; let _advWordLoaded = false;
4252:   function advWordPick(ctx, tone, dial){
4253:     const key = dial + ':' + tone;
4254:     if(!ctx.wordc || !ctx.wordc.length) return '';
4255:     if(!ctx.wordPick) ctx.wordPick = {};
4256:     if(ctx.wordPick[key] === undefined){
4257:       if(!_advWordLoaded){ _advWordLoaded = true; try { const o = JSON.parse(localStorage.getItem('koushu_adv_word') || '{}') || {}; if(o.recent && o.recent.length) _advWordMem.recent = o.recent.slice(0, 4); } catch(e){} }
4258:       const rc = _advWordMem.recent;
4259:       let pool = ctx.wordc.filter(function(x){ return rc.indexOf(x) < 0; });
4260:       if(!pool.length) pool = ctx.wordc.filter(function(x){ return x !== rc[0]; });
4261:       if(!pool.length) pool = ctx.wordc;
4262:       const id = pool[Math.floor(Math.random() * pool.length)];
4263:       _advWordMem.recent = [id].concat(rc.filter(function(x){ return x !== id; })).slice(0, 4);
4264:       try { localStorage.setItem('koushu_adv_word', JSON.stringify(_advWordMem)); } catch(e){}
4265:       ctx.wordPick[key] = id;
4266:     }
4267:     return ctx.wordPick[key];
4268:   }
4269:   function advWordParts(word, tone, dial){
4270:     const lit = ADV_WORD_LIT[dial + ':' + tone];
4271:     if(lit && lit[word]) return [{ t: lit[word], base: advDialVoice(lit[word]), term: false, lit: true }];
4272:     return advParts('advw-' + word, tone).map(function(p){ return Object.assign({}, p, { term: false, fx: true }); });
4273:   }
```

### 1-6 方言の層（advTalk・3269〜3300）
言葉の行の部品は string の部品id（`advw-wNNN`）として渡るので、lit でない＝方言の語尾（advDialAll）と人格×方言の決め（bk.fx・kfx・ADV_KIND_LIT）を通る。advWordParts が付ける `fx: true` は、語尾選び（ends4）の控えを渡さない印。ADV_WORD_LIT の字は lit なので方言を通さない。
```js
3269: function advTalk(lines, tone, dial, hasEnd) {   // hasEnd＝終わりの一言の行が付いているか（v1500）
3270:   const pd = (ADV_PERSONA_DIAL[tone] || {})[dial || 'std'] || null;   // v1509 人格×方言の決め（器）
3271:   const kl = ADV_KIND_LIT[(dial || 'std') + ':' + tone] || null;
3272:   const bk = (dial && pd && (pd.std !== undefined || pd.fx)) ? pd : null;   // v1508 執事×方言の決め
3273:   if (bk && bk.std) { dial = ''; }   // 標準の丁寧語の字のまま（方言の語尾・つなぎを通さない）
3274:   const polite = !!ADV_POLITE[tone], units = [];
3275:   lines.forEach(function (l, li) { l.forEach(function (tk, ti) { if (tk.term && !tk.lit) { units.push([li, ti]); } }); });   // lit＝面白みの一言（書いた字のまま。方言を通さない・v1501）
3276:   let chara = dial ? (ADV_CHARA[dial] && ADV_CHARA[dial][tone]) : null;
3277:   if (bk) { chara = bk.std ? (bk.k ? { k: bk.k, c: '' } : null) : { k: chara.k, c: (bk.c !== undefined ? bk.c : chara.c) }; }
3278:   if (dial && dial !== 'yoji' && !(bk && bk.std)) { lines = advMixPre(lines, tone); }   // 枠 四百四
3279:   const plan = dial ? advDialPlanAll(units.length) : [], pv = {};
3280:   units.forEach(function (u, k) { pv[u[0] + ',' + u[1]] = dial ? plan[k] : -1; });
3281:   const items = [], last = lines.length - 1, ends4 = []; let text = '', nconn = 0;
3282:   lines.forEach(function (l, li) {
3283:     if (li >= 1 && !l.nc) { const slot = (hasEnd && li === last) ? 3 : (nconn === 0 ? 0 : 1 + ((nconn - 1) % 2)); nconn++; let c = advConn(tone, dial, slot); if (chara && slot === 0 && advKuseOk(chara.k, tone, dial) && advKHere(chara.k, lines.side, lines.big) && !(advEndKey(chara.k) && advEndKey((text.match(/[^。！？]*[。！？]+$/) || [''])[0]) === advEndKey(chara.k))) { c = chara.k + '。'; ends4.push(advEndKey(c)); }   /* v1509 口癖は頭の短い一言で「。」で切る（口調表 決め四） */ if (bk && bk.yoji) { c = bk.fx(c); } items.push({ conn: true, slot: slot, text: c }); text += c; }
3284:     l.forEach(function (tk, ti) {
3285:       const v = tk.lit ? -1 : ((pv[li + ',' + ti] === undefined) ? (dial ? 0 : -1) : pv[li + ',' + ti]);   // 方言ありは、文の終わりを持たない部品の中の文にも人物の語尾を付ける（0から）
3286:       let base = (v >= 0) ? tk.t.replace(/、(?:ウィ|モナミ)(?=[。！？])/g, '') : tk.t;   // 方言の世界の人物は、外国語の呼びかけを言わない
3287:       if (v >= 0 && tone === 'french') { base = base.replace(/ようございます/g, 'いいです').replace(/でございません/g, 'ません').replace(/でございます/g, 'です').replace(/ございません/g, 'ません').replace(/ございます/g, 'です'); }   // マダムは「です」でそろえる（「ございます」と混ぜない・y1116-6）
3288:       let vv = v, x = tk.t;
3289:       if (v >= 0) { const q = advDialAll(base, dial, polite, v, tk.fx ? [] : ends4); x = q.text; vv = q.v; if (dial === 'bushi' && (tone === 'lady' || tone === 'french')) { x = advBushiFem(x); } }
3290:       if (bk && bk.fx && (!bk.std || bk.yoji) && !tk.lit && !tk.head) { x = bk.fx(x); }   // 2026-11-19 本人の指示：一文に標準と方言を混ぜない＝標準の丁寧語の方言（宮崎・博多・京都・青森・沖縄）には元のある形も掛けない（沖縄は乙で作り直す）   // v1508 執事×方言（頭の一言・面白みは書いた字のまま）
3291:       let kfix = false;   // v1509 種類ごとの決め（kfx）と書いた字（ADV_KIND_LIT）。決めが無ければ今のまま
3292:       if (tk.id && !tk.lit && !tk.head && ((pd && pd.kfx) || kl)) {
3293:         const kd = advKind(tk.id);
3294:         if (pd && pd.kfx && kd && pd.kfx[kd] !== undefined) { x = pd.kfx[kd] ? pd.kfx[kd](tk.t) : tk.t; kfix = true; }
3295:         if (kl && (kl[tk.id] !== undefined || (kd && kl[kd] !== undefined))) { x = (kl[tk.id] !== undefined) ? kl[tk.id] : kl[kd]; kfix = true; }
3296:       }
3297:       if (tk.head) { (x.match(/[^。！？]*[。！？]/g) || []).forEach(function (q) { ends4.push(advEndKey(q)); }); }   // v1506：頭の一言の語尾も、続く文の語尾選びの控えに入れる（同じ語尾が三文続かないように）
3298:       items.push({ li: li, ti: ti, text: x, v: kfix ? -2 : (v >= 0 ? vv : v), alt: kfix, term: !!tk.term, changed: x !== tk.t, w: !!tk.w }); text += x;
3299:     });
3300:   });
```

## 2、ADV_W477 の後ろに付けるかを決める所

呼ぶ順：adviceFor（4443）→ ADV_W477_ON なら advWLines で書いた文の行（wl）を組み、あれば ctx.w=true → advCompose（3924）。advCompose は、書いた文に入っている語（ADV_W477_WORDS・advWWords）を候補（wordc）から外してから advWordPick で一語選ぶ。
選べた語は mkLines の `if(word) L.push(advWordParts(...))` で本文の行の後ろ（終わりの一言の前）に足される。書いた文の道の詰めの段（advWVariants）は、言葉を残す段から先に試し、30秒に収まらなければ言葉を外した段へ落ちる。

### 2-1 入口 adviceFor（4443〜4473）
```js
4443:   function adviceFor(a, tiles, attack){
4444:     try {
4445:       if(!a || a.tooMany) return null;
4446:       const tone = advTone();
4447:       const sc = attack ? sceneAdvice(a, tiles) : null;
4448:       let key, lines, scene = '', wl = null, ol = null;
4449:       if(ADV_W477_ON){   // 枠 四百七十七：書いた文の道（見方の審判と場面の声の名は今までどおり）
4450:         const sorted = watchSortHand(tiles.slice());
4451:         const catN = tiles.filter(function(t){ return t.suit === 'cat'; }).length;
4452:         key = sc ? sc.key : advSpeaker(a, attack, catN);
4453:         try { wl = advWLines(a, sorted, attack, key); ol = advLines(a, sorted, attack, key); } catch(e){ wl = null; }
4454:         if(wl && wl.length){ lines = wl; scene = sc ? sceneVoiceName(a, tiles) : ''; } else { wl = null; }
4455:       }
4456:       if(wl){ /* 書いた文の道 */ }
4457:       else if(sc){
4458:         const tp = advRetreatPart(a, attack), nm = sceneVoiceName(a, tiles);   // 線が出る手は、場面の文のあとに巡目の一文をつなぐ（v1487）
4459:         if(!nm) return { key: sc.key, text: sc.text, audio: null };
4460:         key = sc.key; scene = nm; lines = [[{ sc: sc.info, nm: nm }]];
4461:         if(!(a.kokushiSeen || a.yakumanReach)) lines.push([tp || 'adva-tn']);   // v1506：役なしにも巡目を続ける／向聴1以下は「何巡目まで、とは決めない」
4462:       } else {
4463:         const sorted = watchSortHand(tiles.slice());
4464:         const catN = tiles.filter(function(t){ return t.suit === 'cat'; }).length;
4465:         key = advSpeaker(a, attack, catN);   // 金の丸＝見方の審判
4466:         lines = advLines(a, sorted, attack, key);
4467:       }
4468:       const ctx = { attack: attack, vkey: key, lines: lines, scene: scene, omo: advOmoScene(a, tiles, attack), wordc: advWordCands(a, tiles).filter(function(x){ return !(/^w0(25|26|27|29|94)$/.test(x) && flushBlocked(a, tiles)); }), big: (a.doraValue >= 3), w: !!wl, olines: wl ? ol : undefined };   // v1509：大物手（打点 3 以上）。枠 四百七十七：w＝書いた文の道・olines＝重なりを見る部品の並び
4469:       window._advCtx = ctx;
4470:       const r = advCompose(ctx, tone);
4471:       return { key: key, text: r.text, audio: r.audio, scene: scene || undefined };
4472:     } catch(e){ return null; }
4473:   }
```

### 2-2 組み立て advCompose（3924〜3980）
```js
3924:   function advCompose(ctx, tone){
3925:     const sd = ctx.attack ? 'a' : 'd', m = advMode(), dial = advDial();
3926:     const endTok = (m !== 'n') ? [['advc-' + tone + '-' + sd + '-' + m + '-' + advPickOne('c-' + tone + '-' + sd + '-' + m)]] : [];   // ノーマルの終わりの一言は攻め・守りをもう一度言うので付けない（デレ・ツンだけ付ける）
3927:     /* v1506：声の長さを30秒以内に詰める。枠 三百九十：本文（短い言い方→つなぎ→リーチ一文化→重なり→呼びかけ）を先に詰め、面白みの一言と麻雀の言葉は最後まで残す（核の advVariants・advBad）。 */
3928:     const mkLines = function(ls, om, word, nc, hd, noEnd){
3929:       const big = ctx.big ? advBigLine(tone, dial, ctx.attack) : '';   // v1509：大物手の一言（攻め）／惜しむ一言（守り）。判定の一言の前に、同じ行の書いた字で置く（詰めの段でも落ちない）。字が空なら出ない
3930:       const base = [big ? [{ lit: big }, { lit: hd }] : [{ lit: hd }]].concat(ls);   // v1506：頭は判定の一言（結論はこの一言で一度だけ言う）
3931:       const toks = base.map(function(l){ return l.map(function(t){ return (t && typeof t === 'object' && t.ws) ? { lit: advWText(t, tone, dial, ctx), w: true, segs: ADV_W477_VOICE ? advWSegs(t, tone, dial, ctx) : null } : t; }); });   // 枠 四百七十七：書いた文の場面は、人格・方言の字に替える
3932:       if(om && om.kind === 'inline'){ const cp = advCutPos(toks); if(cp) toks[cp[0]].splice(cp[1] + 1, 0, { lit: om.text }); }
3933:       else if(om && om.kind === 'front'){ toks.splice(1, 0, [{ lit: om.text }]); }
3934:       else if(om && om.kind === 'end'){ toks.push([{ lit: om.text }]); }
3935:       const one = function(l){ let o = []; l.forEach(function(t){ o = o.concat(advParts(t, tone)); }); if(advNcLine(l) || l.some(function(t){ return t && t.w; })) o.nc = true; return o; };   // 枠 四百七十七：書いた文の行の前には、つなぎ・口癖を付けない
3936:       const L = toks.map(one);
3937:       if(word) L.push(advWordParts(word, tone, dial));
3938:       if(!noEnd && !(om && om.kind === 'end')) endTok.forEach(function(l){ L.push(one(l)); });   // 最後の段は終わりの一言を外す。v1507：面白みの一言が終わりに来る時は、その一文が終わりの一言（別の closer は付けない）
3939:       const Lo = advApplyNc(L, nc, noEnd); Lo.side = sd; Lo.big = !!ctx.big; return Lo;   // 枠 三百六十五：決まり文句の場面（攻守・大物手）を組み立てへ渡す
3940:     };
3941:     const pk = advOmoPick(ctx, tone, !!advCutPos([['x']].concat(ctx.lines)));
3942:     if(ctx.w && !ctx.wordPick) ctx.wordPick = {};
3943:     const wex = ctx.w ? advWWords(ctx.lines, tone, dial, ctx) : null;   // 枠 四百七十七：書いた文に入っている麻雀の言葉は、言葉の行で重ねない
3944:     const word = advWordPick(wex ? { wordc: (ctx.wordc || []).filter(function(x){ return wex.indexOf(x) < 0; }), wordPick: ctx.wordPick } : ctx, tone, dial);
3945:     const hd0 = (ctx.headPick && ctx.headPick[dial + ':' + tone + ':' + m] !== undefined) ? ctx.headPick[dial + ':' + tone + ':' + m] : advHeadCands(ctx.attack, tone, dial, m)[0];
3946:     let om = null;
3947:     if(pk){
3948:       for(let ci = 0; ci < pk.texts.length; ci++){
3949:         const o2 = { kind: pk.kind, text: pk.texts[ci] };
3950:         if(!advHasTriple(advTalk(mkLines(ctx.lines, o2, word, 0, hd0), tone, dial, m !== 'n').text)){ om = o2; break; }
3951:       }
3952:     }
3953:     const vs = ctx.w ? advWVariants(ctx.lines, !!om, !!word) : advVariants(ctx.lines, sd, !!om, !!word);   // 枠 四百七十七：書いた文の道は、行を外す段（対子の種 → ひと言 → 撤退の線）で詰める
3954:     /* 判定の一言：候補をくじの順に並べ、30秒に収まる最初の物を採る（収まる物が無ければ一番短い物）。同じ手・人格・方言・語り口では、押し直しても同じ一言（ctx.headPick）。 */
3955:     const run = function(hd){
3956:       let L = null, r = null;
3957:       for(let k = 0; k < vs.length; k++){
3958:         L = mkLines(vs[k].ls, vs[k].omo ? om : null, vs[k].word ? word : '', vs[k].nc, hd, vs[k].noEnd);
3959:         r = advTalk(L, tone, dial, m !== 'n' && !vs[k].noEnd);
3960:         if(!advBad(r.text, L.length, vs[k].soft ? ADV_SOFT : 0)) return { L: L, r: r, ok: true, keep: (vs[k].word ? 2 : 0) + (vs[k].omo ? 1 : 0) };
3961:       }
3962:       return { L: L, r: r, ok: false };
3963:     };
3964:     const hkey = dial + ':' + tone + ':' + m;
3965:     if(!ctx.headPick) ctx.headPick = {};
3966:     let res = null;
3967:     if(ctx.headPick[hkey] !== undefined){ res = run(ctx.headPick[hkey]); }
3968:     else {
3969:       const cands = advHeadCands(ctx.attack, tone, dial, m);
3970:       let best = null;
3971:       const top = (vs[0].word ? 2 : 0) + (vs[0].omo ? 1 : 0);   // 枠 三百九十：言葉を残せる一言を先に探す
3972:       for(let ci = 0; ci < cands.length; ci++){
3973:         const rr = run(cands[ci]); rr.hd = cands[ci];
3974:         if(rr.ok){ if(!res || rr.keep > res.keep) res = rr; if(res.keep === top) break; }
3975:         if(!best || advEst(rr.r.text, rr.L.length) < advEst(best.r.text, best.L.length)) best = rr;
3976:       }
3977:       if(!res) res = best;
3978:       ctx.headPick[hkey] = res.hd;
3979:     }
3980:     const L = res.L, r = res.r;
```

### 2-3 書いた文の中の語を数える advWWords（4316〜4321）
```js
4316:   /* 書いた文の中にある麻雀の言葉の番号（ADV_W477_WORDS）。言葉の行で同じ語を重ねないため */
4317:   function advWWords(ls, tone, dial, ctx){
4318:     const tb = ADV_W477_WORDS[dial || 'std'] || ADV_W477_WORDS.std, out = [];
4319:     ls.forEach(function(l){ l.forEach(function(t){ if(t && typeof t === 'object' && t.ws){ const r = (tb[tone] || {})[t.ws]; const x = r && r[advWV(ctx, t.ws)]; if(x) x.forEach(function(id){ out.push(id); }); } }); });
4320:     return out;
4321:   }
```

### 2-4 書いた文の道の詰めの段 advWVariants（4428〜4442）
```js
4428:   /* 書いた文の詰めの段：全部 → 対子の種を外す → ひと言を外す → 撤退の線を外す（言葉の持ち方は今までと同じ順：両方→言葉だけ→面白みだけ→無し） */
4429:   function advWVariants(ls, hasOmo, hasWord){
4430:     const tagOf = function(l){ return (l[0] && typeof l[0] === 'object' && l[0].ws) ? (l[0].tag || '') : ''; };
4431:     const drop = function(tags){ return ls.filter(function(l){ return tags.indexOf(tagOf(l)) < 0; }); };
4432:     const steps = [ls, drop(['chi']), drop(['chi', 'one']), drop(['chi', 'one', 'sen'])], last = steps[3];
4433:     const keep = [];
4434:     if(hasOmo && hasWord) keep.push([true, true]);
4435:     if(hasWord) keep.push([false, true]);
4436:     if(hasOmo) keep.push([true, false]);
4437:     keep.push([false, false]);
4438:     const out = [];
4439:     keep.forEach(function(k){ steps.forEach(function(s){ out.push({ ls: s, omo: k[0], word: k[1], nc: 0 }); }); out.push({ ls: last, omo: k[0], word: k[1], nc: 2 }, { ls: last, omo: k[0], word: k[1], nc: 3 }); });
4440:     out.push({ ls: last, omo: false, word: false, nc: 3, noEnd: true, soft: true });
4441:     return out;
4442:   }
```

### 2-5 旗と書いた文の字（4274〜4279・4288〜4293）
```js
4274:   /* ==== 枠 四百七十七 段四：書いた助言の文（ADV_W477・方言→人格→場面→[案1,案2]）の道 ====
4275:      ＊ADV_W477_ON を false にすれば、今までの部品の道に戻る。ADV_W477_VOICE が false の間は、書いた文は声を鳴らさず、欠けの知らせも出さない。
4276:      ＊書いた文は {ws:場面, f:入れ物の値, tag:詰めの印} の塊で持ち、組む時（mkLines）に人格・方言の字へ替える（方言の層・fx・つなぎ・口癖を通さない）。
4277:      ＊残す部品の行：九種九牌の adva-yk-2・ドラ4枚の advd-dr-1・暗槓の一文。守りのリーチの二行（advd-riichi／r2）は書いた文の道では出さない。 */
4278:   const ADV_W477_ON = true;
4279:   const ADV_W477_VOICE = true;
4288:   function advWRow(tone, dial, s){ const tb = ADV_W477[dial || 'std'] || ADV_W477.std; return ((tb[tone] || {})[s]) || ((ADV_W477.std[tone] || {})[s]) || ((ADV_W477.std.blunt || {})[s]) || null; }
4289:   function advWText(tok, tone, dial, ctx){
4290:     const row = advWRow(tone, dial, tok.ws); if(!row) return '';
4291:     const f = tok.f || {}, v = function(k){ return (f[k] === undefined || f[k] === null) ? '' : String(f[k]); };
4292:     return (row[advWV(ctx, tok.ws)] || row[0] || '').replace(/\{n\}/g, v('n')).replace(/\{m\}/g, v('m')).replace(/\{turn\}/g, v('turn')).replace(/\{cut\}/g, v('cut')).replace(/\{yomi\}/g, v('yomi')).replace(/\{lab\}/g, v('lab')).replace(/\{lab2\}/g, v('lab2')).replace(/\{keep\}/g, v('keep'));
4293:   }
```

### 2-6 ADV_W477_WORDS（2121）
一行 64,541 字。形：方言→人格→場面→[案1の語の番号の並び, 案2の語の番号の並び]。頭だけ写す。
```js
2121:   const ADV_W477_WORDS = {"aomori":{"blunt":{"chanta":[[],[]],"cheap":[[],["w085"]],"chi-f":[[],[]],"chi-t":[[],[]],"chiitoi":[["w088"],[]],"chinroto":[[],[]],"churen":[[],[]],"cutkeep":[[],["w005"]],"daisangen":[[],[]],"daisushi":[[],[]],"far":[[],["w069"]],"few":[[],["w082"]],"honor":[[],["w080"]] …（以下略）
```
