# kekka 1958-tsukusu-kotoba-yomu.md

2026-12-31 02:56 / machine: second

済み

尽きるまでの掘り（tsukusu=1）では、一言は掘り先への問いに入ります。一言は空白で語に割られ、語ごとに別の問いになります。「取り違え misunderstand」の見込みは新しい物が約50〜200件（中ほど100件）で、かかる時間は約30〜37分です。「空振り false positive」は false と positive が別々の語になり、2語のどちらかに当たれば入るので、約800〜3,000件（中ほど1,500件）で約45〜60分と見込みます。ただし多くは「false positive」と関係の無い物になる見込みです。

読んだ元は koushu-handan の origin/main `1cf7ad8bc`（2026-12-30 17:54 UTC）です。何も変えておらず、commit も push もしていません。掘りも起こしていません（`--plan` だけ走らせました）。

## 1. 一言が問いに入るか（行番号つき）

**horidashi.js**
- 139行目：一言（HD_WORD）から一部の記号を外し、20字で切ります。前の「守らない enforce guardrail」は、ここで「guardra」まで切れていました。今回の二つはどちらも18字なので切れません。
- 142行目：帳の `deep` の掘り先だけを使います。
- 144〜146行目：HD_TSUKUSU=1 の時は、`horidashi-tsukusu.js` の `expandWord` と `run` へ渡ります。`--plan` は terms・query・掘り先の一覧だけを出し、掘り先ごとの問いは出しません。

**horidashi-tsukusu.js**
- 44〜45行目：空白・「、」「・」「／」などで割ります。続けて書いた英字と英字以外も分けます。日本語と英語を並べた一言は、日本語の塊と英語の一語ずつになります。英語は語ごとにばらばらになり、言い回しとしては残りません。
- 46行目：2字以下の英語と、よく出る英語（STOP_EN、39〜41行目）は落とします。false と positive はこの一覧に無いので残ります。
- 47〜55行目：terms と query は割った語で始まります。日本語の語は、同じ意味の言葉の組（SYN、31〜35行目）に当たれば英語を一つ足します。「取り違え」「空振り」はどの組にも当たらないので、何も足されません。query は4語までです。
- 203行目：`{q}` のある掘り先では、問いが「qw（無ければ q）＋空白＋語」になり、query の語ごとに一本ずつできます。形・URL・問いが同じになった物は一つにまとめます。このため、d-gh-verify と d-gh-claudecode は d-gh-token にまとめられます。元の「claude token」「claude verify」は消え、`claude <語>` になります。
- 99・104行目：問いを URL に入れる所です（GitHub は空白を `+` にします）。
- 273〜276行目：取れた物は、題か本文に terms のどれか一つでも入っていれば置き場に入ります。英語は語の頭で見るので、false は falsely にも当たります（`has()`、horidashi.js 127行目）。
- 200行目：一言が違えば新しい問いになり、前の掘りの続きにはなりません。`covered` に「false」「positive」「misunderstand」「取り違」「空振」の問いは無かったので、問いのある掘り先は底まで掘ります。
- 290〜292行目：問いの無い4か所のうち、zenn・note・gh-releases は新しい順に並ぶので、前に掘り尽くした所まで来て新しい物が出なければ止まります。dev.to は帳で新しい順になっていないので、毎回145頁ほどを最後まで掘り直します。

## 2. `--plan` の結果

捨て場（`nidaime-jobs/1958-…/sute`、main から `git show` で取り出した写し）で走らせました。

| 一言 | terms | query |
|---|---|---|
| 取り違え misunderstand | 取り違え・misunderstand | 取り違え・misunderstand |
| 空振り false positive | 空振り・false・positive | 空振り・false・positive |

掘り先ごとの問いは、`--plan` が出さないので、203行目と同じ組み方を写しで組んで出しました。

| 掘り先 | 取り違え misunderstand | 空振り false positive |
|---|---|---|
| d-gh-token（d-gh-verify・d-gh-claudecode もまとめてここ） | `claude 取り違え`／`claude misunderstand` | `claude 空振り`／`claude false`／`claude positive` |
| d-hn | `claude 取り違え`／`claude misunderstand` | `claude 空振り`／`claude false`／`claude positive` |
| d-reddit | `取り違え`／`misunderstand`（前の13回は全部 403 で断られた） | `空振り`／`false`／`positive`（同じ） |
| d-qiita | `tag:claudecode 取り違え`／`tag:claudecode misunderstand` | `tag:claudecode 空振り`／`… false`／`… positive` |
| d-npm | `claude 取り違え`／`claude misunderstand` | `claude 空振り`／`claude false`／`claude positive` |
| d-gh-releases・d-zenn・d-note・d-devto | 問い無し（取ってから terms で絞る） | 同じ |
| 問いの数 | 10 | 15 |

