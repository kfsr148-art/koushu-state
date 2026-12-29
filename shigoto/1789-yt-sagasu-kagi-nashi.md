# 1789 知らない YouTube のチャンネルを、鍵を使わずに探す（読むだけ・その他）

読むだけの紙です。何も変えない。書くのは kekka の一枚だけ。

- 見：main:state.json で、棚の 122 番（枠 959 の続き）が残っているのを見た。
- 本人の頼み（12-29 19:10・声）：棚の 122 番（知らないチャンネルを探して動画を拾う仕事）を、消さずに進める。掘り出しをした物に近い動画を拾ってほしい。
- 122 番は、YouTube の検索の鍵が無くて止まっている。この紙は、鍵の要らない普通のネットの検索で、同じ物がどこまで拾えるかを見る。

## する事
1. ネットの検索（WebSearch）で、次の六つの困り事に近い YouTube の動画を探す。日本語と英語の両方で、Claude Code の話の物。
   - 決めを守らせる（enforce・hook・guardrail）
   - 済んでいないのに「済んだ」と言う（hallucination・evidence・verify）
   - 検査が遅い・ふらつく（flaky・incremental）
   - 止まっていないのに鳴る（heartbeat・watchdog・誤検知）
   - 掛かる時間の見込み（estimate・duration）
   - 頼みの取り違え（clarify・ambiguity・聞き返し）
2. 見つけた動画のチャンネルを一つずつ、`https://www.youtube.com/feeds/videos.xml?channel_id=…` で読めるか見る。読めた物は、一番新しい動画の日付と、近ごろの15本のうち Claude の話が何本かを書く。
3. もう拾っている次の7本は外す：UCkI2cTH_AYUynvtrC_J2lAQ・UCvHpETRVi1tXeRJoYiXHJqw・UCIAk415K5Z3GvKfwMbb5GWA・UCRxPq02pjQS_ax60gcTSDHQ・UC1fjHtboXa0ZxJQD7FOtwpQ・UCMb9OTW1GQL7q3mUqFeYD5g・UCVmHbp7L5_SY7WkG0hSwh0g
4. 宣伝ばかりの所、二か月より前から新しい動画が無い所は外す。
5. 断られた頁を、別の道で取りに行かない。鍵・会員登録・YouTube の画面の自動の読み取りは使わない。

## 返す形
- チャンネルごとに：名・番号（UC…）・六つのどれに近いか・一番新しい日付・15本のうち Claude の話の本数・見つけた動画の題と番地。良い順。良い物が無ければ0でよい。
- 六つの困り事ごとに、見つけた動画の本数。
- 終わりに一行：鍵が無くてもこの仕事が毎日回せるか、鍵が要るなら何が足りないか。
- 全部見たら `MARK: OWARI`、途中なら残りを書いて `MARK: TOCHUU`。
