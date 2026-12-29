# kekka w1201-panel-matome-3.md

2026-12-29 20:09 / machine: second

済み

## 枠 1210（panel-matome-3）：版は v402 に上げて押しました。公開が 402 になったのはまだ見ていません

v402 の commit は門をすべて通って押せました。ただ、「自動検査と配信」の走り（番号 52508118617）は、終わる前にこの窓を閉じることになりました。この窓の中では待つ命令（sleep・終わりを繰り返し見るループ）が w1166 の hook（block-wait.js）に弾かれます。台帳に雲待ちを書く kumo-set.ps1 は、一台目の常駐が使う台帳を書く物なので、二台目のこの紙からは使っていません。なので、公開が 402 になったのを見る 5 はまだ済んでいません。

**する事 1（手元を見る）：紙のとおりでした**
- 手元の main の先頭は 2aeb8d18f（v401）でした。
- `panel.html` と `parts/panel/30-ver.html.part` の直し（漏れた字「()=>0 || '」を外した物）が git add されたまま在りました。
- `core.hooksPath` は `.githooks` でした。

**する事 2（版を 402 に上げる）**
- 上げた所：
  - `panel-ver.txt` を 402 に
  - `parts/panel/30-ver.html.part` の verTag を `panel v402（12月29日）` に、`panel-core.js?_v=402`、`PANEL_VER = '402'`。版の履歴の行も一つ足しました
  - `panel-core.js` の `VER = '402'`
- `split-build.js build panel` で組みました。組んだ後の panel.html の 976 行目は `<p class="ver" id="verTag">panel v402（12月29日）</p>` です。
- 組んだ後の panel.html に「()=>0」の字は 0 件です。

**する事 3（新しい commit）**
- v401 の commit はそのまま残し、新しい commit にしました。
- 取り込みで付け替わったので、今の hash は v401 が 2ebc44bfb、v402 が **12a9fb1d7** です。

**する事 4（取り込みと押し）**
- `git-heavy.sh -- rebase -q --autostash origin/main` で取り込みました（終わりの番号 0）。
- 遠くにあった 3 つ（29320aac7 ほか）は panel-view.js と horidashi の state.json だけで、私の直しとぶつかりませんでした。
- すぐ push-mine.ps1 で押しました。一度目で通っています（`29320aac7..12a9fb1d7  main -> main`）。

**通った門**

| 門 | 結果 |
|---|---|
| `node --check panel-core.js` | 通った |
| `split-build.js check panel` | ok（一字も違わない） |
| `serifu-extract.js --check` | 声の行に触っていないので要らない |
| pre-commit | 通った。ただ「panel-check.js は変わっていない」と知らせが出ました。直したのは漏れた字を外したのと版の番号だけで、新しい表示や釦は無いので、検査は足していません |
| push-mine.ps1 | secret-gate は 0 個、oseru は ok（mita 1210・1198）、pre-push の構文検査は NG 0 件、git push の終わりの番号は 0 |

**する事 5（公開まで）：まだです**
- 走りの番号は **52508118617**（「自動検査と配信」）です。最後に見た時は in_progress でした。この前の commit の走り 52507330665 もまだ動いていました。
- 走りはふだん 10 分ほどかかります。
- 公開の `panel-ver.txt` は、最後に見た時はまだ **400** でした。なので、公開の panel.html の版の行はまだ書き写せません。
- 続きは、この走りが通ったのを見て、公開の `panel-ver.txt` が 402 になったのと、公開の panel.html の verTag の行を書き写す事だけです。

触っていない物：stable の札、`.claude/settings.local.json.vaio`（git に入っていない物・手を付けていない）。

MARK: TOCHUU
