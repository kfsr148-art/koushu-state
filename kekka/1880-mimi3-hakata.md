# kekka 1880-mimi3-hakata.md

2026-12-30 15:50 / machine: second

済み

# 紙 1880（博多の耳打ち）：表は書き上がって確かめも通りましたが、main に押せていません

博多の表 `w1868-mimi3/kaeri/hakata.tsv` は前の回（15:44）の commit `b5438297c` に入っています。その回は押す途中で時間切れになり（15:49:56・3407 秒）、手元の写しが取り込みの途中で止まったままです。origin/main（`81a714bab`）には入っていません。

## 表の中身（`b5438297c` の表を読むだけで確かめた）
- 七人そろっています：blunt・butler・french・ichihime・lady・sensei・strategist が 57 行ずつ、合わせて 399 行。
- `node w1868-mimi3/tehon.js` の結果：外れ 0、組 171 種、一番多い組 1.8%（今の耳打ちは 36.2%）、段8 の外れ 0。
- `kaki-kazu.tsv` の博多の `kaku` と人物・場面ごとに突き合わせて、欠けは 0。
- 読み手二本（土地の目・笑いの目）の直しは commit の題に「直す 30 行を直し、二度目の直す 2 行は三度目で書き直し」とあり、作業場に返りの控え（tochi・warai・yomi2）も在ります。ただ、直した行の一本ずつの中身は今回読み直していません。

## 今回したこと
- 門 (1)：`git -C C:\Users\kokoa\Desktop\mahjong\koushu-handan config core.hooksPath` は `.githooks` で合っていました。
- 前の回の仕事が残っていると気づく前に、ずんだと執事の書き手を二本起こしましたが、すぐ止めました。何も書いていません。
- 今回の commit・版・本体の変更はありません。そのため門 (2)・(3) は回す物が無く、門 (4) の push-mine.ps1 も走らせていません。

## 止まった所
写しは `interactive rebase in progress; onto 81a714bab` のまま、HEAD は no branch です。前の回の取り込みが途中で切れた跡です。戻すために次を打ちました。

```
timeout 40 bash ~/.claude/git-heavy.sh -- rebase --abort
```

出た字：

```
error: Unable to create 'C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/index.lock': File exists.

Another git process seems to be running in this repository, or the lock file may be stale
fatal: could not move back to 01183c227f15b3045fc40a007144c2cfbf5b2c90
rc=128
```

- `.git/index.lock` は 15:48:54 の物で 2,621,440 バイト（index 本体は 6,810,141 バイト）。書きかけで残った物に見えます。
- git の手順は一本も動いていません。
- 作法で「ファイルを消す」はしないので、この錠は消さず、別の道も試していません。

## 本人にしてもらう事
1. ほかの git が動いていないのを見て、`.git/index.lock` を消す。
2. `bash ~/.claude/git-heavy.sh -- rebase --abort` で取り込みを戻す。main は `01183c227` に戻り、autostash も戻ります。
3. push-mine.ps1 で押す。

**同じ写しで、ほかの紙の commit も一緒に止まっています**：1874・1883 沖縄・1881 宮崎・1878 大阪。この錠が残っている間は、同じ写しを使うどの紙も git を進められません。

## 残り 2 件
1. 錠を外して取り込みを戻す（本人の手）。
2. `b5438297c` を push-mine.ps1 で押し、main に在るのを見る。

MARK: TOCHUU
