# kekka w1325-kimari-ichimai-wake-3.md

2027-01-02 19:27 / machine: second

済み

押しまで済み、本人に貼ってもらう一行も待ち一覧に足しました。結果をまとめます。

# 紙 w1325-kimari-b-kagi の返り（枠 1325 の分け・その二）

決まりの紙 `~/.claude/kimari.json` の書き換えだけを止める鍵を作りました。写しで試した結果、止まるはずの物は 26 件すべて止まり、通るはずの物は 23 件すべて通りました。main へ押した commit は **4e480b44e** です。本体には触っていないので、版は上げていません。

紙を割るかを `kakari.js mite 1325` に訊いたところ、答えは「続ける」でした（割る指示は出ず、30 分の区切りにも掛かりませんでした）。それで自分でしました。

## 作った物
- **`~/.claude/kimari-kagi/kimari-kagi.js`**：PreToolUse の鍵の台本です。
  - Write・Edit・MultiEdit・NotebookEdit は、書く先の道が決まりの紙を指すかを見ます。`~`・`$HOME`・`$env:USERPROFILE`・`/c/`・逆斜線・大文字・相対の道（作業場所から解く）は、どれも同じ道として扱います。
  - Bash・PowerShell は、命令の中に「決まりの紙を指す道」と「書く形」の両方がある時だけ止めます。書く形は `>`・`tee`・`sed -i`・`cp`・`mv`・`rm`・`Set-Content`・`Out-File`・`Add-Content`・`Remove-Item`・`Copy-Item`・`writeFileSync`・`WriteAllText`・`open(…,'w')` などです。
  - 読むだけ（cat・Get-Content・require・grep）は通します。ほかのファイルは名前が似ていても止めません（`kimari.json.bak` や、リポジトリの中の `kimari.json` など）。
  - 止める時は `ask` です。紙の「承認なしに書き換えられない」に合わせて、本人の承認があれば通る形にしました。承認する人がいない `claude -p` では通りません。
  - 入力が読めない時も止めます（紙 1801 と同じ決め）。
- **`~/.claude/kimari-kagi/settings-utsushi.json`**：写しの settings です（鍵を一つだけ入れた物）。
- **`~/.claude/kimari-kagi/tameshi.js`**：試しの台本です。写しの settings の matcher と command・args から鍵を起こし、写しの道具呼びを渡して数えます。本物の settings.json は読みません。
- **`README.md`**：入れ方（二台とも同じ）・貼る一行・止められない物を書きました。
- 上の四つを main の `w1325-kimari-ichimai/kagi/` に置きました。sparse-checkout に足してから書いています。

## 測った数（`node tameshi.js`）
- 決まりの紙の書き換え：**26/26 止まった**（Write 5・Edit 2・MultiEdit 1・NotebookEdit 1・Bash 10・PowerShell 7）
- ほかの台本の直しと読むだけ：**23/23 通った**（kakari.js・job-sync.js・block-wait.js・鍵の台本そのもの・`kimari.json.bak`・リポジトリの中の kimari.json・Read・Grep など）
- 壊れた入力：終わりの番号は 2 で、止まりました

## 本人の手（一回だけ）
- 貼る窓：二台それぞれで、メモ帳で `C:/Users/kokoa/.claude/settings.json` を開きます。
- 貼る所：`"hooks"` の中の `"PreToolUse": [` の配列の一番後ろの `}` の後ろに `,` を打ってから、次の一行を貼って保存します。一代目は、先に README の「入れ方 1」のとおり三つのファイルを `~/.claude/kimari-kagi/` へ写します。

```
{"matcher":"Write|Edit|MultiEdit|NotebookEdit|Bash|PowerShell","hooks":[{"type":"command","command":"node","args":["C:/Users/kokoa/.claude/kimari-kagi/kimari-kagi.js"],"timeout":10,"statusMessage":"決まりの紙の鍵（枠 1325）"}]}
```

この件は `~/.claude/oita-ichiran.md` に一行足しました（人手待ち）。本物の settings.json・hook・許し・stable タグには触っていません。

## 止められない物（README にも書いた）
- 別のファイルに書いた台本を走らせて、その中で決まりの紙に書く
- 道の字を分けて組み立てる・リンク越しに書く
- 鍵の台本そのものの書き換え（紙の決めどおり、守るのは決まりの紙だけです）

## 門
- `core.hooksPath` は `.githooks` でした。
- `node --check`：kimari-kagi.js と tameshi.js の両方が通りました。
- parts・台詞には触っていないので、split-build と serifu-extract の検査は要りませんでした。
- commit は pre-commit が走って通りました（部品 12 と部品 10 の揃い ok）。初めの一手は、書き込みの git にまで timeout を付けたため見張りに弾かれました。付け方を直して、同じ commit をやり直しています。
- push-mine.ps1：kakari oseru は ok、secret-gate は秘密の字 0 個、pre-push の構文検査は NG 0 件で、`709ce55ec..4e480b44e HEAD -> main`、終了コード 0 でした。

残り0件

確かめ：git ls-tree -r --name-only 4e480b44e -- w1325-kimari-ichimai/kagi
出るはず：w1325-kimari-ichimai/kagi/kimari-kagi.js
MARK: OWARI
