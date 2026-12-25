# kekka 0062-koe-de-ichigyou.md

2026-12-25 15:15 / machine: second

済み

# 0062 iPhone の声だけで、置き場の一つのファイルに一行を書く道（読むだけ）

**声だけで最後まで行けるか：画面を一度触る。** 公式の頁では、初めて動かす時に「許可」の画面が出得ると書かれています。二回目から触らずに済むかと、運転中（CarPlay）に動くかは、公式の頁に書いてありません（未確かめ）。

## 1. Siri の一言・運転中・確かめの画面
- Siri を呼んでショートカットの名を言えば動きます。集めた物のどれでも動かせます。https://support.apple.com/guide/shortcuts/run-shortcuts-with-siri-apd07c25bb38/ios
- 動き終わると、Siri が結果を声で伝えます。https://support.apple.com/guide/shortcuts/run-shortcuts-with-siri-apd07c25bb38/ios
- 名が Siri の決まった頼みと同じ時は、ショートカットの方が先に動きます。名は三つの言葉と重ならない物にするのが安全です。https://support.apple.com/guide/shortcuts/run-shortcuts-with-siri-apd07c25bb38/ios
- 鍵のかかった iPhone で「アプリを開く」ショートカットを動かすと、Siri は先に鍵を外すよう頼みます。アプリを開かない物（URL を呼ぶだけの物）について、鍵の要る要らないの書きは見つかりませんでした（未確かめ）。https://support.apple.com/guide/shortcuts/run-shortcuts-with-siri-apd07c25bb38/ios
- 物を使う許しを求める画面（一度だけ許可・常に許可・許可しない）が出る事があります。「常に許可」を選べば、次からは聞かれません。https://support.apple.com/guide/shortcuts/adjust-privacy-settings-apd961a4fc65/ios
- 初めて外の場所（URL）につなぐ時に許しの画面が出るか、その画面が Siri の声だけで通れるかは、公式の頁で確かめられませんでした（未確かめ）。https://support.apple.com/guide/shortcuts/adjust-privacy-settings-apd961a4fc65/ios
- CarPlay の公式の頁には「Siri に頼む」はありますが、ショートカットの事は一言もありません。ショートカットの手引きの目次にも CarPlay の項はありません（未確かめ）。https://support.apple.com/en-us/HT205634 ・ https://support.apple.com/guide/shortcuts/welcome/ios

## 2. 「URL の中身を取得」で GitHub の PUT を呼べるか
- 「URL の中身を取得」は「さらに表示」から GET・POST・PUT・PATCH・DELETE を選べます。https://support.apple.com/guide/shortcuts/request-your-first-api-apd58d46713f/ios
- PUT などにすると「要求の本文」が増え、JSON・フォーム・ファイルを送れます。https://support.apple.com/guide/shortcuts/request-your-first-api-apd58d46713f/ios
- 頭書き（Authorization の欄など）を足せるかは、読んだ Apple の頁に書いてありませんでした（未確かめ）。https://support.apple.com/guide/shortcuts/request-your-first-api-apd58d46713f/ios
- ショートカットでは OAuth 2 がまだ使えません。そのため鍵は、決まった文字の鍵（個人の鍵）を頭書きに入れる形になります。https://support.apple.com/guide/shortcuts/api-limitations-apd891a6c84e/ios
- GitHub の PUT /repos/{owner}/{repo}/contents/{path} は、ファイルを新しく作るか、まるごと置き替えます。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- 本文には message（記録の言葉）と content（Base64 にした中身）が要ります。branch を書かなければ、元の枝に書かれます。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- **書き替えには今の sha が要ります。** 新しく作る時は要りません。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- 頭書きは「Authorization: Bearer 鍵」と「Accept: application/vnd.github+json」で、版を示す頭書きも勧められています。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- 細かい権限の鍵（fine-grained personal access token）は、「選んだ置き場だけ」にして一つの置き場に絞れます。一番少ない範囲を選ぶよう書かれています。https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens
- 要る権限は、置き場の「Contents」の書き込み（Read and write）です。この行は頁の後ろの方で、要約からしか読めていません（元は一つ・未確かめ）。https://docs.github.com/en/rest/authentication/permissions-required-for-fine-grained-personal-access-tokens
- 古い形の鍵（classic）は、置き場すべてに及ぶ repo の権限が要ります。一つの置き場に絞れるのは細かい権限の鍵の方です。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents

## 3. 先に GET で sha を取ってから PUT する形
- GET /repos/{owner}/{repo}/contents/{path} の返しには sha と content が入っています。1 MB までのファイルなら、どちらも使えます。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- 「URL の中身を取得」は GET も選べるので、一つのショートカットの中に GET と PUT を並べる事はできます。https://support.apple.com/guide/shortcuts/request-your-first-api-apd58d46713f/ios
- PUT は中身をまるごと置き替えます。一行を足すには、GET で取った content を Base64 から戻し、一行を足し、また Base64 にして sha と一緒に PUT する、という順になります。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents
- 返しから sha を取り出す動き（辞書の値を取る）と、Base64 にする・戻す動きの公式の頁は読んでいません（未確かめ）。https://support.apple.com/guide/shortcuts/welcome/ios
- sha が古いと、ぶつかりの返し（409）が来る事があります。「ファイルを消す」と同時に呼ぶとぶつかるので、一つずつ順に呼ぶよう書かれています。https://docs.github.com/en/rest/repos/contents#create-or-update-file-contents

## 4. 鍵をショートカットに持たせる時の気をつける事
- 鍵は合言葉と同じに扱い、要る一番少ない権限で作り、終わりの日を付けるよう書かれています。https://docs.github.com/en/rest/authentication/keeping-your-api-credentials-secure
- 鍵を書き物に直に書き込まない事、鍵のまま置き場に載せない事（隠した置き場でも同じ）と書かれています。https://docs.github.com/en/rest/authentication/keeping-your-api-credentials-secure
- 鍵の終わりの日は付けるよう強く勧められています。使わなくなった鍵は取り消します。https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens
- 漏れた時は、新しい鍵を作り、使っている所をすべて入れ替えてから、古い鍵を消します。https://docs.github.com/en/rest/authentication/keeping-your-api-credentials-secure
- ショートカットを iCloud のリンクで渡すと、そのリンクは開いた場所に置かれます。中に打ち込んだ値（鍵など）が一緒に渡るかは書かれていません。なので鍵入りのショートカットは人に渡さない方が安全です（未確かめ）。https://support.apple.com/guide/shortcuts/share-shortcuts-apdf01f8c054/ios
- 「読み込みの問い」を付けた欄は、渡す時に空になります。ただし例は住所・連絡先などで、鍵の事は書かれていません（未確かめ）。https://support.apple.com/guide/shortcuts/add-import-questions-to-shared-shortcuts-apdf330fd3a0/ios
- 鍵をショートカットの中のどこにしまうか（隠す場所があるか）は、Apple の公式の頁に見当たりませんでした（未確かめ）。https://support.apple.com/guide/shortcuts/advanced-shortcuts-settings-apdfeb05586f/ios

## まとめ
- 置き場の Contents の書き込みだけを許す細かい権限の鍵で、「GET → 一行足す → PUT」を一つのショートカットに組めます。名を三つの言葉と分ければ、Siri の一言で動かす道は公式に書かれています。
- 運転中（CarPlay）に動くか、初めの許しの画面を声だけで通れるか、頭書きを足せるかは、公式の頁で確かめられていません。止まる所の前に、実際に一度動かして見るのが要ります。

この調べで手元の物は何も書き替えていません。足しのファイルも置いていません。
