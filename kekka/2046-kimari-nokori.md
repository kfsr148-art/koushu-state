# kekka 2046-kimari-nokori.md

2027-01-01 03:08 / machine: second

済み

# 紙 2046 の返り：紙 2040 で外した決まりを、写しとスキルからも消した

する事1と3は済ませて押しました。する事2の koushu-state の `senko/rules-core.md` は、まだ揃えていません。この仕事で書いてよいのは自分の作業場（wt/3）だけで、koushu-state はその外だからです。紙はまだ途中です。

- **押した commit**：`a5c1ccb52adb1d78027cb89e6645e69795e15404`（push-mine.ps1 が押した後に出した物）。fetch した後、origin/main に入っているのを確かめました。
- **版**：上げていません。画面と本体は変えていません。
- **変えたファイル**：`rules-core.md`、`.claude/skills/mawashi/SKILL.md`・`hashi/SKILL.md`・`koushu-handan-dev/SKILL.md`
- **消し方**：紙 2040 の rules と同じ形です。番号と見出しは残し、中身を「外した（1-1 本人）」にしました。koushu-handan-dev の作法5・7・18・24・43 は `.claude/rules` と一字も違わない字に揃えました。

## 消した所（一つ一行・括弧は紙 2040 の番号）
1. rules-core.md 2：「koushu-handan.html に触る前に SKILL.md」（4）
2. rules-core.md 5：「待つ時は kumo-set.ps1 で雲待ちに登録して手番を閉じる」と、元の印「作法38」（12）
3. rules-core.md 6：「panel-check の全部は手元で回さない」（19）
4. rules-core.md 6：「panel を変えたら押す前に --static」（13・19）
5. rules-core.md 6：「本体の工事は構文検査の後に一度で押す」（6）
6. rules-core.md 10：「言葉・絵・位置は窓が選ばない（仕組みの分かれ道だけ選ぶ）」（3）
7. mawashi 作法1：「段と見込みが宣言の代わり・宣言だけの札は出さない」（1）
8. mawashi 作法2：一応答一操作（丸ごと・2）
9. mawashi 作法9：報告の後は待たない（丸ごと・5）
10. mawashi 作法29：「見た目の直しも甲乙丙の裁定も止まらない」と「控えの厚さ」（3・15）
11. mawashi 作法29：「外の待ちは見込みを延ばす」（8）
12. mawashi 作法29：「`実機:` を書く」（7）
13. mawashi 作法29：「完了:・ファイル: を厚く」（15）
14. mawashi 作法30：`/clear` の決め（丸ごと・9）
15. mawashi 作法36：回る段を突き合わせる（丸ごと・11）
16. mawashi 作法38①：「窓の中で長く待たない・すぐ手番を終える・一回の枠は20分以内」（12）。kumo-run.ps1 の起こし方と見張りの動きは仕組みの手順なので残しました。
17. mawashi 作法50 三：「窓が自分の問いに自分で答えて閉じない」（14）
18. hashi 作法33：報告の控えの手順（丸ごと・10）
19. koushu-handan-dev §2：「宣言だけの札は出さない」（1）
20. koushu-handan-dev §3：一応答一操作（2）
21. koushu-handan-dev 作法5：①②と「完了:・ファイル: を厚く」（3・15）
22. koushu-handan-dev 作法7：丸ごと（4・16）
23. koushu-handan-dev 作法18：「一度で commit・前へ直す・報告は雲の結果を読んでから」（6・17）。配信が止まるという事実だけ残しました。
24. koushu-handan-dev 作法24：`実機:` に合格の形を書く（7・18）
25. koushu-handan-dev 作法43：「--static を通してから commit・実測に書く・静かな部分に置く」「全部は手元で回さない・前へ直す」（13・19）
26. koushu-handan-dev の表「画面の直しの禁止と代わり」：作法5② と 作法5①・24 の2行（3・7）

数：消した所は26か所です（rules-core.md 6・mawashi 11・hashi 1・koushu-handan-dev 8）。差分は4ファイルで、足した行30・消した行35です。

## 残した物
- **紙の「守る事」に当たる物**：許し・見張り・鍵・お金・ファイルを消さない・stable は残しました（rules-core.md 1・9・11、mawashi 作法50 二・四・五など）。
- **rules-core.md 5 の「前面の命令は3分以内」**：消していません。外した作法38 の字ではないからです。今の CLAUDE.md 作法35 は30秒なので数が合っていませんが、紙の外なので直していません。
- **mawashi 作法25 の欄 `実機:`**：残しました。job-sync の `--jikki` が使う欄の決まりで、合格の形を書けという決まりではないからです。

## する事2がまだの訳
- koushu-state の `senko/rules-core.md` は、koushu-handan 側と違う古い字のままです。`--ask` を使う形や「ヨシを待つのは…」が残っています。
- この仕事の決まりで書いてよいのは wt/3 だけなので、触っていません。koushu-state に書ける仕事の場で、`a5c1ccb52` の `rules-core.md` と同じ字に揃えれば済みます。本人の手は要りません。紙は途中として列に戻します。

## 検査
- **門1**：`core.hooksPath` は `.githooks` でした。
- **門2**：変えた .js・parts・台詞は無いので、`node --check`・split-build・serifu の対象はありません。
- **門3**：pre-commit は通りました（部品12と一枚・部品10と panel が一字も違わない）。
- **門4**：push-mine.ps1 で押せました。
  - 押す前の読みでは origin/main とぶつかりはありませんでした。rebase で取り込んでいます。
  - secret-gate は秘密の字0個で、kakari の oseru は ok でした。
  - pre-push の構文検査は NG 0件でした。
  - git push の終了コードは 0 です。
- **押した後の確かめ**：下の「確かめ」の命令を自分で回し、`.claude/skills/mawashi/SKILL.md:6` が出るのを見ました。押した commit の中で、「一応答一操作」「宣言だけの札」「panel-check --static」が rules-core.md とスキルに0件なのも確かめました。
- **`node tools/sahou-map-check.js`**（縮める前の CLAUDE.md と分け表 w948-wake.tsv で回した）
  - 結果：作法の番号は抜け0です。行の抜けは59から72に増え、終了コードは1です。
  - 前の数：直す前の HEAD のスキルで回すと59で、紙 2040 の数と同じでした。
  - 増えた13行（元の行 6・17・18・19・83・110・112・123・124・131・136・154・155）は一行ずつ開きました。12行は今回消した決まりの元の字です。155 は残した決まりで、`.claude/rules` に揃えて「（本人のヨシ y1126-1529）」を足したため、字のまま一致しなくなりました。
  - 消せと言われた字が消えたので増えた数です。この検査は門ではありません。
- **作業場に足した物**：検査に要る `docs/` を `git sparse-checkout add docs` で足しました（読むだけで、変えていません）。中間の字は `nidaime-jobs/2046-kimari-nokori/tmp/` に置き、消していません。

## 残り
1. koushu-state の `senko/rules-core.md` を同じ字に揃える（未了：この作業場の外）
2. 次の日に、外した決まりが元で落ちた検査とやり直しの数を数える（未了：明日の仕事）

確かめ：git grep -c 外した（1-1 本人） a5c1ccb52adb1d78027cb89e6645e69795e15404 -- .claude/skills/mawashi/SKILL.md
出るはず：.claude/skills/mawashi/SKILL.md:6
MARK: TOCHUU
