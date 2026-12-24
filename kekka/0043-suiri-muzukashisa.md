# kekka 0043-suiri-muzukashisa.md

2026-12-25 07:32 / machine: second

済み

# 0043 推理で解く遊びの「難しさ」の作り方（読むだけ）

**すぐ使える決め**
1. 当ててほしい結論の一つ一つに、違う道から届く手がかりを三つ置きます。にせの手がかりは少なくし、置く時は後で必ず否定される物にします。
2. 問題を作ったら自動で解く仕組みで毎回解き、解ける道があるか、答えが一つに絞れるかを確かめます。難しさは「解くのに要った一番重い推理の種類」と「推理の段の数」で測ります。
3. 踏むと即座に終わる罠は、踏む前に見えて読める前触れを必ず付けます。取り返しのつかない一手には確かめの問いを出します。回答の答え合わせは幾つかまとめて行い、当て推量が効かないようにします。

---

## 1. 難しさを決める物

- 手がかりの数と、外れても届く道の数：一つの結論に手がかりを三つ置くと、遊ぶ人が詰まりにくくなります。 https://thealexandrian.net/wordpress/1093/roleplaying-games/three-clue-rule-part-1the-players-are-not-sherlock-holmes ／ https://thealexandrian.net/creations/misc/three-clue-rule.html
- 同じ結論へ違う手がかりから届く道を幾つも用意します。どれも最初から明らかだと、推理せずに飛び越されてしまいます。 https://www.gamedeveloper.com/design/case-of-the-golden-idol ／ https://www.gamedeveloper.com/road-to-igf-2023/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving
- にせの手がかりは難しさを上げますが、使うのはごく控えめにします。使う時は後ではっきり否定される形にします（例：捕まえた後も事件が続く）。 https://thealexandrian.net/wordpress/1109/roleplaying-games/three-clue-rule-part-5-more-corollaries ／ https://www.rpg.net/columns/pbp/pbp33.phtml
- 要る推理の段の数と、推理の重さ：解く仕組みが易しい推理から順に試し、使った一番重い推理を難しさとして数えます。段の数も難しさの目安になります。 https://snellman.net/blog/archive/2019-05-14-procedural-puzzle-generator ／ https://dev.to/ansonchan/building-a-slitherlink-puzzle-engine-in-rust-webassembly-3ebc ／ https://docs.rs/rustoku-lib/0.15.0/src/rustoku_lib/core/mod.rs.html
  - 注：この三つは論理の問題の元です。推理の遊びにも当てはまるというのは私の推しで、未確かめです。
- 間違えた時の答え合わせの形：正しい答えを三つまとめてしか確かめない形にすると、当て推量を防げます。一方で、作りの上の妥協だという見方もあります。 https://en.wikipedia.org/wiki/Return_of_the_Obra_Dinn ／ https://filmstories.co.uk/features/exploring-return-of-the-obra-dinns-rule-of-three/
- 「間違いは二つ以下」と知らせる手助けを足すと、易しく短くなったという作り手の報告があります（未確かめ・元一つ）。 https://www.gamedeveloper.com/design/case-of-the-golden-idol
- 手がかりを「見つける」所は自動にし、「読み解く」所だけを難しさにする設計があります（未確かめ・調べの要約だけで元の頁を確かめていない）。 https://medium.com/theuglymonster/the-art-of-mystery-in-rpgs-0caf11b012d0
- 手がかりが出る速さが遅すぎると、遊ぶ人が何をすればよいか分からず止まってしまいます（未確かめ・元一つ）。 https://gnomestew.com/when-your-mystery-is-too-mysterious/

## 2. 「解けるのに難しい」を確かめるやり方

- 答えを先に決め、手がかりを一つ足すたびに解く仕組みで全ての答えを数えます。答えが一つになるまで手がかりを足し、二つ以上なら足し直します。 https://vanhavel.github.io/blog ／ https://dev.to/ansonchan/building-a-slitherlink-puzzle-engine-in-rust-webassembly-3ebc
- 問題を作る側と解く側を交互に回し、解く側が止まったら手がかりを一つ足して続けます。 https://snellman.net/blog/archive/2019-05-14-procedural-puzzle-generator ／ https://dev.to/_a80b26c075279295b18e9/what-is-griductive-and-how-the-puzzles-are-made-24f5
- 人の遊び試しを何度も回し、手がかりが多すぎないか少なすぎないかを推理の道の図で確かめます（同じ媒体の二つの記事です）。 https://www.gamedeveloper.com/road-to-igf-2023/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving ／ https://www.gamedeveloper.com/design/case-of-the-golden-idol
- 注意：数字の難しさの印は人の感じる難しさと合わない事があります（未確かめ・元一つ）。 https://ctan.ceremade.dauphine.fr/macros/latex/contrib/sudokubundle/sudokubundle.pdf

## 3. 即座に終わる罠を理不尽にしない入れ方

- 前触れも筋の通った手がかりも無く、ただ進んだだけで罰する罠は理不尽です。罠を「引き金・仕掛け・結果」に分け、少なくとも一つは運に頼らず見えるようにします。
  - 注：下の二つは同じ記事の写しかもしれないので、二つで確かめたとは言い切れず、実際は一つ分です。 https://kateplays.substack.com/p/telegraphing-danger ／ https://derivativeandduplicative.netlify.app/telegraphing-danger/
- 「失敗しないと成功の仕方が分からない」作りは、難しくはなっても満足できる挑戦になりません。避け方が分からない即死は苛立ちを生みます。 https://gamedeveloper.com/design/doing-difficulty-right-keeping-players-informed ／ https://giantbomb.com/wiki/Concepts/Instant_Death
- 色・大きな動き・音などで前触れを読めるようにすると、公正に感じられます（未確かめ・元一つ）。 https://www.gamedeveloper.com/game-platforms/designing-for-difficulty-readability-in-arpgs
- 物語で解く遊びでは、即死や詰み（先へ進めなくなる所）は遊ぶ人を物語から引き離すので、作りの欠点とされてきました。 https://popmatters.com/130638-sierra-vs-lucasarts-2496142817.html ／ https://killscreen.com/lucasarts-and-rationalist-tendency-videogames ／ https://www.filfre.net/?p=1962
- 取り返しのつかない操作の前に確かめの問いを出すと、もう一度考える機会になります。ただし毎回出すと慣れて読まれなくなるので、本当に危ない手だけに絞ります。 https://www.nngroup.com/articles/confirmation-dialog/ ／ https://bugnet.io/blog/how-to-design-confirmation-dialogs-that-prevent-mistakes
- 遊ぶ人の側からも、押し間違いで終わる手に確かめを求める声があります。 https://itch.io/post/644803 ／ https://bitbucket.org/bbucklew/cavesofqud-public-issue-tracker/issues/3736/ask-the-player-before-walking-into
- 「一度目は警告だけにし、二度目から負けにする」という決まった形を直接書いた元は見つかりませんでした。上の二つの元から私が推した形なので、未確かめです。

---

**調べの限り**：今回は外の検索の要約だけで書きました。各頁を開いて本文を読み切ってはいないので、引いた言い分は元の頁で確かめるのが次の一歩です。調べは15分の枠に収めました。手元の物は何も書き替えず、kekka 以外への書き込みや別のファイルの追加もしていません。
