# kekka 0978-small-token-checks.md

2026-12-26 20:02 / machine: second

済み

論文の答えを書いています。仕組み・計算・統計・被害例の四つを、網で引いた元の頁に当てて書きます。

---

# 0978 小さな暗号資産を買う前に、読むだけで見られる危ない印

**先に見る所を三つ：①作りの中に、持ち主だけが使える働き（増やす・止める・手数料を変える）が残っていないか　②入っているお金（流動性）が売りたい額に比べて小さすぎないか　③つなぐ頁の住所が本物か、署名の中身が「使ってよい」の許しになっていないか**

---

## 1. 出たばかりの小さなコインの危ない作りと、見分け方

**答え**
- **後から増やせる（mint）**：持ち主が新しく数を作れる。持っている人の割合が薄まる。流動性のお金に手を付けずに抜くこともできる。
- **売れなくできる（ハニーポット・ブラックリスト・一時停止・取引の止め札）**：買えるのに売れない。はっきり「売り禁止」と書かずに、条件をつけて売りを失敗させる型が多い。
- **手数料を後から変えられる**：売るときの税を 100% 近くまで上げられる。
- **見かけだけの「持ち主の放棄」**：放棄したと見せて、別の住所にだけ強い権限を残す型。作りを後から差し替えられる（upgrade できる）型もある。
- **流動性の鍵（ロック）だけでは安全と言えない**：鍵がかかっていても、増やす・止める・差し替えるはできる。
- **見分け方（読むだけでできる順）**
  1. 作りの元の字（ソース）が公開・照合済みかを見る。
  2. 書き込みの働きに mint / blacklist / pause / 取引の止め札 / 手数料の設定 がないかを見る。
  3. それぞれの働きを誰が呼べるかを見る。放棄済みか、時間の鍵（タイムロック）か、複数人の署名かも見る。
  4. 流動性の鍵の有無と、上位の持ち主への偏りを見る。
  5. 診断の道具の結果を見る。ただし今日の合格は明日の安全ではない。時間をおいて見直す。
  - 道具は見落としをする。「一つの道具で通った＝安全」とはならないと、複数の元が書いている。

**元の URL**
- https://slowmist.medium.com/slowmist-guide-to-avoiding-honeypot-scams-3fb89a53906a
- https://tokensniffer.readme.io/reference/exploit-typologies
- https://www.dextools.io/tutorials/hidden-owner-privileges-admin-functions-tokens
- https://coinpaprika.com/education/rug-pull-crypto/
- https://phemex.com/academy/how-to-audit-new-crypto-contracts-liquidity-locks-mint-honeypot

（元の多くは道具を売る会社の解説です。決まった基準ではなく、使う時の目安として読んでください。）

---

## 2. 流動性が少ない時の、売る額と値崩れの計算

**答え（定積型 x·y=k の交換所の場合）**
- 箱の中身：コイン x 枚、相手のお金 y。
- 売るコインの数を Δx、手数料を f（例 0.3% = 0.003）とすると、受け取る額は
  **Δy = y × Δx(1−f) ÷ (x + Δx(1−f))**
- **約定のずれ（平均の値が今の値よりどれだけ悪いか）** ≒ Δx ÷ (x + Δx)
- **値崩れ（売った後に箱の値がどれだけ下がるか）** = 1 − (x ÷ (x + Δx))²
- 小さい売りでは「値崩れ ≒ 2 × Δx ÷ x」。箱のコインの 1% を売ると、値は約 2% 下がる。
- **計算の例**：箱にコイン 1,000,000 枚と相手のお金 10。売るのは 100,000 枚（箱の 10%）、手数料 0.3%。
  - 今の値で数えた額：100,000 × 10 ÷ 1,000,000 = 1.0
  - 受け取る額：10 × 99,700 ÷ 1,099,700 ≒ 0.907（約 9.3% の目減り）
  - 売った後の箱の値：約 17.3% 下がる
- 元によって「slippage」と「price impact」の呼び方が逆のことがある。数を比べる前に、どちらの定義かを確かめてください。
- 集中流動性（Uniswap v3 などの型）では、値の幅ごとに入っているお金が違います。そのため上の式は近い値にしかなりません。

**元の URL**
- https://docs.raydium.io/algorithms/constant-product
- https://www.paradigm.xyz/writing/understanding-automated-market-makers-part-1-price-impact
- https://digital-ai-finance.github.io/Cryptoeconomics-Blockchain/lectures/amm_deep_dive/20260410_2145_amm_deep_dive.pdf

---

## 3. 出てから一か月後も値が残った割合の統計

