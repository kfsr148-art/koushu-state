# kekka 0067-ntfy-yomu.md

2026-12-25 16:12 / machine: second

済み

# 0067 ntfy の話題を読むだけで見る時の決まり（結果）

**この形で決まりに当たらないか：当たらない（ただし ntfy.sh の一日の送る数の上限は、元が一つで未確かめ）**

この紙は読むだけの紙なので、何も書き替えていません。話題の名も作らず、何も送らず、何も載せていません。調べたのは docs.ntfy.sh と ntfy.sh の公式の頁だけです。

## 1. 過去の一通を取る呼び方と、返る項目
- `poll=1` を付けると、手元にある一通を読み終えた所で繋がりが切れる。`since=` と一緒に使え、`since=` を付けない時は `since=all` と同じになる。 https://docs.ntfy.sh/subscribe/api/
- `since=` に渡せる物は四つ：長さ（例 `10m`・`30s`）、Unix の刻、一通の ID、`all`（残っている物すべて）。 https://docs.ntfy.sh/subscribe/api/
- 一番新しい一通だけを取る書き方はある。`since=latest` で、その話題の cache に残る一番新しい一通を返す。例の形は `<話題>/json?poll=1&since=latest`。 https://docs.ntfy.sh/subscribe/api/
- `<話題>/json` は JSON を一行に一通ずつ返す。 https://docs.ntfy.sh/subscribe/api/
- 返る項目は id、time（Unix の刻）、expires、event（open・keepalive・message など）、topic、message、title、tags、priority（1=min・3=既定・5=max）、click、actions、attachment。 https://docs.ntfy.sh/subscribe/api/
- `since=` を付けずに poll すると、その話題の cache を全部返すと書いてある。何度も読む時は `since=<最後の一通の ID>` を渡すよう勧めている。 https://docs.ntfy.sh/subscribe/api/
- 一度に返すのは一つの話題につき 10 MB に収まる新しい物まで。切れた時は `X-Messages-Truncated: 1` が付く。 https://docs.ntfy.sh/subscribe/api/

## 2. 送った一通がどれだけ残るか（cache）
- 既定では、一通をメモリに 12 時間残す（`cache-duration` の既定は `12h`）。 https://docs.ntfy.sh/config/
- よくある問いの頁にも「server.yml で決めた時間だけ残す（既定 12h）」とある。 https://docs.ntfy.sh/faq/
- 購読の頁は「数時間残る事がある」とだけ書いていて、言い方がぼんやりしている。 https://docs.ntfy.sh/subscribe/api/
- ntfy.sh の公開の場そのものが 12 時間かどうかを、名指しで書いた所は見つからなかった。未確かめ。
- 読む間が残る時間より長いと空に見えるか、を書いた所は無かった。未確かめ。ただし今の形では、読む間 10 分と決めの 40 分はどちらも 12 時間よりずっと短いので、生きているのに空に見える事は起きにくい（これは上の二つからの見立て）。
- `since=latest` が空で返ったら、12 時間以上一通も来ていないという事になり、「止まった」と見てよい（同じく見立て）。

## 3. 送る数・読む数の決まり
- 一つの訪ね手あたりの頼みの数は、初めの枠が 60 で、5 秒ごとに一つ戻る。設定の表では GET・PUT・POST のどれにもかかる。 https://docs.ntfy.sh/config/
- よくある問いの頁は「初めに 60、その後は 10 秒に 1」と書いていて、設定の表の 5 秒と合わない。どちらも今の形には十分。 https://docs.ntfy.sh/faq/
- 訪ね手は IP で分ける。IPv4 は番地まるごと、IPv6 は /64 ごと。購読は一つの訪ね手あたり 30 まで。 https://docs.ntfy.sh/config/
- 一日に送れる数（`visitor-message-daily-limit`）は、既定では決めていない。 https://docs.ntfy.sh/config/
- 「ntfy.sh では一日 250 通まで」と送る側の頁の Limitations にあるらしいが、頁の字そのものは読めていない。元が一つで未確かめ。 https://docs.ntfy.sh/publish/
- 有料の段は、Supporter が一日 2,500 通、Pro が 2 万、Business が 5 万。無料の数はこの頁には無い。 https://ntfy.sh/#pricing
- cache から読み返した量は、一日の量の枠（既定 500M）に数える。超えると HTTP 429 になる。 https://docs.ntfy.sh/config/ ・ https://docs.ntfy.sh/subscribe/api/
- 今の形に当てはめると、送るのは 30 分おきで一日 48 通、読むのは 10 分おきで一日 144 回。どちらの決まりにも遠く届かず、当たらない（計算）。

## 4. priority=1（min）の扱い
- min（1）は「振動も音も無し。通知は『その他の通知』の下に畳まれる」と書いてある。 https://docs.ntfy.sh/publish/
- 比べると low（2）は「通知の引き出しを下ろすまで目に出ない」。 https://docs.ntfy.sh/publish/
- スマホが振動して鳴るのは既定で priority 3 以上。priority ごとの鳴り方は Android の設定で変えられる。 https://docs.ntfy.sh/subscribe/phone/
- 鳴らないとは書いてあるが、目に一切出ないとまでは書いていない。畳まれた形で出る。
- 購読していない話題が手元に何も出さない、と書いた所は見つからなかった。未確かめ。

## 5. 名を知っていれば誰でも読める事についての注意
- 「登録が無いので、話題の名がほぼ合言葉。当てにくい名を選べ」とある。同じ言い方が値段の頁にもある。 https://docs.ntfy.sh/publish/ ・ https://ntfy.sh/#pricing
- 「ACL を組んでいなければ、話題の名が合言葉」ともある。 https://docs.ntfy.sh/faq/
- 「既定ではだれでもどの話題も読み書きできる（ntfy.sh もこの設定）」と書いてある。 https://docs.ntfy.sh/config/
- 読み取りを守る手は三つある：
  - 自分の場では、auth-file で鍵をかけ、auth-default-access を deny-all にし、ACL で read-only・write-only・deny を決める。 https://docs.ntfy.sh/config/
  - ntfy.sh では、有料の段で話題の名を取っておける。数は Supporter 3、Pro 10、Business 50。 https://ntfy.sh/#pricing
  - 鍵をかけた話題は、正しい資格を持つ人しか読み書きできない。 https://docs.ntfy.sh/subscribe/api/
- access token はその人の口座を丸ごと使えるので、扱いに気を付ける事。 https://docs.ntfy.sh/config/

## 残った未確かめ
- ntfy.sh の無料の一日 250 通（Limitations の節の字そのものは読めていない）。
- ntfy.sh 自身の cache の時間（12h は既定の値として書いてある）。
- 購読していない話題の扱い。
- 戻りの間隔が 5 秒か 10 秒か（公式の頁どうしで食い違う）。

---
受け取り：開いた頁は subscribe/api・publish・config・faq・subscribe/phone・ntfy.sh の値段の頁。publish の Limitations の節と config の Rate limiting の説明の節は、字そのものを読めておらず、要約で見ただけ。上の計算と見立ては、頁に書いてある数から私が足した物。
