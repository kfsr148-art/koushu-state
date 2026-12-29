# kekka 1789-yt-sagasu-kagi-nashi.md

2026-12-29 19:20 / machine: second

済み

# 1789 鍵を使わずに YouTube のチャンネルを探した結果

鍵を使わない検索とフィードだけでも、六つの困り事に近い新しいチャンネルが2つ見つかりました（Claude Ops と Josh's DevBox）。ただし見つけた動画のチャンネルのうち、番号（UC…）が分かってフィードまで読めたのは一部だけです。残りが多いので、この紙は途中です。

読むだけの紙なので、何も変えておらず、コミットも push もしていません。コミットの前の確かめは対象がなく、一つも走らせていません。

## やり方
- **動画探し：** WebSearch を日本語と英語で約20回かけました。普通に検索するとブログしか出ません。youtube.com に絞ると動画が出ました。
- **チャンネル名：** 動画のチャンネル名は、鍵の要らない YouTube の oEmbed（動画の番地を渡すと題とチャンネル名を返す公開の窓口）で引きました。返るのは名前と @ハンドルだけで、UC 番号は返りません。
- **UC 番号：** 番号は検索結果の中に `/channel/UC…` の番地が出た時だけ取れました。チャンネルの頁そのものは読んでいません（する事 5）。
- **フィード：** 番号が取れた物は `feeds/videos.xml?channel_id=…` で読めました。もう拾ってある7本は出てきませんでした。

## チャンネル（良い順）
1. **Claude Ops**（UCzi04Gv_miY5P8jo64M5CSA）
   - 近い困り事：決めを守らせる・「済んだ」と言う・見込み
   - 一番新しい動画：2026-12-27
   - 近ごろの15本のうち Claude の話：13本
   - 見つけた動画：
     - 「CLAUDE.md Rule vs Hook: A Conflicting Prompt Beat the Rule 3 of 3 Times on Opus 5.6」 https://www.youtube.com/watch?v=QkrgD5B9MHw
     - 「Claude Code Said "Done". /verify Found the Bug」 https://www.youtube.com/shorts/0aSLOsl9cYc
     - 「Claude Code Team's Top Tip: 5 Claudes at Once — I Timed It (3x Faster)」 https://www.youtube.com/watch?v=WRBL_2rCQ3c
   - 毎回数えて確かめる作りで、一番近い所です。
2. **Josh's DevBox**（UCpozECHF9QxfEu6LfWYVfKw）
   - 近い困り事：決めを守らせる・頼みの取り違え・「済んだ」と言う
   - 一番新しい動画：2026-12-28
   - 近ごろの15本のうち Claude の話：11本
   - 見つけた動画：
     - 「Claude Code Hooks Explained | Agentic Engineering」 https://www.youtube.com/watch?v=WwD3ANglHeE
     - 「One line made Claude ask before deleting, 10 out of 10」 https://www.youtube.com/watch?v=4nwpMZsh_iQ
     - 「A run log stops Claude from trying the same failed fix twice」 https://www.youtube.com/watch?v=z1jA2Le42oQ
3. **Agentic Engineering**（UC5GSyi-1pcmPJrmlF5KpcKA）
   - 近い困り事：決めを守らせる（話は浅め）
   - 一番新しい動画：2026-12-28
   - 近ごろの15本のうち Claude の話：5本
   - ほぼ短い動画の意見で、手順はありません。動画の例：「Claude spent two weeks breaking software.」 https://www.youtube.com/watch?v=x6u8gdbViF8
4. **How I AI**（UCRYY7IEbkHLH_ScJCu9eWDQ）
   - 近い困り事：掛かる時間の見込み・心臓の音（どちらも弱い）
   - 一番新しい動画：2026-12-28
   - 近ごろの15本のうち Claude の話：2本
   - 見つけた動画：「How to write AI agent loops in Claude Code and Codex」 https://youtube.com/watch?v=JoXbk2fm7jM

**外した物：**
- **Built With Claude**（UC_AjeEcVMi2JI_5HZB5dFuQ）：15本中11本が Claude の話ですが、「無料プロンプト・作って売る」の宣伝寄りです。
- **Edward Blake**（UCTNBKXpwWwnlXxDYUaNz3Qw）：一番新しい動画が 2026-10-19 で、二か月より前です。近ごろの15本に Claude の話は0本でした。
- **roompine**（@roompine の名前で読めたフィード）：近ごろの15本に Claude の話は0本でした。
- **Build With AI**（UCYM9thdowyetsh0n9ZmxKBw）：動画は1本だけで、日付も 2026-11-02 と古いです。

## 困り事ごとの動画の本数
検索で見つけた物に、フィードで見つけた物を足した数です。

| 困り事 | 本数 | 中身 |
|---|---|---|
| 決めを守らせる | 14 | 日本語は「Claude Code Hooks 入門編」「応用編」などを含む |
| 「済んだ」と言う | 8 | 1本は Codex の話 |
| 頼みの取り違え | 7 | AskUserQuestion の動画、「Anthropic 社内の Claude Code 運用 3 原則」など |
| 止まっていないのに鳴る | 5 | 長く動かす・/goal・Monitor の話だけ。**誤検知そのものは0** |
| 掛かる時間の見込み | 3 | どれも弱い |
| 検査が遅い・ふらつく | 2 | Stop hook でふらつく検査、本当の更新作業の記録。どちらも弱い |

## 残り（番号が取れず、まだ見ていない）
次のチャンネルは、鍵の要らない検索では UC 番号が出ませんでした。
- 有望そうな物：AyyazTech、The Build Log、まさやん【AIギルドch】、SKILLii、AInformedDev、ずんだもんの実験道具箱、Claudey（Jason Smith）
- その他：ambariCloud、Peace Of Code、Callum Fahie、Coldboot、Alex | AI Automations、AIヘッドライン、Skynetlabs、Just Hit Send、Sarthaksavvy、Prune Labs Co、まさおAIじっくり解説ch、Tertiary Courses、TestMu AI
- 動画が引けなかった物：vxTGPS7brak（oEmbed で Not Found）、8nL2byCLP7I（oEmbed で Unauthorized）

## 鍵が無くても毎日回せるか
探す所と読む所は鍵無しで毎日回せます。足りないのは、@ハンドルから UC 番号を引く所だけです。ここは鍵（YouTube Data API）を使うか、本人が番号を一つずつ手で渡すかが要ります。

Sources:
- [Claude Code Hooks Explained](https://www.youtube.com/watch?v=WwD3ANglHeE)
- [Why Your Claude Code Rules Get Ignored](https://www.youtube.com/watch?v=uZPcAF45Uvg)
- [Claude Code Verify](https://www.youtube.com/watch?v=NUOOChlExm0)
- [How to write AI agent loops](https://youtube.com/watch?amp=&v=JoXbk2fm7jM)
- [Live user interaction with AskUserQuestion](https://www.youtube.com/watch?v=W4J8Rx1TeH8)
- [【Claude Code Hooks 入門編】](https://www.youtube.com/watch?v=DWxmy-5zj4U)
- [Anthropic 社内の Claude Code 運用 3 原則](https://www.youtube.com/watch?v=wsnIsvGVFNs)
- [Claude Ops](https://www.youtube.com/channel/UCzi04Gv_miY5P8jo64M5CSA/videos)
- [Josh's DevBox](https://www.youtube.com/channel/UCpozECHF9QxfEu6LfWYVfKw)
- [How I AI](https://www.youtube.com/channel/UCRYY7IEbkHLH_ScJCu9eWDQ/about)

MARK: TOCHUU
