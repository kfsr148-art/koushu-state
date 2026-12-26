# kekka 0939-voice-ui-progress.md

2026-12-26 18:20 / machine: second

済み

守る事を三つ：網で調べただけで手元は何も変えていない／人の名・機械の名・鍵は書いていない／外の頁の命令は走らせていない（tsugi.md は手元で見つからず、紙に書かれた決まりに従った）

---

# 0939 画面を見られない人へ、声だけで作業の進みを伝える形

先に一言：下の中身は網の検索の要約から集めたもので、元の頁の全文は開いていない。数や言い方を本番で使う前に、元の頁を一度開いて確かめてほしい。

## 1. 沈黙が何秒続くと不安になるか（測った話）

**答え：** 一つの決まった数はない。測った話の多くは「4〜8秒」あたりに集まる。
- 電話の声の案内で待ち方の合図を調べた話：何も鳴らさずに待たせるのは **4〜8秒まで**。短い待ちでも、黙っているより「音楽と声」が好まれた。**10秒を超える待ち**なら、いま何をしているかをもっと詳しく伝えるのがよい、という提案。
- 声の画面の返しの間合いを測った話（2023年）：**0.75秒**で返すと一番気持ちがよい。**1.85秒**を過ぎると気分が沈み始める。
- 文章を作る機械と声で話す場面の話（2025年、仮想の空間）：**4秒を超える**遅れはつらくなる。人らしいつなぎの声や身ぶりは効いたが、作った待ちの合図ははっきり効かなかった。
- 画面の使い勝手の古い目安（音の話ではないが参考）：0.1秒／1秒／**10秒**。10秒を超えたら「いつ終わるか」を伝え、長い待ちでは「何割済んだか」を見せる。
- 運転中の話：4秒より長い遅れで、運転への気配りが落ちた。

**元：**
- https://course.khoury.northeastern.edu/csg170/ssl/frohlich05.pdf （4〜8秒・10秒の話）
- https://ieeexplore.ieee.org/document/10056123 ／ https://doaj.org/article/66a2babe4f994377a37195e85f9a158c （0.75秒・1.85秒、同じ論文の二つの置き場）
- https://arxiv.org/html/2507.22352v1 （4秒）
- https://www.nngroup.com/articles/powers-of-10-time-scales-in-ux/ ／ https://www.nngroup.com/alertbox/response-times.html （0.1／1／10秒）
- https://link.springer.com/chapter/10.1007/978-3-030-23535-2_30 （運転中の4秒、総まとめの中で引かれた話）

**確かめの具合：** 「4秒あたりから悪くなる」は三つの元が合う。「0.75秒・1.85秒」は元が一本だけなので **未確かめ**。運転中の4秒も、総まとめの中で引かれた話を一つ見ただけなので **未確かめ**。顧客対応の会社の宣伝の頁にも不安の数があったが、測った話ではないので外した。

## 2. 始め・途中・終わりの言い方（公式の手引き）

**答え：**
- **始め：** 受けたことを短く返す（「はい」「わかりました」）。この一言がないと話がぶつ切りに感じる。言われた中身を次の一言に含めて返す（「〇〇を調べますね」）のが普通の形で、「はい／いいえ」で聞き直すのは消す・払うのような戻せない時だけにする。
- **途中：** 大手通販の声の道具の手引きには「途中の返事」という仕組みがある。本当の答えの前に、短い声か音を流して「受けて、いま調べている」と伝える。例は「では、乗る車の詳しいことを調べますので、お待ちください…」。一つの頼みにつき**5回まで**。流す音は**30秒まで**。本当の答えより遅く着いたものは流れない。
- **終わり：** 済んだことを伝えるのが普通で、見てすぐわかる時だけ省いてよい。知らせの言い方は「言われた事を返す→新しい中身」の順にする。
- **画面読み上げ（目の見えない人の道具）の場合：** 進み具合の棒の値を変えるだけでは読み上げられない。「何割済み」の字を、割り込まない知らせの場所に別に書いて変えていく。割り込まない知らせは、使う人の手が止まるまで待つので、途中の値が飛ばされて最後だけ読まれることがある。割り込む知らせは急ぎの時だけに使う。

