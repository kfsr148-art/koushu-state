# kekka 1991-osu-futatsu.md

2026-12-31 10:06 / machine: second

済み

紙 1991 は最後まで済み、main へ押しました。押した後の番号は **107fce23443a1146783a51d6926f57bf69031b00** です。

## 1・2：二つの commit を main へ
- 着手した時には、紙 1981（`21c3e776c`）と紙 1982（`566da52a9`）はもう origin/main に入っていました。`git cherry -v origin/main` で見ると、枝 `nidaime/w1981-sumi-ireru`（efe6a208f）と `nidaime/w1982-kensan-ireru`（d83fbf6b4）は、どちらも中身が同じ物として main に在ります。なので cherry-pick はしていません（重ねて入れないため）。ぶつかりも出ていません。
- 二つとも押した後の 107fce234 の祖先に在るのを `git merge-base --is-ancestor` で確かめました。
- 押しは、`push-mine.ps1` を `local-run.ps1` で切り離して走らせ、`kumo-set.ps1 -State waiting -Mark w1991` で待ちを登録しました。`timeout` は付けていません。
  - 記録の終わり：`To https://github.com/kfsr148-art/koushu-handan.git  fa1e6577e..107fce234  HEAD -> main`、`git push の終了コード 0`。終わりの印のファイルは `OK`。
  - 待ちの登録は消していません。見張りが終わりの印を見て閉じる筈です。
- 前面の一手を道具の時間切れ 120 秒で打った時に、見張りに「60 秒まで」で弾かれました。そのため、上の切り離しで押しています。

## 3：紙 1981 の貼る一行（README 6）
```
$c='21c3e776cab50b52944e43f6f44f2d1c98935e5f';$f="$env:TEMP\ireru25-sumi.ps1";iwr -UseB "https://raw.githubusercontent.com/kfsr148-art/koushu-handan/$c/w1981-sumi/ireru25.ps1" -OutF $f;if((Get-FileHash $f).Hash-eq'406864c4065b8166c7995a999ebfb2a42ec6d69a0a1acbe81502bced1f0a1366'){powershell -NoProfile -ExecutionPolicy Bypass -File $f -Commit $c}else{'SHA違い・走らせていない'}
```
- 一行の終わりに `-Ie <写しの家> -NoKekka` だけを足し、GitHub の raw から取って写しの家で頭から終わりまで通しました（`w1981-sumi/tameshi/sumi-ichigyou.sh`）。写しの家は、本物の settings.json と hooks-w1166 の写しです。
  - 1 回目：「ireru25: 入れた」、番号 0。Stop の組が 2 組になり、sumi-gate.js は `688e8c92`。
  - 2 回目：「もう入っている。何も変えていない」、番号 0。
- 本物の `~/.claude` は回した後も前と同じ字です。

## 4：紙 1982 の ireru24.ps1
紙 1982 の README には貼る一行がまだ無かったので、同じ形で書き足しました。
```
$c='566da52a90870e152d3c169de3c18108ea14a596';$f="$env:TEMP\ireru24-kensan.ps1";iwr -UseB "https://raw.githubusercontent.com/kfsr148-art/koushu-handan/$c/w1982-kensan/ireru24.ps1" -OutF $f;if((Get-FileHash $f).Hash-eq'c108f47d00158da5fb264454514a563e86487b62c2052317758e05e991f87003'){powershell -NoProfile -ExecutionPolicy Bypass -File $f -Commit $c}else{'SHA違い・走らせていない'}
```
- 写しの家（本物の nidaime-shigoto.ps1 の写し）で、GitHub から取った物を通しました（`w1982-kensan/tameshi/kensan-ichigyou.sh`）。
  - 1 回目：「ireru24: 入れた」、番号 0。shigoto は `7dba2b46`、kensan.js は `93f1d020`。
  - 2 回目：「もう入っている」、番号 0。
- 本物の `~/.claude` は前と同じ字です。

## 5：入れる字の指紋（前と後）
| 一行 | 物 | 前（本物の今の字） | 後 |
|---|---|---|---|
| 1981 ireru25 | hooks-w1166\sumi-gate.js | 無い | 688e8c923c8c… |
| 1981 ireru25 | settings.json（ファイル） | 3b2596a8ee91… | 5edd2afaa4d6…（本物の家の道で出した字） |
| 1981 ireru25 | settings.json の hooks.Stop | 667410bf5151…（1 組） | 4e5464ec9057…（2 組） |
| 1982 ireru24 | nidaime-shigoto.ps1 | 19e9042605831fe5… | 7dba2b465a025436… |
| 1982 ireru24 | kensan.js | 無い | 93f1d020f73ae40f… |

settings.json の「後」の字は、足す一組に家の道が入るので家ごとに変わります。写しの家で出た後の字（b7d8009f・ef4cdb2c）が本物の物と違うのはこの訳です。

**同じ台本を触る物**（まとめて一回で貼る紙で使う）：
- 入れる先のファイルは、紙 1980・1981・1982・1983 の四つで重なりません。
  - 1980：block-wait.js・byou-tasu.js
  - 1981：sumi-gate.js・settings.json
  - 1982：kensan.js・nidaime-shigoto.ps1
  - 1983：十三の台本。nidaime-shigoto.ps1 と settings.json は含みません。
- 名前は重なります。
  - 紙 1981 と紙 1983 が同じ `ireru25.ps1` で、記録 `ireru25.log` も同じ名です。
  - 紙 1980 と紙 1982 が同じ `ireru24.ps1` で、記録 `ireru24.log` も同じ名です。
  - 記録は書き足しなので壊れはしません。一行で取り置く名は `ireru25-sumi.ps1`・`ireru24-kensan.ps1` にして重ならないようにしました。

## 変えた物
- 変えた・足したファイル：
  - `w1981-sumi/README.md`（6 を書いた）
  - `w1982-kensan/README.md`（貼る一行の節を足した）
  - 試しの台本 2 本と結果 2 本（各 `tameshi/`）
- `git sparse-checkout add w1981-sumi w1982-kensan` で、二つの置き場を作業場に足しました。
- 本体・画面・声には触っていないので、版は上げていません。

## 通した門
- (1) `core.hooksPath` は `.githooks`。
- (2) 変えた .js は無いので node --check の物は無し。部品にも台詞にも触っていないので、split-build と serifu の検査も無し。
- (3) commit は pre-commit の hook が走って通りました（koushu-handan・panel の部品の突き合わせが ok）。
- (4) push は push-mine.ps1 で通りました（kakari oseru も通過・rebase 済み）。secret-gate は秘密の字 0 個、pre-push も通りました。

MARK: OWARI
