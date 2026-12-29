# kekka 1853-mimi-tateru-3.md

2026-12-30 08:44 / machine: second

済み

# 紙 1853 の返り（二台目・この手番）

push-mine.ps1 が押さずに終わったので、決めに従ってここで止めました。v1663 は手元にしか無く、公開には出ていません。

## 前の手番から引き継いだ状態
前の手番（08:43 に 1,764 秒で時間切れ）がこの機で次のところまで進めていました。

- **v1662（a3db70a2e）**：⚙️設定に「セリフ」の釦を入れた版です。短い＝耳打ち、長い＝元からある助言で、localStorage は serifuSwitch、初めは短い。釦は組の外、ずんだもんと現場猫の隣に置き、組の数も段の数も変えていません。雲の試しの台本も入っています。origin/main まで押してあります。
- **v1663（e550bd768）**：手元で commit したところで、まだ押していません。
  - **突き合わせの台本**：`w1853-mimi/` に置きました（tsukiawase.js・yomu.py・README.md）。声の道具のカナ（`reports/voice-kana.tsv`）と、書いた者の読み（`voice-plan/w1825-add.txt`＝tooru.tsv の kana の欄を本体と同じ切り方で割った物）を比べます。漢字は VOICEVOX とは別の道具の SudachiPy で読むので、同じ道具で作った読みどうしは比べていません。続きの九枚の声も、`--daihon`・`--out`・`--wake` を替えればそのまま掛けられます。
  - **突き合わせの結果**：1,752 本のうち、同じが 1,508 本、違うが 244 本、声のカナが無いのは 0 本でした。
  - **違う 244 本の分け**（`w1853-mimi/wake.tsv`）：本当の読み違いが 111 本、揺れが 133 本です。揺れの内訳は、助詞のハ/ワ・ヘ/エが 48 本、別の道具の読みのずれや両方ある読みが 85 本です。
  - **既に分かっていた 8 本**：advy-17b299b5・a16aed85・fd710bf8・10bcacd7・2904f9e3・6624347e・71b43c8a・ace6de3a は、8 本とも 111 本の中に在り、外す表にも在ることをこの手番で確かめました。
  - **直した読み**：111 本ぶんを `naoshi.txt` と `voice-plan/redo.txt` の末尾に書きました。字は変えず、その語だけをカタカナにしています。
  - **外した行**：作り直しまで、その声を使う 107 行を `w1842-mimi/hazusu.tsv` で表から外しました（1,086→979 行）。french・kyoto・エの 3 番だけは、外すと組の替の行が無くなるので残しています。前から外していた 3 行（17b299b5・a16aed85・fd710bf8）はそのままです。

## この手番で回した関門（v1663 の分）
- core.hooksPath は `.githooks` でした。
- `node --check` は 3 本とも通りました（scratchpad/jobs/w1853-serifu-tameshi.js・w1841-serifu/tameshi.js・w1853-mimi/tsukiawase.js）。
- `node tools/split-build.js check koushu-handan`：通りました（部品 12 を繋いだ物は本体と一字も違わない）。
- `node serifu-extract.js --check`：通りました（serifu.txt・serifu-adv.txt とも本体と一致）。
- pre-commit は前の手番の commit の時に走っています。

## 押しで止まった所
打った命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（要る所）：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1853"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（b22f577）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
ok koushu-handan：部品 12 を繋いだ物は koushu-handan.html と一字も違わない
ok panel：部品 10 を繋いだ物は panel.html と一字も違わない
fatal: Invalid revision range b22f5775f711356d1ee6a8b923615b5b73ce3d0b..e550bd768703cedbed21b79a38283fd6a9a24ae0
secret-gate: 見られなかった（Command failed: git -C ... log -p ... b22f5775f711..e550bd768703）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
遠くの main が手元に無い commit（b22f577）まで進んでいて、pre-push が止めました。oseru は通っています（exit 5 ではない）ので、印はまだこの機の物です。

## 続きに要る事（まだしていない事）
1. `git-heavy.sh` で origin/main を取り込み、v1663 をその上に載せ直します。hazusu.tsv や本体の部品が重なっていれば前へ直し、関門を回し直してから push-mine.ps1 で押します。
2. 雲で voice-m4a を kind=dial で起こし、redo.txt の声を作り直します。redo.txt は 127 行で、この紙の 111 本と前からの 16 行です。読みの関門は緩めません。
3. 作り直した声のカナを `node w1853-mimi/tsukiawase.js --sudachi <置き場> --daihon voice-plan/w1825-add.txt --daihon w1853-mimi/naoshi.txt` で読み違い 0 まで確かめます。そのあと 107 行と前からの 3 行を hazusu.tsv から表へ戻し、版を上げて押します。
4. 返りに要る物で、まだ集めていない物：
   - 紙 1842 の雲の試し（52619951179）と「自動検査と配信」の結果
   - 公開の ver.txt と、六場面の当たった数
   - 公開に出た時刻二つ
   - v1662 のセリフの釦の雲の試しと、公開で長いと短いの両方が出たかどうか
   - 作り直した声の数（作り直しはまだ 0 本）

前の手番が残した控え（out.txt・partial.md）は空で、こうした確かめの結果は残っていません。この手番では押しが止まった所で止めたので、確かめ直しもしていません。

- 版：手元 1663（押していない）、押し済みは 1662（a3db70a2e）
- commit：e550bd768（手元だけ）

MARK: TOCHUU
