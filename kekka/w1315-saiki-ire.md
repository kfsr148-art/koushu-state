# kekka w1315-saiki-ire.md

2027-01-02 13:15 / machine: second

済み

# w1315-saiki-ire（枠 1315）の返り

この台（二代目）の `~/.claude/nidaime-jibun-saiki.ps1` を、枝 nidaime の w1307 の字に替えました。入れた字で写しの家の早回しを4通り回し、数は w1307 の結果と全部合いました。main へ押した commit は **a2996b3ab** です。本人の手は使っていません。

## 1. 字の入れ替え（言：「両方は両方だろうが。」）
- **入れる前**：この台の字は w1257 のもの（SHA256 `ebaf1fa882d6…`）で、新しい字ではありませんでした。前の字は `~/.claude/nidaime-jibun-saiki.ps1.backup-w1315` に控えてあります。
- **入れた後**：koushu-state の枝 nidaime の `nidaime-jibun-saiki-w1307.ps1`（SHA256 `caf64d373a4e…`）に替えました。これは w1307 の README に書かれた「直した字」と同じ値です。
- **構文**：PowerShell で読ませて、誤りは 0 でした。
- **呼び出し元**：この台では予定表 ClaudeNidaimeJibunSaiki が毎分この道を呼んでいます（読むだけで確かめ、予定表には触っていません）。

## 2. 写しの家の早回し（決：「測らないとダメだ」）
`w1307-saiki/hayamawashi-1307.ps1` を、入れた字と控えた前の字の両方で回しました。数え方は w1307 と同じで、偽の shutdown を使ったので本物の再起動はありません。

仕事が終わった時を0分として、0〜30・0〜60・0〜120・0〜180分の間に掛かった再起動の回数です。

| 場合 | 入れる前 | 入れた後 |
|---|---|---|
| H（回が速い） | 1/1/1/1 | 1/1/1/1 |
| O（速い・重なった回が rc 1190） | 1/11/31/51 | 1/1/1/1 |
| N（1-2 の夜中の形） | 1/3/7/11 | 0/1/1/1（42分に一回） |
| I（100分に次の仕事が来る） | 1/1/1/2（30分・130分） | 1/1/1/2（30分・130分） |

- 8通りとも `w1307-saiki/kekka-hayamawashi-1307.tsv` の数と一致しました。
- 入れた後は、どの場合も再起動は一回だけです。I では次の仕事が来た所から30分を数え直しています。
- 仕事が無い間（180分）の再起動は、N で 11→1、O で 51→1 に減りました。

**12人同時で二回**：同じ字（改行だけ違う `b263f5888075`）で、雲の走り 53237857218（印 w1307-B）が二回とも「restarts 2 (want 2, extra 0)」「ALL OK (2/2 rounds)」でした。結果は枝 cloud-out の `reports/cloud-w1307-B-20270102-*.md` です。字が同じなので、回し直しはしていません。

## 書いた物と版
- koushu-handan の main に `w1315-saiki/README.md` と `w1315-saiki/kekka-hayamawashi-1315.tsv` を足しました。
- 版は上げていません（本体には触っていません）。
- settings・hook・許し・予定表・stable タグには触っていません。ファイルも消していません。

## 門
- **分け**：最初の `kakari.js mite` が「割って」と言いましたが、割れないと判断して `wakenai` を控えました（二つの手が同じ台の同じファイルを触り、2 は 1 で入れた字を測るため）。
- **core.hooksPath**：`.githooks` でした。
- **commit 前**：変えた .js・parts・台詞は無いので、node --check・split-build・serifu-extract は該当なしです。
- **pre-commit**：走って通りました（部品12・部品10 の一致）。
- **push**：押す一手を、見張りの時間切れの決め（timeout の和が60秒を越える）で一回止められました。まだ何も押していない所で、timeout を 58→50 に下げて同じ一手を打ち直しました。
- **push-mine.ps1**：secret-gate は秘密の字0個、`kakari oseru` は通り、pre-push の構文検査は NG 0件で、終了コード0でした。

確かめ：git ls-tree --name-only a2996b3ab w1315-saiki/
出るはず：kekka-hayamawashi-1315.tsv
MARK: OWARI
