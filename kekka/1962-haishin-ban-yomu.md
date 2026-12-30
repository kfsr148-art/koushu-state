# kekka 1962-haishin-ban-yomu.md

2026-12-31 03:35 / machine: second

済み

公開の配信の版と main の版は揃っています。本体は v1665、パネルは v417 で、どちらも同じでした。読むだけの紙なので、何も変えておらず、commit も push もしていません。

## 1. main の版（2026-12-31 に読んだ。main の先頭は `d1f3f48cf`、2026-12-30T18:26:17Z）
| ファイル | 中身 | 最後に変えた commit | 刻（UTC） | 題 |
|---|---|---|---|---|
| `ver.txt` | 1665 | `c366ff028` | 2026-12-30T08:51:24Z | v1665 紙 1903：耳打ちの外した 110 行を表へ戻した（hazusu.tsv を見出しだけに・ADV_MIMI 979→1,089 行・旗 ADV_MIMI_ON は true のまま） |
| `panel-ver.txt` | 417 | `5e7f40874` | 2026-12-30T09:03:18Z | panel v417 紙 1904：監視の表の 3台目→1台目・3台目→2台目に、三代目が見た刻と色を出す（境 3300・4800 秒ほか） |

元：`gh api repos/…/contents/<file>?ref=main` と `gh api "repos/…/commits?path=<file>&per_page=1&sha=main"`

## 2. 公開のページ（末尾に `?_=<乱数>` を付けて curl で読んだ）
| ファイル | 公開の値 | main の値 | 揃っているか |
|---|---|---|---|
| `ver.txt` | 1665 | 1665 | 揃っている |
| `panel-ver.txt` | 417 | 417 | 揃っている |

## 3. 直近の配信（`pages/builds?per_page=5`）
| 状態 | 始まり（UTC） | 終わり | commit | 字 |
|---|---|---|---|---|
| built | 2026-09-12T04:06:04Z | 04:09:55Z | `c0cf2cfbf` | — |
| errored | 2026-09-12T04:05:13Z | 04:06:04Z | `f08a180c9` | Page build failed. |
| errored | 2026-09-12T04:04:39Z | 04:05:13Z | `423b1a0ba` | Page build failed. |
| errored | 2026-09-12T03:01:14Z | 04:04:39Z | `528e1d2b5` | Page build failed. |
| errored | 2026-09-12T03:50:46Z | 04:01:14Z | `528e1d2b5` | Page build failed. |

この表は 9月の物で止まっています。`gh api repos/…/pages` を見ると、公開の作り方が `build_type=workflow` に変わっていました。今の配信は `pages/builds` には出ないので、今の様子は別の二つで見ました。
- **配信の記録**（`deployments?environment=github-pages`）：一番新しいのは `4445c8378` で、2026-12-30T17:13:27Z に success。その前の `c404086c4` と `55f6c5fb7` は inactive（新しい配信に置き換わった印）。
- **「自動検査と配信」**（`.github/workflows/check.yml`）：直近 5 回は全部 completed・success。一番新しいのは 2026-12-30T17:11:19Z の `4445c8378`。

main の先頭 `d1f3f48cf`（18:26）はまだ配信されていません。ただ `ver.txt`・`panel-ver.txt`・`koushu-handan.html` を最後に変えたのはどちらも 17:11 より前の commit なので、公開の版には差が出ていません（2 の表のとおり）。

## 4. 本体の三箇所（main の `koushu-handan.html`。最後に変えた commit は `c366ff028`）
- 2 行目：`data-ver="1665"`
- 1505 行目：`<div id="verTag">v1665</div>`
- `ver.txt`：1665

三つとも 1665 で揃っています。16354 行目の `data-ver="([^"` は値を読み出す側の正規表現で、版の値ではありません。

## 直し案（作っていない）
- 3 の手順の `pages/builds` は、配信が workflow に変わってからは古い記録しか返しません。この調べ方を次も使うなら、`deployments?environment=github-pages` と、その `statuses` を見る形に替えるのを推します。

## 確かめの記録
- 動かしたのは `gh api` と `curl` の読むだけです。
- 書き替えが無かったので、手前の検査（`node --check`・`split-build check`・`serifu-extract --check`・pre-commit）と `push-mine.ps1` は動かしていません。
- push はしていないので、出す commit の hash はありません。

MARK: OWARI
