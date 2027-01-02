# kekka w1328-wake-kazu.md

2027-01-02 20:12 / machine: second

済み

紙は分け終わっていません。列にも何も書かれていない状態で止めています。直しはまだ一手もしておらず、commit も push もしていません。

**何が起きたか**
1. `node kakari.js mite 1328 --kami w1328-wake-kazu.md` の答えは `suru: wakeru`・`hajime: true` で、「48枚に分ける」でした。それに従って48枚の紙を作りました（置き場は `~/.claude/nidaime-jobs/w1328-wake-kazu/wake/`）。
2. `wakeru` に48枚を渡すと、`{"dame":true,"why":"分ける紙が48枚（--kami はちょうど32枚・枠 1327）"}` で断られました。
   - kakari.js の中の決まりは `WAKE_MAI = 32` です。
   - もう一度 `mite` を見ると「32枚に分ける」に変わっていました。作業の間に、分ける枚数の決まりが48から32に書き替わったと見ています。
3. 列の道具が32枚しか受けないので、32枚に組み直しました（置き場は `wake32/`）。
   - 分け 1 は直しの本体です（量40分・panel-core.js・panel-view.js・panel.html・panel-check.js・panel-ver.txt）。同じファイルに触る段は全部この一枚にまとめました。
   - 分け 2〜32 は読むだけの確かめで、量は15分か30分です。どれも「分け 1 が済んでから」の順にしてあります。
   - 中身は、panel-check.js の12か所、320px と 390px で三桁の数が崩れないか、30分・1時間・2時間後の数が本物の列と合うか、16人同時の二回、済んでから数が変わるまでの秒、1台目と2台目の行が今のままか、などです。
4. 32枚で `wakeru` を回すと、途中で止まりました。道具の timeout（50秒）に当たり、exit 124 です。
   - 出た字：`{"dame":true,"why":"shigoto/w1328-wake-kazu-wake-28.md を置けない","oita":["w1328-wake-kazu-wake-1.md", …, "w1328-wake-kazu-wake-27.md"]}`
   - 紙の1〜27枚目は shigoto/ に置かれましたが、列（narabi.json）は書かれていません。`mite` は今も `hajime: true` のままです。
5. やり直すと、置かれた27枚が宙に浮き、名前もずれた紙がもう一度置かれます。なので同じ命令は試し直さず、`tomari.js add --key w1328-wakeru --kind 作りの穴` に訳を控えました（作法58）。

**残り3件**
1. shigoto/ に置かれた `w1328-wake-kazu-wake-1〜27.md` を列に繋ぐか片付けるかを決め、32枚での `wakeru` をやり直す。
2. 分け 1 の直し：共通の列・テーブル・箱の「わけ」に数を一つ出し、版を433に上げ、panel-check.js も合わせる。
3. 分け 2〜32 の確かめ。

- 門：core.hooksPath が `.githooks` なのは見ました。ほかの門（node --check・split-build・serifu・pre-commit・push-mine.ps1）は、commit をしていないので走らせていません。
- 版：432 のままです。

確かめ：git show HEAD:panel-ver.txt
出るはず：432
MARK: TOCHUU
