# kekka 1841-serifu-kirikae.md

2026-12-30 06:04 / machine: second

済み

# 紙 1841：途中（1838 待ち）

紙の「始める前」で止まっています。origin/main（dde1f93ef・v1660）の旗は、`40-advice-text.js.part:2398` でまだ `const ADV_MIMI_ON = false;` でした。紙のとおり、部品には触っていません。する事 1 の読みと 5 の試しの台本だけを `w1841-serifu/` に作って押しました。釦はまだ入っていないので、版は v1660 のままです。

## 作った物（commit fb9e718af・main に押しました）
- **`w1841-serifu/yomi.md`**：する事 1 の読みです。
  - **設定の釦**：組の釦は 4 つあり、組の箱の外には「ずんだもんと現場猫」と「閉じる」だけです。新しい釦は「ずんだもんと現場猫」の隣に置けば、2 列でも 3 列でも段は増えない見込みです。
  - **切り替えの入口**：`adviceFor` で耳打ちに入る一行（40:2671）の条件を「旗が true かつ短い」にすれば、長いの時は旗 false の時と同じ道をそのまま通ります。`advRefresh` は判定の時に決まった側で言い直すので、人格・方言の釦を押しても側は替わらず、直さなくてよい見込みです。
  - **初めの値**：`20-markup-boot-room.html` 524 行の並び（控えが無い時だけ '1' を書く）に `serifuSwitch` を足せば、初めは短いになります。
- **`w1841-serifu/tameshi.js`**：する事 5 の試しの台本です。調べ方は w1832-mimi/tameshi.js と同じです。
  - `onaji` と `kurabe`：長いを旗を立てる前の版と、短いを今の版と、1,000 手×63 人で突き合わせます。
  - `botan`：押すたびに字と控えが替わるか、控えが無い時と読めない時に短いか、高さが 44px あるか、組の外にあるか、組の釦が 4 つのままかを見ます。
  - `nokoru`：一度押して長いにし、開き直しても長いのまま残るかを見ます。
  - `jinkaku`：人格・方言の釦を押した後も側が替わらないかを見ます。
- **空回し（今の v1660 で）**：
  - `botan` は設定を開いて組の釦 4 つを数えました。ほかの項目は、釦がまだ無いので見込みどおり「だめ」でした。
  - `onaji mae-nagai 0 3` は 3 手で 24 秒かかり、正常に終わりました。この速さだと 1,000 手×4 側は手元の 3 分に収まらないので、雲で区切って回す必要があります。
  - 空回しで出た物は消しました。

## iPhone の「麻雀の助言」の道（読んだだけで、直していません）
`phone-gate-kit/phone-gate.js` の advise は、パソコンの headless Edge に本体を開かせ、本体の `adviceFor` が作った `window.__ADV` の字と声を返します。headless の窓は自分専用の控え（`--user-data-dir`）を使い、そこへ書くのは `koushu_simple`・`koushu_rand_tone`・`koushu_rand_dial` だけで、`serifuSwitch` は書きません。手元の窓で選んだ値は届かないので、釦を入れた後の iPhone は初めの値の**短い**で出る見込みです。旗が true になるまでは長いだけです。

## 通した門
- `git config core.hooksPath` は `.githooks` でした。
- 書く前に `.githooks/pre-commit`、`pre-push`、CLAUDE.md を読みました。
- `node --check w1841-serifu/tameshi.js` は通りました。
- 部品と台詞には触っていないので、`split-build.js check` と `serifu-extract.js --check` は対象外です。部品の揃いは pre-commit の中で出ました（「部品 12 を繋いだ物は koushu-handan.html と一字も違わない」、パネルも同じ）。
- pre-commit を走らせて commit し、通りました。
- `push-mine.ps1` で押しました。secret-gate は秘密の字 0 個、kakari の答えは ok、pre-push の構文検査は NG 0 件で、`dde1f93ef..fb9e718af main -> main`、終了コード 0 でした。

## 残り
1838 で origin/main の旗が true になってから、する事 2〜4（釦、`serifuSwitch`、入口の一行）、試しの台本を雲で回す事、5 つの画面の大きさでの写し、版上げ、公開での確かめを行います。

1838 待ち

MARK: TOCHUU
