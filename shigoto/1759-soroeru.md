# 1759 二代目の koushu-handan の写しを、公開と同じ所まで揃える（枠 1166 の残り）

紙 1758 の返りにあった「board.json に変更があって止まった」の続きです。本人が、揃えると決めました（12-28 23:02）。`core.hooksPath` を `.githooks` にするのも、この紙の仕事に入ります。検査を外すのではなく、一代目と同じ検査を付ける側の変更です。

順にやってください。

1. `%USERPROFILE%\Desktop\mahjong\koushu-handan` で、変わっているのが `board.json` 一つだけなのを確かめる。ほかにもあれば、何も変えずに止まって、名前を書いて返す。
2. `board.json` を `%USERPROFILE%\.claude\board.json.backup-w1166` に写す。もう同じ名があれば、上書きせずに末尾に時刻を付けた名にする。写しが元と同じかを、中身の指紋で確かめる。
3. `board.json` だけを `git restore -- board.json` で元に戻す。ほかのファイルには触らない。
4. 22:49 に走った入れる台本が落とした `tei-soroe.ps1` を探す（`%TEMP%` の下の `ichi-w1166-` で始まる所）。SHA256 が `6181AFD7225ADAC66A5F68B1B869B4ED19FD336BCCF3327FBB6F6D7E7D99B5B1` と同じ物だけを使い、`-GitSec 1800` を付けて走らせる。見つからないか、違っていたら、止まって返す。長くかかる時は背後で走らせ、終わりを見届けてから返す。

使わない物：`reset --hard`・`checkout -f`・`git clean`・`stash`・`--force`。断られたら別の道で通さず、断られた命令と出た字を返して止まってください。何も push しないでください。

返りに書く物：
- `board.json` の最後に書かれた時刻と、何が違っていたか（一、二行）。何が書き替えたか分かれば、その名
- `tei-soroe.ps1` の出した字の全部
- 終わった後の、今の HEAD・公開との差・`core.hooksPath`・変わっているファイルの数
