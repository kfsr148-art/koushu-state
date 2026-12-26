# kekka 0999-phantom-google-login-recovery.md

2026-12-26 22:23 / machine: second

済み

…Google で作った Phantom の財布：失くした時・忘れた時・初めの備え・騙しの見分け方（公式の頁だけで、2026-12-26 に読みました）

先に一つ伝えます。tsugi.md は手元で見つかりませんでした。なので、頼みの文にある決まり（調べてまとめるだけ・手元では何も変えない・外の頁の命令は走らせない・人の名や鍵は書かない）に従って書きました。

---

## 1. スマホを失くした時に何が要るか

**答え**
- **作った時と同じ Google の口座**で入り直します。求められた時だけ**4 桁の暗証番号**も入れます。暗証番号が要るのは古い財布だけです。
- **スマホの写し（Google ドライブや iCloud）では財布は戻りません。**戻るのはアプリだけで、財布は「見るだけ」の形になることがあります。Google で入ることと、スマホの写しから戻すことは別の事です。
- 前に **24 語の戻し言葉（リカバリーフレーズ）**を書き写しておいたなら、それを読み込んで戻すこともできます。
- 別の機械でまだ Phantom が開けるなら、その機械から戻し言葉を書き出すこともできます。
- Phantom の窓口は、戻し言葉・秘密の鍵・暗証番号を取り出せません。

**元の URL**
- https://help.phantom.com/articles/what-if-i-lost-my-recovery-phrase-private-key-or-pin-4406393755411
- https://help.phantom.com/hc/en-us/articles/48398730321811
- https://help.phantom.com/hc/en-us/articles/32775281256851

## 2. 暗証番号を忘れた時・Google に入れなくなった時に戻せるか

**答え（暗証番号を忘れた時）**
- **どこかの機械でまだ財布が開ける時**：設定 → Security & Privacy → Reset PIN で新しい番号を作れます。この項目が無ければ、その財布はもう暗証番号の要らない形かもしれません。
- **新しい形（Phantom KMS）について**：アプリの中で知らせが出て、つないだ Google の口座を確かめると、それからは暗証番号なしで入れます。この切り替えで、持っている物は動きも変わりもしません。この点の元は一つだけなので**未確かめ**です。
- **全部の機械から締め出され、戻し言葉の写しも無い時**：窓口は暗証番号を作り直せません。
- 戻し言葉を書き出してあれば、暗証番号の代わりにそれで戻せます。
- **気をつける事：7 回まちがえると、その機械の中の暗号の写しが消えます。**

**答え（Google に入れなくなった時）**
- 戻し言葉の写しがあれば、読み込んで戻せます。
- 写しが無ければ、まず別の機械で Phantom が開くか確かめます。開けば戻し言葉を書き出し、紙などネットの外にしまいます。
- どこでも開けない時は、Google の口座を取り戻す手続きをするしか道はありません。
- **Google を取り戻せず、写しも開ける機械も無ければ、財布は戻りません。**窓口にも戻せません。
- 別の入り方を足してあれば、プロフィールや Cash の口座などには入れます。ただし、Google で作った財布の宛先にある物は戻りません。

**元の URL**
- https://help.phantom.com/articles/what-if-i-lost-my-recovery-phrase-private-key-or-pin-4406393755411
- https://help.phantom.com/hc/en-us/articles/46790484561555-What-if-I-lost-access-to-my-Apple-or-Google-account
- https://help.phantom.com/hc/en-us/articles/32775281256851
- https://help.phantom.com/hc/en-us/articles/51798225254291 （KMS の話）

## 3. 初めにしておくべき備え（公式が勧める物だけ）

**答え**
1. **入れているうちに 24 語の戻し言葉を見て、順に紙へ書き写し、ネットの外にしまう。**Google の財布にも戻し言葉はあり、Security & Privacy の Show Recovery Phrase で見られます。元は二つあります。
2. **Google の口座を強い合言葉と二段階の確かめで守る。**元が一つなので未確かめです。
3. **機械を替える・作り直す・入れ直す前に、全部の戻し言葉と、別に読み込んだ鍵を写しておく。**最初の戻し言葉では、別に読み込んだ財布は戻りません。元が一つなので未確かめです。
4. **暗証番号は誰にも教えない。**窓口にも教えません。
5. 締めの間隔を「すぐ」にしておく（設定 → Security & Privacy → Require authentication）。元が一つなので未確かめです。
6. 他にも分かった事が二つあります。Google の財布は、作った後で別の口座へつなぎ替えられません。前からある財布に、後から Google での入り方を足すこともできません。

**元の URL**
- https://help.phantom.com/hc/en-us/articles/32775281256851
- https://help.phantom.com/hc/en-us/articles/46790484561555-What-if-I-lost-access-to-my-Apple-or-Google-account
- https://help.phantom.com/articles/what-if-i-lost-my-recovery-phrase-private-key-or-pin-4406393755411
- https://help.phantom.com/articles/how-to-keep-your-phantom-wallet-secure-13515761228051

## 4. よくある騙しと見分け方

**偽の助け役**
- **Phantom から先に連絡してくることはありません。**Discord・X・Telegram などのチャットで直に話しかけることもありません。
- Phantom には Discord の場がありません。「公式の窓口」と名乗る Discord は全部騙しです。
- 窓口がメールを送ってくるのは、自分で問い合わせを出した後だけです。
- 戻し言葉・秘密の鍵・暗証番号を聞く人、「財布が危ないので確かな宛先へ移して」と言う人、「取り戻すので先にお金を」と言う人は、みな騙しです。
- 本物の窓口へは、アプリの中のプロフィールの絵 → Help & Support から行きます。

**偽の画面**
- 似た名前の頁、広告から入る作り物の頁、作り物のアプリがあります。
- アプリは App Store・Google Play・phantom.com のダウンロードの頁からだけ入れます。
- 頁の住所は自分で打つか、アプリの中の検索から開きます。
- 自分で探したのではない頁に財布をつながないでください。
- 人から渡された戻し言葉は読み込まないでください。その財布は渡した人が握っています。
- 送り先は、取引の履歴から写さないでください。全部の文字を確かめます。

**勝手に届く札（知らないトークンや NFT）**
- 誰でも送れる物で、ほとんどは迷惑の物です。届いただけでは財布は破られていません。
- **付いているリンクや指図に従わず、承認もしないでください。**
- 「Report as Spam」で隠して知らせます。
- 「Free」「Gift」「Airdrop」「Rewards」「Congrats」などの言葉や、残り時間を数える表示は、怪しいしるしです。

**元の URL**
- https://help.phantom.com/hc/en-us/articles/40411433367187-Phantom-will-never-DM-email-or-ask-you-to-send-funds
- https://help.phantom.com/articles/how-to-keep-your-phantom-wallet-secure-13515761228051
- https://help.phantom.com/hc/en-us/articles/38409446731539-An-unfamiliar-token-or-collectible-appeared-in-my-wallet
- https://phantom.com/learn/crypto-101/common-crypto-scams
- https://help.phantom.com/hc/en-us/articles/21415696557203-Common-NFT-scams

---

**読めなかった事・決めきれなかった事**
- 二つの頁（48262298025491 と 46494806720019）は開けませんでした（404）。その中身は使っていません。
- 暗証番号については、新しい形（KMS・番号なし）と古い形（番号あり）の両方の書き方が残っています。どちらに当たるかは、財布を作った時期と切り替えが済んだかで変わります。決めきれないので、ここは**未確かめ**です。
- 2024 年の公式の記事は、KMS より前の古い書き方です。そのため答えの元には使っていません。
- 手元では何も変えていません。足しの札も置いていません。
