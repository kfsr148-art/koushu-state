# kekka w1327-juuroku-wake-wake-1.md

2027-01-02 19:57 / machine: second

済み

**途中で止まりました。** 直しと commit はできましたが、push が main に届いていません。

**直した所**：この台の `C:\Users\kokoa\.claude\kakari.js` だけです。直す前に写し `kakari.js.bak-w1327` を取りました。直しはもう効いています。
- **枚数**：`wakeru` はちょうど48枚でないと断ります。取ってすぐも30分の残りも、小さい仕事も同じです。前は2枚以上なら通っていました。
- **紙の中身**：次の紙が交じると、shigoto/ に置く前に断ります。
  - 一行「量：<分>分」が無い紙、量が0の紙
  - 量の行と空白を除いて20字より少ない紙（空の紙は前から断っていました）
  - 空白を除くと、ほかの紙と同じ中身の紙
  - 一番長い量と一番短い量の比が**3倍**を超える組（比の上限は3倍に決めました）
- **wakenai**：取った時（hajime）は断ります。30分の見直しで残りがもう48枚に分けられない時は、訳を書けば通します（決めた事）。ここで断ると、中身の無い紙で数を合わせる逃げ道しか残らないためです。
- **紙が増え続けない形**：30分の残りから分けた紙（とその続き）は、もう分けません（二代まで）。その紙は mite が「そのまま続ける」と答え、wakeru は断り、wakenai は通ります。-wake-N の紙を取ってすぐ分け直さない決めは前のままです。
- **字**：`WAKERU_KOTOBA` と `mite` の kotoba を、48枚・量の行・3倍まで・取った時の wakenai の断りに合わせました。
- **記録**：作業場の `w1327-juuroku-wake-wake-1/` に、前と後の kakari.js・README・試しの台本・結果を置きました。
- もう一台（一代目）の kakari.js は、この紙では触っていません。

**試し**（写しの列だけ。本物の列には触っていません）
- 直した後は14件すべて思った通りでした（`kekka-ato.txt`）。
  - 48枚は通り、47枚・49枚・2枚は断られました。
  - 空の紙・ほぼ無い紙・同じ中身の紙・量の無い紙・4倍ずれた紙は断られ、3倍までの組は通りました。
  - 取った時の wakenai は断られました。
  - 30分の残りは48枚に分けられ、その紙をまた30分持っても分け直せず（紙は48枚のまま）、wakenai は通りました。
  - 分けた紙を取ってすぐ分け直す事は、前のとおり断られました。
- 前の字で同じ試しを回すと5/14で、ほかはみな通ってしまっていました（`kekka-mae.txt`）。
- 試しのために仮の置き場を手元の仕事の場所（作業場の外）に作り、回し直す前に自分で消しました。git の外の物です。

**通した門**
- `core.hooksPath` は `.githooks` でした。
- `node --check` は kakari.js・ato/mae の写し・tameshi1327.js のどれも通りました。
- pre-commit の門は走って通りました（部品と一枚が一字も違わない、と出ました）。部品・台詞には触っていないので、split-build と serifu-extract は要りませんでした。
- 版は上げていません。

**push が届かなかった所**
- 打った命令：`timeout 50 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\4"`
- 頭に付けた `timeout 50` は、はじめ `timeout 58` で打ったところ、見張りに「timeout の和＋5秒が道具の時間切れ60秒を越える」と弾かれ、その言葉に従って下げた物です。
- 出た字：
  - `作業場（C:\Users\kokoa\Desktop\mahjong\wt\4）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す`
  - `secret-gate: 4 … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）`
  - `{"ok":true,"mita":["1327"],"tooru":[{"waku":"1327"}]}`
  - `押します（pre-push の検査は今までどおり走ります）`
  - この後、pre-push の検査の途中で50秒の時間切れになり、止まりました（rc=124）。
- `git ls-remote` で見ると origin main は `55512f8a9` のままで、この commit は入っていません。commit は作業場の枝 `nidaime/ww1327-juuroku-wake-wake-1` に積んだまま残しています。
- 決まりに従い、別の道では押していません。pre-push の検査が50秒を超えるので、押し直すには前面の一手の時間を超えて待てる形が要ります。

残り
1. 作業場の commit を push-mine.ps1 で main へ押す（今の一手の時間では、pre-push の検査が終わる前に切れます）

確かめ：git grep -n "WAKE_MAI = 48" HEAD -- w1327-juuroku-wake-wake-1/ato/kakari.js
出るはず：WAKE_MAI = 48, WAKE_HI = 3
MARK: TOCHUU
