# 1760 二代目の koushu-handan の写しを揃える（1759 の続き）

紙 1759 の返りの二つの問いへの答えです。

1. `.claude/settings.local.json.vaio` は、そのまま残す。動かさない・開かない・消さない。追っていないファイルなので、揃える邪魔にはならない（`tei-soroe.ps1` も、追っていないファイルでは止まらない作り）。
2. `core.hooksPath` は `tei-soroe.ps1` で `.githooks` に揃えてよい。写しを揃えて検査を付ける事は、本人が決めた（12-28 23:02）。二代目の決まりの「自分では変えない」は、検査を勝手に外さないための物で、この紙は一代目と同じ検査を付ける側。

順にやってください。

1. `%USERPROFILE%\Desktop\mahjong\koushu-handan` で、追っているファイルのうち変わっているのが `board.json` 一つだけなのを確かめる。追っているファイルがほかにも変わっていたら、何も変えずに止まって返す。
2. `board.json` を `%USERPROFILE%\.claude\board.json.backup-w1166` に写す。もう同じ名があれば、上書きせずに末尾に時刻を付けた名にする。写しが元と同じかを、中身の指紋で確かめる。
3. `board.json` だけを `git restore -- board.json` で元に戻す。
4. 22:49 に走った入れる台本が落とした `tei-soroe.ps1` を探す（`%TEMP%` の下の `ichi-w1166-` で始まる所）。SHA256 が `6181AFD7225ADAC66A5F68B1B869B4ED19FD336BCCF3327FBB6F6D7E7D99B5B1` と同じ物だけを使い、`-GitSec 1800` を付けて走らせる。見つからないか、違っていたら、止まって返す。長くかかる時は背後で走らせ、終わりを見届けてから返す。

使わない物：`reset --hard`・`checkout -f`・`git clean`・`stash`・`--force`。断られたら別の道で通さず、断られた命令と出た字を返して止まってください。何も push しないでください。

返りに書く物：
- `board.json` の何が違っていたか（一、二行）
- `tei-soroe.ps1` の出した字の全部
- 終わった後の、今の HEAD・公開との差・`core.hooksPath`・追っているファイルで変わっている数
