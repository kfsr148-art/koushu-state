# kekka w1174-4-panel-botan.md

2026-12-29 13:42 / machine: second

済み

## 枠 1174 の続き：handle64 を入れて、取り込み、押した。ただし公開の panel-ver.txt はまだ 391 です

押すところまでは済みました。パネルの検査は A・B とも通りました。それでも配信が飛ばされたので、公開の `panel-ver.txt` は **391** のままです（14:02 に見ました）。配信を止めた二つの落ちは、どちらもゲームの本体の分です。パネルの分ではないので、札のとおり直していません。

### 1. handle64 を入れた（13:44）
- 入れる前に winget の表示を見ました。
  - 公開元は「Sysinternals」です。Microsoft の Sysinternals 部門です。
  - 置き場は download.sysinternals.com と learn.microsoft.com でした。
  - 表示の「公開元」の字そのものは「Microsoft」ではなく「Sysinternals」です。署名で確かめる事にして進めました。
- `winget install --id Microsoft.Sysinternals.Handle --exact --source winget`
  - 版 5.0 です。持ってきた物の hash は一致しました。
  - 13:44:28 に入り終わりました。
- `handle64.exe` の署名は **Valid** でした。署名した者は `CN=Microsoft Corporation`、発行元は `Microsoft Code Signing PCA 2011` です。
- 許しの窓は出ませんでした（zip を広げるだけの入れ方です）。入れたのは handle64 だけです。

### 2. 取り込み（git-heavy.sh）
- `core.hooksPath` は `.githooks` でした。
- `git-heavy.sh -- fetch origin` は rc=0 で通りました。
- `git-heavy.sh -- merge --no-edit origin/main` も rc=0 で通りました。
  - ぶつかりはありませんでした。
  - `3d0c22467`（panel v393）は残したまま、merge commit **`6707870eb`** を作りました。
  - 入ってきたのは `6b2a92461`（声 194 本）と `b20b12ad0`（v1659）です。

### 3. 押した
- `split-build.js check panel` も `check koushu-handan` も ok でした（一字も違わない）。
- `push-mine.ps1` が出した字は次のとおりです。
  - secret-gate：秘密の字 0 個。
  - kakari oseru：`{"ok":true,"mita":["1174"]}`。
  - pre-push：構文 NG 0 件、split-build は二つとも ok。
  - `b20b12ad0..6707870eb main -> main`、終了コード 0。
- 秘密の見張りが「動かなかった」とは出ていません。

### 4. 走り「自動検査と配信」の結果：run 52451453093 は failure
| 段 | 結果 |
|---|---|
| パネルとウィジェット（A） | success |
| パネルとウィジェット（B） | **success** |
| 声の漏れ 8 方言 | success |
| 声の漏れ（yoji） | **failure**：`FAIL 本体が呼びうるのに声の無い名 23・誤り 0` |
| check（honta）フル版 | **failure**：`✗ 経路を通せない：部屋を回り切っても行動力が尽きない（行動力 1）`（`FAIL ② 時間切れ`／`adv-check 探偵編の回帰`） |
| check-pass・deploy | skipped |

- v392 の頃の走り（52441246873・52446278790）では、パネル B が「枠 912 の並びが違う」で落ちていました。v393 ではそれが通りました。手元でも枠 912 の条件 8 つを作り値で回して、全部 true でした。
- 残った二つの落ちは、声の yoji と、探偵編の行動力です。パネルの分ではないので、版は上げず、検査も緩めていません。
- 前の走りでは「⑯ 待機の向き」も落ちていましたが、今回は出ませんでした。

### 変えた物・ゲート
- 新しく書いた中身はありません。.js も台詞も触っていないので、`node --check` と `serifu-extract.js --check` を回す物はありませんでした。
- commit は merge の `6707870eb` だけです。手元の main と origin/main は 0/0 で揃っています。
- 版は panel **v393** です。
- 追跡していないファイル `.claude/settings.local.json.vaio` がありますが、触っていません。

### 残り
公開が 393 になるには、上の二つの落ちを本体側で直す必要があります。yoji の声を 23 本作るのと、探偵編の「時間切れ」の回帰です。この札の範囲（パネルの分だけ）の外なので、ここで止めます。

MARK: TOCHUU
