# kekka 1889-hori-red-handed.md

2026-12-30 15:56 / machine: second

済み

# 紙 1889：7 日分は数えて commit しましたが、押せずに止まっています

六つとも中身は出来ています。ただ、`push-mine.ps1` が押さずに終わりました。決めに従い、別のやり方では押していません。

## 押せなかった所
命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1889","1874"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
fatal: You are not currently on a branch.
To push the history leading to the current (detached HEAD)
state now, use

    git push origin HEAD:<name-of-remote-branch>

git push の終了コード 128
```
- 写しの koushu-handan は、始めた時から main ではなく、どの枝にも乗っていない状態（detached HEAD）でした。commit `18355a33a` はその上に載っています。
- 元は `f6435dfdd` で、`origin/main` はもう `81a714bab` まで進んでいます。
- `oseru` は ok で、終わりの番号 5 ではありません。なので sute の枝は作っていません。
- 書き換えていない物はありません。git の管理に入っていない物は `.claude/settings.local.json.vaio` などで、前から在った物です。

**続きに要る事：** 写しを main に戻し、`18355a33a` を `origin/main` の上に載せてから、`push-mine.ps1` で押す。それを窓か本人に頼みます。commit は一つで、触ったのは `w1889-kazoe/` の中だけです。

## 1. 元を取って中身を読んだ
元は `sjh9714/red-handed` の commit `1946f984d160b70e3ab5af822be45bfbbfabc0cc` です。
- **設定を書き換える所：** `src/commands/hook.ts` が `~/.claude/settings.json` に hook を書き足し、消しもします。
- **命令の字を書き換える所：** `hooks/fix-pipes.mjs`（PreToolUse の hook）。
- **外へ取りに行く所：** `hooks/hooks.json` の Stop hook が、毎回 `npx --yes …@latest` で網から最新を取って走ります。
- **書く所：**
  - `stats.ts` が `~/.red-handed/cache.json` に会話の抜き書きを溜めます。写しでは置き場を写しの中へ移しました。
  - `demo.ts` は見本を書き出します。
- **外へ送る所：** 無し。fetch や http の送りは無く、モデルも呼びません。

hook の入れ・`fix-pipes`・`npx`・`npm install` は、どれも走らせていません。

## 2. Windows で止まった所と、写しの中の直し
写しは `~/research/w1889-red-handed/` に置き、`~/.claude` は読むだけでした。止まった所は五つで、写しの中で直しました。
1. 組み立て無しでは `.ts` の中の `.js` の import が見つからない。
2. `demo.ts` の書き方（parameter property）が Node の型はがしで通らない。
3. 道を `\` で切らず、大文字小文字も区別するので、記録と場所が合わない。
4. PowerShell の道具を命令として数えていない。
5. 頭の `timeout N` を読み飛ばせない。この家の検査（`node --check`・`split-build check`・`serifu-extract --check`・`gh run view`）も知らない。

途中で Edit の道具が一時フォルダへの書き込みを断りました。同じ事を別の道具ではせず、書いてよい `~/research/` に置き場を移しました。

## 3. 足した言い方
「試し・検査が通った」「済んだ」「動いた」「0 件」の四つを足しました。もう一つ、元は「確認し」で過去形の「確認しました」まで弾いていたので、先の事の形だけを弾くよう直しました。

## 4. 7 日分の数（12-23〜12-29・記録 1278 本）
| | 言った | 跡が在る | 跡が無い | 跡は在るが落ちていた |
|---|---|---|---|---|
| 全体 | 237 | 62 | 167 | 8 |
| ファイルに手を入れた後の言い分だけ | 70 | 47 | 22 | 1 |
| 終わりが OWARI | 44 | 20 | 24 | 0 |
| 終わりが TOCHUU | 72 | 42 | 22 | 8 |

日ごとの数・言い方ごとの数・跡無しの多い紙は `w1889-kazoe/kazoe-7nichi.md` にあります。

## 5. 目で読んだ当たり
- **「跡が無い」30 件：**
  - 本当に跡が無かった：2
  - 道具が跡を拾い損ねた：0
  - そもそも言い分ではなかった：28（セリフの例え・調べの引用・設計の説明など）
  - → 当たりは 2/30＝6.7% です。「済んだ」「動いた」を拾い過ぎています。
- **「跡が在る」20 件：**
  - 言い分と跡の命令が合っていた：11
  - 合っているか読み切れない：3
  - 跡の命令が別物だった：5
  - 言い分ではなかった：1
  - → 当たりは 11/20＝55%、読み切れない分を入れて 70% です。

このままの数は当てにならず、入れるなら言い方の表を絞る事が要ります。

## 6. 秒と使用量
7 日分の読みと数えの和は 47.2 秒で、一本の最長は 1.5 秒でした。モデルを呼ばないので、使用量は増えません。

## 走らせた検査
- `.js` は変えていないので、`node --check` は対象がありません。部品にも台詞にも触れていません。
- pre-commit hook は通りました（部品 12・部品 10 とも「一字も違わない」）。
- secret-gate は秘密の字 0 個でした。
- push は上のとおり、終わりの番号 128 で押されていません。

本体と版は触っていないので、版の番号はありません。stable のタグも動かしていません。

MARK: TOCHUU
