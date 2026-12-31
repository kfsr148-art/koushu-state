# kekka 1994-touroku-2.md

2026-12-31 10:23 / machine: second

済み

紙 1994 は途中で止めました。試しの一手が本物の見張りに断られたので、紙の「守る事」に従って別の書き方での打ち直しはしていません。作った物は作業場に commit しましたが、push はしていません。main に入っていないので、書ける commit の hash はありません。

## 断られた一手
写しの `kugiri.js` が、頭に代入（`X=1 …`）の付いた命令をどう区切るかを見ようとして、次を打ちました。

```
cd /c/Users/kokoa/Desktop/mahjong/wt/5/w1994-touroku; node -e '
const K=require("./mae/kugiri.js");
for (const c of ["X=1 gh workflow run job.yml","KUMO_MARK=a KUMO_SUBJ=\x27b c\x27 timeout 25 gh workflow run job.yml","X=1 powershell -File ~/.claude/local-run.ps1 -Name t"]) console.log(JSON.stringify(K.kugiru(c)).slice(0,400));'
```

出た字（`hooks-w1166/block-wait.js`）：
```
弾きました（待つための命令：台帳に載せない手元の待ち（local-run は kumo-set と同じ命令で））。作法38：窓の中で待たない。待つなら ~/.claude/kumo-set.ps1 で雲待ちに登録して（-State waiting -Mark <印> -Subj <題> -Sha <commit> [-Workflow …（手元の長い仕事は local:<終わりの印のファイル>・local-run.ps1）] -Eta HH:mm -Next <続きの指示>）、手番を閉じる。常駐が終わりを見て起こしてくれる。run_in_background は使わない（作法40）。決め：作法35・40・41（local-run.ps1 ＋ kumo-set.ps1）。次の手：同じ命令の後ろに ; powershell -File ~/.claude/kumo-set.ps1 -State waiting … を付ける。
```

命令の字の中に作り値として書いた `local-run.ps1` を、見張りが走らせる命令と取ったものです。この確かめは、試しの台本に作り値を流すのと同じ種類の一手です。そのため、残りの試しは流していません。

## 止まる前にした事（`w1994-touroku/`）
- **前の字**：
  - `mae/block-wait.js` は紙 1992 の `w1985-kugiri/ato/block-wait.js` です。その元は `w1945-haru/w1980/ato/block-wait.js`（`5627ffe5…`）です。
  - `mae/kan-no-shiri.js` は `w1828/kan-no-shiri.js` です。二代目の今の見張りと同じ `8e9932c6…` でした。
- **`ato/kan-no-shiri.js`**：
  - 元の決めは名前を `kenmi` に変えただけで、中身はそのままです。
  - `pipefailTasu` を足しました。`| tail`・`| head` の後で `$?` を見る形のときだけ、頭に `set -o pipefail; ` を付けた命令を返します。
  - 次の形には足しません：`&&`／`||` が混じる、PowerShell、管に grep の仲間・diff・cmp・test・yes がある、先に閉じる `head`（141 になる）、`tail -f`、`set -e`、trap、逆引用。
  - `check` は、足せる形のときは止めません。まとめ包みからもこの `check` が呼ばれるので、二つの組の答えは食い違いません。
- **`ato/block-wait.js`**：
  - 待ちの登録として `tourokuTasu` を足しました。頭に `KUMO_MARK`・`KUMO_SUBJ`・`KUMO_SHA` があり、続く一つの文が雲の走りか local-run のときだけ、`&& … kumo-set.ps1 -State waiting …` を後ろに足します。
  - つなぎ方は `kan-no-shiri.js` の `pipefailTasu` を引きます。直した命令を返すのは block-wait.js だけです。
- **試しの道具**：`tameshi/kumi-1994.json`（41 組）と `tameshi/nagasu-1994.js` を置きました。
- **指紋（SHA256 の頭 12 字）**：

| 物 | 前 | 後 |
|---|---|---|
| block-wait.js | `234856810b23` | `f0370aa1de02` |
| kan-no-shiri.js | `8e9932c63743` | `a8ffea26cd46` |

## 一度だけ流した数（kumi-1994・41 組）
- 合う 38・止めすぎ 3・見逃し 0 でした。
- 二つの組の食い違いは 0、足すと意味が変わる作り値 10 種のうち足した数は 0、見張りが落ちた回は 0 でした。
- 止めすぎ 3 のうち 2 つ（T1・T2）は、待ちの登録が揃っていても足されませんでした。前の字でも、この 2 つは止められずに通っています。紙 1992 の kugiri が、頭に代入の付いた命令の雲の走りを見ていない疑いがあります（その形を区切らせて見る一手が上の断られたものです）。そうなら、main にある紙 1992 の写しは `X=1 gh workflow run …` の形を通してしまいます。二代目で今入っている見張りは字全体で見るので、そちらは弾きます。
- 残りの 1 つ（N1）は作り値の作り違いでした。秒の前置きが無かったので、秒の決めで止まっています。

## 残り
1. kugiri の代入の扱いを確かめ、T1・T2 で待ちの登録が足されるようにする。
2. 41 組・紙 1992 の組・w1828 の組を前と後で流す。bash で `$?` の前と後を見る試しと、12 人同時を二回流す試しもまだです。
3. 弾きと打ち直しの数を前と後で並べる。
4. main へ押し、指紋を返りに書く。

## 門
- (1) hooksPath：`.githooks` でした。
- (2) 変えた .js 6 本の `node --check`：全部通りました。部品と台詞には触れていないので、split-build と serifu は要りません。
- (3) commit：pre-commit が走って通りました（koushu-handan と panel の部品の突き合わせが ok）。作業場の枝 `nidaime/w1994-touroku-2` に一つあります。
- (4) push-mine.ps1：走らせていません。止める決めに従いました。
- 新しい置き場 `w1994-touroku` は、ファイルを書いた後になってから `sparse-checkout add` しました。
- 版：上げる物はありません。
- 本物の `~/.claude`・settings・hook・台帳・stable のタグには触っていません。

MARK: TOCHUU
