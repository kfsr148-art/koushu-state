# kekka 1812-kensa-to-hyou.md

2026-12-30 01:42 / machine: second

済み

# 紙 1812 の答え：v409 を押し、commit が origin/main に在るのを見ました

試しの直し、2台目の行の刻、版の上げを入れて押しました。ただし `panel-check.js --static` と、ブラウザを使う 320px・390px の検査は、手元では回せていません（訳は下の「回していない物」）。

- **commit**：`a34d0595a`（origin/main の頭がこの commit なのを見ました）
- **版**：panel v409

## 変えた物
1. **panel-check.js の紙 1810 の試し**：先に二つの釦を取ってから押すのをやめました。押すたびに `#kanshiBox` の中の釦を取り直します。一つ目は data-send が「yasumi 」で始まる物、二つ目は「yasumi2 」で始まる物です。釦が見つからない時は誤りとして数えます。合格の条件は変えていません。
2. **panel-core.js の daiView のます目**：
   - '2>1'：`iki.mita.ichi` の刻と色を出します。境は 2台目の行と同じ 1200 秒（`NIDAI_OK_S`）と 2400 秒です。
   - '2>3'：`iki.mita.san` の刻と色を出します。境は '1>3' と同じ 2700 秒と 4200 秒です。
   - mita が無い、数でない、0 以下、今より後の刻の時は「まだ」（灰）です。
   - ほかのます目、箱、並び、釦は変えていません。横棒（none）を描く仕組み（`cellH`・`.ks-none`）も残しました。
3. **古い形の検査（panel-check.js:1275）**：'2>1' と '2>3' を見ていた所を、横棒（none）から「まだ」（mada）に合わせました。試しの元の形には mita が無いので、二つとも「まだ」になります。1316 は横棒の仕組みが残っているかを見る検査なので、そのままにしました。ほかの検査は緩めていません。
4. **足した試し**：mita が二つとも新しい・古い・止まっている・片方だけ・無い・null・字・先の刻・0 と負の時の色と刻を見ます。境の 1200/1201・2400/2401・2700/2701・4200/4201 秒と、ほかの七つのますが変わらない事も見ます。
5. **版**：408 から 409 に上げました。上げた所は `panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=` で、`parts/panel/30-ver.html.part` にも写しました。

## 門と検査
| 門・検査 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks` |
| `.githooks/pre-commit`・`pre-push` の決まり | 書く前に読んだ |
| `node --check`（panel-core.js・panel-check.js） | 通った |
| `node tools/split-build.js check panel` | 通った（部品 10 と panel.html が一字も違わない） |
| `serifu-extract.js --check` | 台詞には触れていないので回していない |
| pre-commit | 通った（koushu-handan と panel の部品が揃っている） |
| `git-heavy.sh` での取り込み | 押す前に fetch した時、origin/main が `d52705298` のままで取り込む物が無かったので回していない |
| push-mine.ps1 | 終了コード 0 |
| ├ kakari oseru | `{"ok":true,...}` |
| ├ secret-gate | 秘密の字 0 個 |
| └ pre-push | 構文 NG 0 件、部品が揃っている。`d52705298..a34d0595a main -> main` |

daiView を node で直に動かして、値を確かめました。
- 新しい：ok（ok|01:39、ok|01:34）
- 古い：late
- 止まっている：stop
- 片方だけ：ok と まだ
- 無い・字・先の刻：まだ
- 境ちょうど（1200 秒・2700 秒）は ok、1 秒越えると late
- ほかの七つのますは変わらない

足した試しの塊だけを切り出して動かし、誤り 0 件でした。

## 回していない物
- **`node panel-check.js --static`**：時間を見張る hook（block-wait.js）に、前面でも背後でも断られました。出た字は「弾きました（前面の長い一手：panel-check（--static も手元で 2 分を超える））」です。ほかの道では回していません。
- **320px・390px の監視の形（溢れ 0・誤り 0）**：これもブラウザを使う panel-check の検査なので、手元では回していません。ますに出る字は '1>2' と同じ「HH:MM」の形です。
- この二つは雲の検査でセンコに見てもらう事になります。

MARK: OWARI
