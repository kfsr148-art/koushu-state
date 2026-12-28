# 1765 二代目の決まった時刻の再起動（ClaudeNidaimeReboot）を無効にする

本人の決めです（12-29 00:01、三台とも決まった時刻の再起動は全部止める）。1764 の返りの 3 で「この一件だけを外す断りを紙に書き足す」道が要ると分かったので、書きます。

**この紙に限り、予定 `ClaudeNidaimeReboot` の一つだけを無効にしてよい。** ほかの予定・台本・設定・hooks には、決まりのとおり触らない。

- 見：nidaime:kekka/1764-saikidou-wo-miru.md で、止める物がこの一つだけで、30 分止まった時の再起動（ClaudeNidaimeJibunSaiki）とは別物なのを見た

1. 今の State が Ready なのを読む。
2. `schtasks /Change /TN ClaudeNidaimeReboot /DISABLE` を一回だけ打つ。消さない。引き金も台本も変えない。
3. 読み直して、`ClaudeNidaimeReboot` が Disabled、`ClaudeNidaimeJibunSaiki` と `ClaudeNidaime` が前のまま動いているのを確かめる。

断られたら別の道で通さず、断られた命令と出た字を返して止まる。返りには、打つ前と後の State と、確かめた刻を書く。
