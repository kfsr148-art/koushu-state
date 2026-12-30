# kekka 1942-check-yml-dan-yomu.md

2026-12-31 00:16 / machine: second

済み

紙 1942 を最後まで読みました。結論から言うと、23:25 の赤は「前の段のどれかが本当に落ちたのを伝えた物」です（ただし、どちらの段が落ちたのかは作りだけでは決められません）。読んだのは origin/main（`6f58bdd3e`、fetch はしていません）です。ファイルは変えておらず、commit も押しもしていません。紙の題には check.yml とありますが、この段は check.yml にはなく、`tooshi.yml` にあります。

## 1. 段の名「落ちていたら走りも赤にする」の場所
`git grep -n "落ちていたら走りも赤にする" origin/main -- .github/workflows/` で当たったのは一つだけでした。
- `.github/workflows/tooshi.yml:134` `- name: 落ちていたら走りも赤にする`

## 2. 段の中身と、何を見ているか
```yaml
      - name: 落ちていたら走りも赤にする
        if: steps.t.outputs.code == '10' || steps.adv.outputs.code == '1'
        run: exit 1
```
- この段が見ているのは次の二つの書き出しだけです。`outcome`・`conclusion`・印のファイルは見ていません。
  - 段 id `t` の `outputs.code` が `'10'`
  - 段 id `adv` の `outputs.code` が `'1'`
- `if:` に `always()` などの状態の関数が無いので、GitHub Actions の決まりで `success()` が暗に付きます。つまり、前の段が全部通った時だけ条件を見ます。
- 段 `t` と `adv` は `continue-on-error: true` なので、この判定では通った扱いです。
- すぐ前の「結果を専用の枝 cloud-out へ置く」（`if: always()`）が `exit 1`（置けなかった）で落ちた時は、この段は走らずに飛ばされます。

## 3. 見ている前の段が「落ちた」と数えられる時
- **段 `t`**「公開の版を通しで辿る」（tooshi.yml:55-63）
  - `set +e` で `node tools/tooshi-test.js "$PAGE"; c=$?` を回し、`code=$c` を書き出します。`continue-on-error: true`、`timeout-minutes: 14` です。
  - `tools/tooshi-test.js:16` によると、終了コードは 0＝通った、10＝通しに落ちた、20＝道具の側が動かなかった、です。この段が数えるのは **10 の時だけ**で、20 は数えません。
  - 14 分の時間切れで切られた時は `code` が書かれないので、空になって数えません。
- **段 `adv`**「探偵編を始めから幕まで」（tooshi.yml:64-74）
  - `set +e` で公開の頁を curl で `/tmp/pub.html` に取り、`node adv-check.js /tmp/pub.html; c=$?` を回し、`code=$c` を書き出します。`continue-on-error: true`、`timeout-minutes: 6` です。
  - `adv-check.js:463` は `process.exit(failCount === 0 ? 0 : 1)` で、確かめの項目が一つでも ✗ なら 1 を返します。
  - 頁のファイルが無い時は `adv-check.js:59` で 2 を返すので数えません。
  - ただし node が途中で捕まえていない例外で死んだ時も、終了コードは 1 になります。この場合も「落ちた」に数えられます。

## 4. 「通しの確かめ（枠 1074）」の名の場所
- 走りの名は `.github/workflows/tooshi.yml:7` `name: 通しの確かめ（枠 1074）` です。
- job は `tooshi`（tooshi.yml:26）が一つだけで、名の付いた job はありません。
- 起こり方は「公開の後の試し」が通った後、毎晩 18:40 UTC（日本時間 03:40）、手で押した時の三つです。

## 5. 23:25 の赤はどちらか
- この段は `run: exit 1` だけで、条件が真の時にしか走りません。なので、段そのものの作りで落ちることはありません。
- 赤になったのは `t` が 10（通しに落ちた）か、`adv` が 1（探偵編の確かめに ✗ が出た）を書いた時です。
- 二つのうちどちらかは、作りからは決められません。
- また `adv` の 1 には、node が例外で死んだ場合も混ざります。例外による 1 も同じ「落ちた」に数えられるので、どちらかを作りだけでは言い切れません。

## 確かめの扱い
- 版：本体には触っていないので、上げる版はありません。
- commit・push：していません（読むだけの紙のため）。
- 確かめ（`node --check`・split-build・serifu・pre-commit・push-mine.ps1）：どれも変えた物が無いので回していません。

MARK: OWARI
