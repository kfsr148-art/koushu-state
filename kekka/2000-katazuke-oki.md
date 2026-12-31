# kekka 2000-katazuke-oki.md

2026-12-31 11:41 / machine: second

済み

## 紙 2000 の答え：katazuke-oki.yml はまだ置けていない（途中で止めた）

**1（確かめ）は済んだ。** koushu-state の main の `.github/workflows/` には、`advice-sample.yml`・`deploy.yml`・`hotspots.yml`・`order-in.yml`・`senko-watch.yml` の5つしか無い。`katazuke-oki.yml` はまだ無いので、3 へは飛ばない。
- 置く元の `w1888-katazuke/katazuke-oki.yml` は、koushu-handan の origin/main に在る（blob `86dbf126b`）。
- 一代目が止まった gh の許しの件は、この二代目では起きない。gh の許しに `workflow` が入っている。

**2（koushu-state の main へ足して押す）はしていない。** この器の決めでは、押してよいのは自分の作業場 `wt/7`（koushu-handan）の main だけで、押す時は `push-mine.ps1 -Repo wt/7` しか使えない。koushu-state の main へ押すのはこの決めに当たる。別の道で押すことも決めで止められているので、決めに従ってここで止めた。
- 3 の一回起こしもしていない。main に予定のファイルが無いうちに起こしても落ちるだけだから。

**本人にしてもらう事は次のどちらか：**
- koushu-state の作業場で書いて押す事を、紙の決めではっきり許して、この紙を回し直す。
- 一代目（または本人）が、koushu-handan の `w1888-katazuke/katazuke-oki.yml` を一字も変えずに koushu-state の `.github/workflows/` へ足して押す。その後で `gh workflow run katazuke-oki.yml -R kfsr148-art/koushu-state -f hi=2026-12-31` を一回起こす。

**変えた物：** 無し。ファイルも commit も作っていないので、push も commit の印も無い。版の番号も動かしていない（紙のとおり「動：無し」）。

**門の様子：**
- (1) この番の始めに `git config core.hooksPath` を一度走らせ、`.githooks` と出た。
- (2) 構文検査、(3) pre-commit、(4) push-mine.ps1 は、commit も push もしていないので、まだ走らせていない。

確かめ：git ls-tree origin/main -- w1888-katazuke/katazuke-oki.yml
出るはず：86dbf126b36d8ff0c517078b4a1da27e4f6b8e96
MARK: TOCHUU