## 3. 前の13回（12-29〜30）

元は origin/main の `reports/horidashi/hori/state.json` の、各回の最後の脚の commit です。分は state の startedAt から updatedAt までです。

| # | commit | 始め(UTC) | 一言 | 脚 | 分 | 新しい物 | 主な出どころ |
|---|---|---|---|---|---|---|---|
| 1 | e5bb63227 | 12-29 09:59 | 守らない enforce guardra | 8 | 62 | 3,523 | gh enforce 2,622 |
| 2 | ea7c509ed | 12-29 11:59 | guardrail adherence | 5 | 37 | 2,384 | gh guardrail 2,194 |
| 3 | 23118fec0 | 12-29 14:38 | 済んだと嘘 | 4 | 27 | 0 | 無し |
| 4 | d4f5fdb03 | 12-29 15:26 | 嘘 hallucination | 5 | 33 | 710 | gh 564 |
| 5 | fcd4dda21 | 12-29 17:05 | evidence unverified | 5 | 36 | 5,623 | gh evidence 4,980 |
| 6 | a79068c90 | 12-29 17:59 | flaky incremental | 5 | 30 | 415 | gh 341 |
| 7 | 60a53fb4e | 12-29 18:58 | affected | 4 | 27 | 67 | gh 50 |
| 8 | f02b973d6 | 12-29 20:45 | 誤検知 heartbeat | 5 | 37 | 254 | gh heartbeat 179 |
| 9 | 2d4bd224e | 12-29 22:22 | watchdog flapping | 4 | 29 | 407 | gh 349 |
| 10 | b22f5775f | 12-29 23:13 | 見積 estimation | 4 | 29 | 231 | gh 181 |
| 11 | 9611091df | 12-30 00:39 | 見積 estimation（10と同じ一言） | 5 | 33 | 0 | 重なりで0 |
| 12 | 342d5d136 | 12-30 07:01 | estimate duration | 5 | 33 | 1,410 | gh 1,233 |
| 13 | ca23d5c6d | 12-30 07:54 | 聞き返 clarify | 6 | 46 | 219 | gh 184 |

- 13回の合計は新しい物15,243件・459分です。1回あたり平均1,173件・35分、中ほどの値は407件・33分でした。
- 日本語の語はどこでも少なく、1回で0〜27件でした（見積27・誤検知10・聞き返1・済んだと嘘0）。
- npm は日本語の語でも約37,000〜68,000件を返し（日本語の語では絞られていない見込み）、毎回回数の制限で途中で切れています。reddit は毎回 403 です。dev.to は毎回約14,000件を取り直して、新しい物は0〜87件です。

**見込み**
- **取り違え misunderstand**：misunderstand は clarify・heartbeat・estimation と同じくらい珍しい語なので、新しい物は約50〜200件（中ほど100件）です。日本語の「取り違え」から入るのは0〜10件の見込みです。問いが2本なので、4〜6脚・約30〜37分です。
- **空振り false positive**：false と positive が別の語になり、2語のどちらかに当たれば入ります（44〜45・276行目）。GitHub だけでも hallucination（564件）から evidence（4,980件）の間になりやすく、合わせて約800〜3,000件（中ほど1,500件）と見ます。ただし「false positive」の意味でない物が多く混ざる見込みです。問いが3本で、前に問いが3本だった1回目は62分・8脚だったので、約45〜60分・6〜8脚です。

## 直し案（書いただけで、何も変えていません）
1. 英語が2語以上続く所は一つの言い回しとして扱い、terms では言い回しごとに当て、GitHub・HN の問いでは `"false positive"` と引用符で囲む（44〜47・276行目）。「空振り false positive」で外れの物が入るのを防ぐ一番の手です。
2. 日本語の語は npm・GitHub の問いに入れない（203行目で英字以外の語を外す）。npm で毎回数万件を取って回数の制限で切れる分を減らせます。
3. dev.to を新しい順の掘り先にする（帳の `d-devto` に `newest:true`）。毎回の145頁の掘り直しを、先頭の数頁で止められる見込みです。
4. `--plan` に掘り先ごとの問いも出す（horidashi.js 145行目）。

## 走った確かめ
- `core.hooksPath` は `.githooks` で正しいことを確かめました。
- 何も変えていないので、`node --check`・split-build・serifu・commit・push-mine.ps1 は走らせていません（入りません）。
- 写しで、二つの一言について `--plan` を走らせ、通りました。

MARK: OWARI
