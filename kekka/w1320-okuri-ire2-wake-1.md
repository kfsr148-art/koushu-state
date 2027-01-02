# kekka w1320-okuri-ire2-wake-1.md

2027-01-02 16:36 / machine: second

済み

終わりました。この台の `~/.claude/push-mine.ps1` に 1314 の送り直しを入れ、構文検査も通りました。ただし `ireru1314.js` では入れられず、同じ仕組みの三方の合わせで手で入れました。

## する事 1：入れる
- **台本は使えず止まった**：main の `w1314-okurinaosu/ireru/ireru1314.js` を、元の字を読む先を `wt/1`（fetch 済み）にして `--dry` で回すと、次の字で止まりました（何も書き替えていません）。
  `STOP: C:\Users\kokoa\.claude\push-mine.ps1: the before text around line 68 of mae is found 0 times (must be once; nothing changed)`
  訳は、この台の push-mine.ps1 が `ireru/mae` の字とかなり違うことです。この台だけの行（紙 1911 の fetch の取り直し・紙 2018 の押す前の読み・紙 1905 の作業場からの押し）が入っていて、`mae` に在る枠 1229 の二行はこの台にありません。
- **代わりに三方で合わせた**：この台の今の字に、`mae` から `ato` への違いを `git merge-file` で合わせました。ぶつかった3か所は、両方を残して解きました（「両方は両方だろうが。」）。
  1. 紙 1911 の取り直しの関数は残し、`Restore-Dirty` は 1314 の形（`$Theirs` を受ける）にした。
  2. 紙 2018 の押す前の読みは残し、1314 の自分で戻す関数と済みの印を付ける関数を後ろに足した。
  3. 作業場では `$pushArgs`（HEAD:main へ押す）と「押した commit」の一行をそのまま残した。その上で、送る commit を拾う行を足し、押せた所で済みの印を付ける行を足した。
- **入った物**：追い越しで取り込みが落ちた時に元へ戻して取り込み直す直し、autostash を戻す直し、`Restore-Dirty` の直し、押せたら列に済みの印を付ける直し。入った後の字には「枠 1314」が5か所、この台だけの行の印（紙 1911・2018・1905）が10か所在ります。
- **入れなかった物**：`ato` に在る枠 1229 の二行の除け（`Invalid revision range` を除く行）は 1314 の直しではないので入れていません（作法3）。
- 入れた後で `--dry` を回し直しても同じ STOP が出ます。台本は `mae` の字をそのまま探すためで、この台の字に `mae` の形が無い以上、変わりません。

## する事 2：控え
- `~/.claude/push-mine.ps1.w1314-mae` を新しく作りました。入れる前の字をそのまま写した物で、元の字と同じなのを突き合わせて確かめました。

## する事 3：構文検査
- 合わせた字を、まず一時のファイルで PowerShell の解析だけに通し、通ってから本物へ書きました。本物を書いた後にもう一度解析し、それも通りました（通らなければ控えの字へ戻す作りでしたが、戻しは起きていません）。

## 門・commit・版
- `core.hooksPath` は `.githooks` で合っていました。
- 紙が触るのは `~/.claude` の二つのファイルだけで、clone（wt/1）には何も変えていません。なので commit も `push-mine.ps1` での push もしていません。commit の hash と版はありません。
- 作業中の push-mine.ps1 で押すことはしていません。settings・hook・許し・stable タグ・秘密の字の検査にも触っていません。
- 書き替えた後の push-mine.ps1 は、まだ実際の押しでは一度も走っていません。確かめたのは構文だけです。

残り0件

確かめ：git show origin/main:w1314-okurinaosu/ireru/ato/push-mine.ps1
出るはず：Set-PushedSumi
MARK: OWARI
