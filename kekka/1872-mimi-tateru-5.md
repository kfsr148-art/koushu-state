# kekka 1872-mimi-tateru-5.md

2026-12-30 13:54 / machine: second

済み

# 紙 1872 の返り（二台目・この手番）

置き土産（artifact）の声を入れる commit を pre-commit が止めたので、この手番はそこで止めました。何も押していません。版は v1664 のままです。

## 1. 落ちた段の字（走り 52655773147・collect の「出来た声を直下へ移し、台帳と突き合わせてから押し戻す」）
段の台本を除いて、出た字をそのまま写します。
```
出来た声 127本
読みの関門：カナ 127行
読んだ 1本の tsv・127行／合う 126／違い 1／カナ無し 0／判じられない所を含む行 23
違いの多い語: ハズシー×1
判じられない語 23種: 廊下×2 晩酌×1 膨×1 男×1 玄関×1 蹴×1 塞×1 本隊×1 削×1 漕×1 封×1 群×1 栓×1 pt×1 剥×1 祇園×1 花瓶×1 吐×1 駆×1 浴衣×1 炊×1 舟×1 雷×1
出した: reports/voice-m4a-out/yomi-gate.tsv
押さない：読みの関門で読み違いが見つかった（reports/voice-m4a-out/yomi-gate.tsv）
# 名	字	今のカナ	正しいカナ	どの語	訳
advy-ce825192.wav.wav	は先にハズシー。	ワ'/サキニ'/ハズ'スィイ	ハズシー	ハズシー	表の読みと違う
##[error]Process completed with exit code 1.
```
- make の 10 片は全部 success で、落ちたのは collect だけです。

## 2. 訳と、直した所（手元だけ・commit はしていない）
- **置き土産は残っていました。** out-0〜9 の 10 片で、2027-01-02 まで持ちます。落として見ると、声 127 本とカナ 127 行が入っていました。
- **読み違いは 2 本でした。** 置き土産のカナを台帳の写しに差し込み、`tsukiawase.js --sudachi <置き場> --daihon voice-plan/w1825-add.txt --daihon w1853-mimi/naoshi.txt --kana <写し>` で数えました。
  - `advy-ce825192`「は先にハズシー。」は ハズスイ と読まれていました。VOICEVOX が シー を英字の C と切って読んだためと見ています。
  - `advy-755f3d0e`「来ねデジロ」は ライネ と読まれていました。こちらは雲の関門では通っています（来 に ライ の読みが表に在るため）。突き合わせの方で見つけました。
  - 残りの「まだ分けていない」8 本は、どれも声の方が正しい揺れでした（おき火・端っこ・来ぬ・一本×2・鷹狩り日和・露払い・箱から）。
- **直した物（作業木に置いたまま）**
  - `voice-user-dict.json`：ハズシー を一語で足した（今までの ジキョク などと同じ形）。
  - `voice-plan/redo.txt`：置き土産から入れた 125 行は、頭に `# 済（紙 1872・…）` を付けて残した。作り直すのは 2 行だけで、来ね は こね に直した。
  - `w1853-mimi/naoshi.txt`：来ね を こね に直した。
  - `w1853-mimi/wake.tsv`：揺れ 8 行を書き足した（前の行は消していない）。
  - `reports/voice-kana.tsv`：125 本のカナを差し替えた。
  - 置き場の声 125 本：中身が今と違うのは 115 本です。
- 今の作業木で数え直すと、読み違いは 0 です。ただ、まだ分けていない物が 1 本あります（755f3d0e の古い声の デシロ）。2 本を作り直せば消える見込みです。

## 3. 止まった門
命令：
```
git commit -F <msg> -- reports/voice-kana.tsv voice-plan/redo.txt voice-user-dict.json w1853-mimi/naoshi.txt w1853-mimi/wake.tsv <voice/ の 115 本>
```
出た字：
```
pre-commit: 声の m4a が 115 本 commit に入っている。声は雲の bot が入れる物で、手元の作業場の声は古い版のことがある（枠 893）。commit を止めた。外すには git restore --staged voice（入れるなら VOICE_COMMIT_OK=1）
```
- `VOICE_COMMIT_OK=1` も、別の道（127 本を雲で作り直す）も使っていません。
- 同じ作業木で動くほかの紙の commit に混ざらないよう、自分が段に上げた 120 本だけを `git restore --staged` で外しました。作業木の中身はそのまま残してあります。

## 回した関門
| 関門 | 結果 |
|---|---|
| core.hooksPath | `.githooks` |
| node --check | リポジトリの .js は変えていないので当たらない |
| split-build check | parts に触っていないので当たらない |
| `node serifu-extract.js --check` | 通った（serifu.txt・serifu-adv.txt とも本体と一致） |
| pre-commit | 止まった（上の字） |
| push-mine.ps1 | 回していない（commit が無い） |

## 続きに要る事（どちらかを決めてもらう）
1. 置き土産の 125 本を使うなら、手元から声を入れることになります。それには本人の許し（`VOICE_COMMIT_OK=1`）が要ります。
   - 許しが出たら、今の作業木のまま commit して押します。
   - そのあと redo.txt の 2 行で voice-m4a（dial）を一度だけ起こし、雲待ちの台帳に載せます。
2. 許さないなら、置き土産は使いません。
   - 125 行の `#` を外し、声以外の 5 つ（辞書・こね の直し・揺れ 8 行・naoshi）だけを入れて、127 本を一度だけ作り直します。
   - その時は、作業木に置いた 115 本の声と voice-kana.tsv の差し替えを元に戻す必要があります。
- どちらの道でも、声が入ったら突き合わせで読み違いが 0 なのを見ます。そのあと hazusu.tsv の行を表へ戻し、french・kyoto・エの 3 番も同じに直して、v1665 で押します。公開の ver.txt の刻と、公開の後の試しもその時に書きます。
- 落とした物と台本は `nidaime-jobs/1872-mimi-tateru-5/` に置いてあります（art/・ireru.js・wake-tasu.js・chigai-art.tsv・chigai-now.tsv）。

- 版：v1664（変えていない）
- commit：無し（HEAD は 61dc0e4de のまま）

MARK: TOCHUU
