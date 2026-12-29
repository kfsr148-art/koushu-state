# 1781 二代目の再起動の台本が、昼の錠で上書きされていないかを見る（優先・読むだけ）

- 見：nidaime:kekka/w1168-jou-ireru.md で、昼に置き換えたのは jou.js・kakari.js・block-wait.js・push-mine.ps1・nidaime-shigoto.ps1 の五つで、再起動の台本は入っていないのを見た。本物の台本の今の中身は、まだ見ていない
- 本人の頼み（12-29 15:06）：上書きされていないかを、優先で確かめる

## する事（読むだけ。何も変えない）
1. `~/.claude/nidaime-jibun-saiki.ps1` を開き、次の二つが今も在るかを、行の字で見る：再起動の命令が `/g`・仕事の数え方が「待ち」か「手に取った紙」（1774 の直し）。
2. 最後に書かれた刻と、`nidaime-jibun-saiki.ps1.backup-w1774` との違いの行を書く。
3. 毎分の予定 ClaudeNidaimeJibunSaiki が有効で、13:40 の後も動いて結果が 0 なのを見る。

直っていない所があれば、直さずに行を書いて `MARK: TOCHUU`。三つとも在れば `MARK: OWARI`。