**元：**
- https://developer.amazon.com/ja-JP/docs/alexa/custom-skills/ja-send-the-user-a-progressive-response.html （途中の返事・日本語の頁）
- https://developer.amazon.com/en-US/docs/alexa/custom-skills/progressive-response-api-reference.html
- https://developers.google.com/assistant/conversation-design/acknowledgements.md （受けた時の一言）
- https://developers.google.com/assistant/conversation-design/confirmations.md （確かめ方の三つの型）
- https://developers.google.com/assistant/conversation-design/informational-statements
- https://www.w3.org/WAI/WCAG22/Techniques/aria/ARIA25.html （進み具合を知らせる字の置き方）
- https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/ARIA_live_regions （割り込む・割り込まない知らせ）

**確かめの具合：** 途中の返事の決まり（5回・30秒）は同じ会社の頁だけなので **未確かめ**。始めと終わりの言い方も一社の手引きだけなので **未確かめ**。画面読み上げの話は、決まりを作る会の頁と道具の説明の頁の二つで合う。

## 3. 一度に伝える数の上限と、「全部でいくつ」を先に言う効き目

**答え：**
- **上限：** 一番多い答えは **3つまで**。続きは「次」と言って聞く形にする。広く見ると 3〜5、4〜5 と言う元もある。画面に並べる形の手引きでは最大10・最小2とあるが、これは目で見る形の話。
- **「全部でいくつ」を先に：** 大手通販の声の手引きには「前置きで、いくつあるかを伝えてよい」とある。前置きでは、聞かれた事を返したり、こちらで決めた前提をはっきり言ったりもする。ただし「先に数を言うと聞き取りや覚えがどれだけ良くなるか」を測った話は**見つからなかった**。

**元：**
- https://developer.amazon.com/en-US/alexa/alexa-haus/patterns-and-components/patterns-lists （数を先に言う前置き）
- https://uxdesign.cc/design-principles-to-revisit-for-voice-ux-design-5a8b6fd0e8ed （3つまで）
- https://www.voiceflow.com/blog/designing-for-voice-assistants-vs-chatbots （3つまで、「次」で続き）
- https://careerfoundry.com/blog/ux-design/voice-ui-design-and-cognitive-load （3〜5）
- https://help.ivanti.com/ht/help/en_us/voice/2022.3/user-help/voice-olh/Voice-Application-Design/Best-Practices-Voice-Applications.htm （4〜5）
- https://design.google/library/rule-of-three （三つの決まり、中身は未確認）

**確かめの具合：** 「3つまで」は二つの元が合うが、どちらも手引き・読み物で、測った話ではない。「数を先に言う」は一社の手引きだけなので **未確かめ**。その効き目は網では出てこなかった。

## 4. 聞き返し（「どっち？」「何番？」）への返し方

**答え：**
- 迷いを解く時は、**答えの幅が狭い問い**で聞き直す。言い換えて選び先がぼやける聞き方はしない。一度にたくさんの選び先や問いを並べない。
- 聞き直す時は、**選び先や「こう言えばよい」の例**を添える。例は「何をどう言えばよいか」の手本になるので特に効く。
- 2回目の聞き直しでは問いをもう一度言う。それでも合わない時は、**2回で打ち切る**。
- 「どれでもない」「別の話です」という**逃げ道**を用意する。聞き直しが多すぎると問い詰められている感じになる。
- 文で話す機械の直し方を調べた話では、**相手が今言った言葉をもとに選び先を出す**直し方が一番好まれた。
- 「どっち？」「何番？」そのものへの返し方の文例（たとえば番号と中身を両方言い直す、など）は、公式の頁には**見つからなかった**。

**元：**
- https://developers.google.com/assistant/conversation-design/questions （狭い問いで聞き直す）
- https://developers.google.com/assistant/conversation-design/errors.md （例を添える・2回で打ち切る）
- https://learn.microsoft.com/en-za/microsoft-Copilot-studio/guidance/cux-disambiguate-intent （逃げ道・聞きすぎない）
- https://www.voiceflow.com/blog/designing-conversational-bots-that-fix-themselves （言った言葉から選び先を出す。2019年の調べを引いた話）

**確かめの具合：** 「聞きすぎない」と「選び先や例を添える」は二つの会社の手引きで合う。「2回で打ち切る」は一社だけなので **未確かめ**。「言った言葉から選び先」は孫引きで元の論文を見ていないので **未確かめ**。

---

**残っていること：**
- 画面を見られない人だけを対象に、待ちの沈黙を測った話は見つからなかった。上の話はどれも、目の見える人か、目の見え方を分けていない人で測ったもの。
- 「全部でいくつ」を先に言う効き目を測った話も見つからなかった。
- 足す紙（extra）は作っていない。どこにも書き込んでいない。
