# kekka 1990-stable-tsuki1.md

2026-12-31 09:34 / machine: second

済み

押しはまだ済んでいません。

- commit は手元にあります（`git log` の先頭が今回の commit、題「紙1990：stable を月一で…」）。この hash は押した後に変わることがあるので、ここには書きません。
- push-mine.ps1 はまだ裏で動いていて、出力は空です。`origin/main` の先端（5b388cac2）にも今回の commit はまだ入っていません。
- 押した後の hash はまだ読めておらず、dry=1 もまだ起こしていません。

MARK: TOCHUU

押せませんでした。push-mine.ps1 が錠を取れずに終わったので、決めに従ってここで止めます。別の道では押していませんし、押し直しもしていません。

**打った命令**
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\7"
```
**出た字**
```
錠が取れなかった（600秒待った）。押していない。あとで押し直してください
exit=2
```
`origin/main` の先端は 1ed909267 で、今回の commit はまだ入っていません。押した後の hash が無いので、hash は書けません。今回の commit は手元の枝 `nidaime/w1990-stable-tsuki1` に置いたままで、まだ押していない物です。

**変えた物（手元で commit 済み・まだ押していない）**
- `.github/workflows/stable-tsuki1.yml` を新しく作りました。
  - 毎月 28 日の朝 7 時（日本）に走ります（cron `0 22 27 * *`）。初めは 2027-01-28 です。
  - 手で起こす口があり、`dry=1` なら印を動かさずに、進める先を記録と走りの要約に書きます。
  - check-pass と stable の両方の印を読み、版の三箇所（ver.txt・data-ver・verTag）と並びを見ます。
  - stable と同じか古い時は、何もせずに緑で終わります。
  - 次の時は動かさずに赤で終わります：
    - check-pass が途中の版を指す
    - その commit の check.yml の最新の走りに赤い段がある
    - 「印（check-pass）を進める」の段が通った走りが見当たらない
    - 印が読めない
    - 並びが分かれていて、どちらが新しいか決められない
  - 書く直前に印をもう一度読み、check.yml と同じ `gh api -X PATCH … -F force=true` の形で stable を進めます。
  - 進めた後、`reports/stable.md` に「前の commit と版 → 後の commit と版」を一行足します。
- 決め書き 9 箇所に「月に一回の自動（12-31 本人・stable-tsuki1.yml…）は別。窓が自分で上げない決めは残す」を足しました。内訳は次の通りです：
  - CLAUDE.md 1 箇所
  - `.claude/skills/koushu-handan-dev` 2 箇所
  - `.claude/skills/mawashi` 2 箇所
  - `docs/sahou-keii.md` 4 箇所
- stable・check-pass・check.yml には触っていません。本体も変えていないので、版の番号は上げていません。

**門と結果**
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js、触った parts、台詞はどれも無いので、`node --check`・split-build・serifu の門はかかりません。workflow の bash は `bash -n` を通りました。YAML は手元に読む道具が無く、確かめていません。
- (3) commit は pre-commit の門を通りました（「部品 12／部品 10 を繋いだ物は一字も違わない」と出ました）。
- (4) push-mine.ps1 は上の通り、押さずに終わりました。

**まだしていない事**
- 押し直し。
- `dry=1` で一回起こし、進める先が 918b50dce かそれより新しい通った版なのを見る事。workflow が main に無いので、まだ起こせません。
- 手元で dry=1 の筋を一度走らせましたが、55 秒で時間切れになり、どこで止まったかは見ていません。

**気になる事**
check.yml の書き添えに、workflows が変わった先へ GITHUB_TOKEN で印を動かすと 403 で断られる事がある、とあります。v1516 から v1667 の間には workflows の変更があるので、本番の月一の走りで stable を動かせず赤になるかもしれません。その時は断られた字を要約に出して、赤で止まる作りにしてあります。

MARK: TOCHUU