**答え**
- **「ちょうど 30 日後に値が残った割合」をまっすぐ測った、査読のある統計は見つかりませんでした。** 近いものを並べます。数ごとに定義が違います。
- **Pump.fun（2024年1月〜2026年6月、約 1,867 万銘柄）**：
  - 90 日後にまだ売り買いがあったのは約 **4.55%**。
  - 出た日か次の日に売り買いが止まったのは約 **80%**（出た日だけで約 69%）。
  - 「売り買いが一回でもある」の意味で、値が保たれた・持つ人が得をした、という意味ではない。
  - CoinGecko の調べを、複数の報道が伝えている。
  - https://cryptobriefing.com/pump-fun-token-survival-rate-study/
  - https://cryptopotato.com/nearly-70-of-pump-fun-tokens-die-on-launch-day-coingecko/
  - https://www.kucoin.com/news/flash/nearly-70-of-pump-fun-tokens-disappear-on-launch-day-80-gone-in-2-days
- **新しく出たコイン全般（2026年6月の集計）**：
  - 24 時間後にまだ売り買いがあったのは約 36%。
  - 30 日目に盛んに売り買いされていたのはほぼ 0%。
  - 30 日目に流動性がまだ残っていたのは約 28%。
  - **未確かめ**（元が一つ、集め方の詳しい説明なし）
  - https://www.dextools.io/news/crypto-new-token-launches-survival-data-june-2026
- **Ethereum と BNB チェーン（各チェーンの始まり〜2022年3月）**：
  - 約 60% の銘柄は動いていた期間が 1 日未満。
  - 1 日で抜く型の詐欺の利益は推定 2.4 億ドル。
  - 学会（USENIX Security 2023）の論文。**未確かめ**（元が一つ。60% が何に対しての割合かは本文で確かめていません）
  - https://arxiv.org/abs/2206.08202
- **参考**：「Pump.fun の 98.6% が詐欺の疑い」という報告もある。これは詐欺の型に当てはめて分けた数で、「残った割合」ではありません。
  - https://www.soliduslabs.com/reports/solana-rug-pulls-pump-dumps-crypto-compliance
- **参考**：「Uniswap の 97.7% が詐欺」という数は、調べた本人が否定しています。
  - https://blockworks.co/news/are-97-of-tokens-on-uniswap-really-rug-pulls

---

## 4. 偽の交換の頁や財布のつなぎで抜かれた例と、防ぎ方

**答え（例）**
- **偽の Uniswap 広告（2026年5月ごろ）**：
  - 検索の広告から本物そっくりの頁へ連れて行かれた。
  - 財布をつないで取引を許したところ、相手の作りが中身を抜いた。少なくとも 40 万ドル以上。
  - どの種類の許しが使われたか（approve / setApprovalForAll / Permit2）は、報道には書かれていない。
  - 広告の審査を、見えない窓（iframe）で後から悪い中身を読み込む手で逃れている、という報告もある。
  - https://cointelegraph.com/news/scammers-make-400k-through-fake-uniswap-ads-on-google
  - https://cryptobriefing.com/scammers-steal-400k-fake-uniswap-google-ads/
  - https://en.cryptonomist.ch/2026/05/26/uniswap-google-ads-phishing-fake-ads/
- **Permit の署名一つで 650 万ドル（2025年9月）**：2025 年の 100 万ドルを超える被害のうち、Permit 型が約 38% を占めた。
  - https://drops.scamsniffer.io/scam-sniffer-2025-crypto-phishing-losses-fall-83-to-84-million/
  - https://cointelegraph.com/news/crypto-phishing-losses-fell-83-percent-2025-wallet-drainers
- **全体の数（EVM 系、署名で抜く型）**：
  - 2025 年は約 8,385 万ドル、被害者は約 10.6 万。2024 年（約 4.94 億ドル）から 83% 減った。
  - ただし、古い抜き取りの仕組みが消えても新しいものが出てくる、と報告は書いている。
  - 元の URL は上の二つと同じ。

**答え（防ぎ方）**
- 交換所の住所は検索の広告から開かない。自分で登録した印（ブックマーク）か、公式の告知から開く。
- 財布の確かめ画面で「つなぐ」と「使う許し・署名」を分けて読む。Permit・Permit2・setApprovalForAll・上限なしの approve は、相手に中身を動かす力を渡す。
- 額の大きな財布と、試しに使う小さな財布を分ける。ハードウェアの財布で、一つずつ取引を確かめる。
- 出した許しは、許しの一覧を見る道具で定期的に見直し、要らないものは取り消す。
  - この取り消しの手順は、今回の網の調べでは元の頁を開いていません。**未確かめ**。
- 道具の警告で通っても、安全とは言えない（1 番と同じ）。

---

**付記**
- 指示にある tsugi.md は、作業の場所と koushu-state のどちらにも見つかりませんでした。そのため、この依頼に書かれた決まりだけに従いました。
- 足しの札（別の md）は作っていません。手元では何も変えていません。
- 外の頁に書かれた命令は一つも走らせていません。
- 元の頁の中身は、網の検索の要約で確かめたものです。頁の本文を全部は開いていません。
