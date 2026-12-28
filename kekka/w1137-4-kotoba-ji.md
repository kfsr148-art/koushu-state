# kekka w1137-4-kotoba-ji.md

2026-12-29 02:14 / machine: second

済み

# 枠 1137（続き3）：二つのファイルを LF に戻し、v1657 を押しました

`koushu-handan.html` と `70-tone-judge-facts.js.part` の改行を LF に戻しました。字の確かめはすべて通りました。7ファイルを名指しで commit し、`push-mine.ps1` で main へ押しています。雲の「自動検査と配信」の走りは **52345936234** です。雲が終わるのは待っていません。

- **commit**：`6164697bf`「v1657 声の漏れ21個の元の7個を v1655 の字に戻す（枠 1137）」
- **版**：v1657（data-ver・verTag・`ver.txt` の三か所が揃っています）
- **押した刻**：2026-12-29 02:18:26（`c4183290a..6164697bf  main -> main`、git push の終了コード 0）
- **雲の走り**（どちらも 17:18:28Z に起き、見た時は queued）：
  - 「自動検査と配信」52345936234
  - 「雲で回す」52345936304

## 変えたもの
- 二つのファイルの改行だけを LF に戻しました。字は一つも変えていません。
  - `koushu-handan.html`：CR 18538個を除き、11,662,396 字から 11,643,858 字になりました。
  - `parts/koushu-handan/70-tone-judge-facts.js.part`：CR 2448個を除き、374,793 字から 372,345 字になりました。
  - 頭の 3 バイトは二つとも HEAD と同じ形です（BOM なし）。
- commit したのは次の 7ファイルです：`koushu-handan.html`・`parts/koushu-handan/10-head-css.html`・`parts/koushu-handan/20-markup-boot-room.html`・`parts/koushu-handan/70-tone-judge-facts.js.part`・`serifu-adv.txt`・`serifu.txt`・`ver.txt`
- 待ちの印 `w1137-2-reach` は `kumo-set.ps1 -State clear` で片付けました。

## 確かめ（手順2）
- **CRLF**：七ファイルとも CR が 0 です。commit した中身でも、二つのファイルの CR は 0 でした。
- **字の突き合わせ**：最初の紙の `take.txt`（177個）と `rows.json` を使い、全文が一字も違わないかで見ました。台本は `nidaime-jobs/w1137-4-kotoba-ji/work/verify.js` です。
  - `d75688eef` の部品に残りの 170個だけを入れると、今の部品と一字も違いません。3つの部品とも true でした。
  - 戻した 7個（H895・H3795・H3846・H3854・H4496・H4593・H5325）は、どれも旧の字が今 1か所・`d75688eef` で 1か所あり、新しい字は 0 です。
  - 検算として、`d75688eef` に 177個を全部入れると `c4183290a` と同じになりました（true）。
- **`c4183290a` との違い**：入っているのは版の行と 7個の台詞の行だけです。
  - 本体の html：版 2行と台詞 6行
  - 部品 70：台詞 6行
  - 部品 10 と 20：版の行だけ
  - `ver.txt`：版だけ
  - `serifu`：見出しの版と、7個の行だけ
  - 7個で台詞が 6行なのは、一つの行に二つ入っている所があるためと見ています（台詞の行の頭だけを見て数えたので、どの番号が同じ行かは突き合わせていません）。
- **組み・構文・台詞・改行で落ちていた所**：
  - `node tools/split-build.js check koushu-handan`：ok（部品 12 と一字も違わない）
  - `<script>` の構文：7塊で NG 0
  - `node serifu-extract.js --check`：serifu.txt・serifu-adv.txt とも本体と一致
  - `tools/w507-enumh.js`：読み込みが通りました（`advCompose` が function で、出てきた名が 22）。前に落ちた `bad   }` は出ていません。

## 手順3（main の進み）
`git fetch origin` で動いたのは `cloud-out` だけでした。`origin/main` は `c4183290a` のままで進んでいないので、merge は要りませんでした。

## 門と結果
1. `core.hooksPath` は `.githooks` でした。
2. commit の前の門：
   - `node --check`：変えた .js が無いので、掛ける物はありません。
   - `split-build.js check koushu-handan`：ok
   - `serifu-extract.js --check`：一致
3. git commit：pre-commit の門が走り、通りました（koushu-handan・panel とも ok）。
4. 押し：`push-mine.ps1` だけで押しました。
   - secret-gate：秘密の字 0個（押す前と押した後の 2回）
   - pre-push：構文 NG 0件・split-build ok・serifu 一致
   - 押しは通りました。

手元での四つの方言の数え直しは、紙のとおりしていません。漏れが 0 かどうかは、雲の検査の結果で見ます。stable タグには触っていません。

## 残り2件
1. 雲の走り 52345936234 の結果（声の漏れの検査）を読む。
2. 公開の `ver.txt` が 1657 になったかを見る（次の紙）。

MARK: TOCHUU
