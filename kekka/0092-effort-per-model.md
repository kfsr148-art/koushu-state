# kekka 0092-effort-per-model.md

2026-12-25 23:52 / machine: second

済み

# 0092 effort（考える深さ）を選べるモデルと、下請けへの渡し方

Anthropic の公式 docs を、platform.claude.com と code.claude.com の両方で読みました。読むだけで、書き込みは何もしていません。

## 1. effort を選べるモデルと、選べる値

**答え**：今の版の Haiku・Sonnet・Opus は、どれも次の5段階を選べます。

- 選べる値：`low`・`medium`・`high`・`xhigh`・`max`

| モデル | 選べる値 | 最初の値（API） |
|---|---|---|
| Haiku 5.5 | 5段階すべて | `medium` |
| Sonnet 5.6 | 5段階すべて | `medium` |
| Sonnet 5.5 | 5段階すべて | `high`（Claude Code では `medium`） |
| Sonnet 5 | 5段階すべて | `high` |
| Opus 5.6 | 5段階すべて | `medium` |
| Opus 5.5 | 5段階すべて | `medium` |
| Opus 5 | 5段階すべて | `high` |
| Fable 5.2 | 5段階すべて | `high`（Claude Code では `medium`） |
| 古い版の Opus 4.7・4.8 | 5段階すべて | `high`（4.7 は Claude Code では `xhigh`） |
| 古い版の Opus 4.6・Sonnet 4.6 | `low`・`medium`・`high`・`max`（`xhigh` は無い） | `high` |
| 古い版の Haiku（4.5 など） | effort を選べない | — |

- Claude Code の頁には「表に無いモデルは effort を選べない」とあります。古い Haiku は表に入っていません。
- 気をつける事：
  - `haiku` という呼び名は、API では Haiku 5.5 を指します。Amazon Bedrock・Google Cloud・Microsoft Foundry・AWS 上の Claude Platform では Haiku 4.5 を指すので、そこでは effort を選べない見込みです。これは頁の表からの読み取りで、頁がはっきり書いているわけではありません。
  - 最初の値は、API の頁と Claude Code の頁で食い違うものがあります（Fable 5.2・Sonnet 5.5・Opus 4.7）。上の表では API の値を書き、Claude Code の値を括弧に入れました。
  - Claude Code の設定の `effortLevel` には `max` を入れられません。

**元の URL**（二つの頁で合っています）：
- https://platform.claude.com/docs/en/build-with-claude/effort
- https://code.claude.com/docs/en/model-config

## 2. 下請け（subagent・Agent の道具）にモデルと effort を別々に渡せるか

**答え**：渡せます。書き方は二つあります。

**(a) 下請けの定義ファイル（`.claude/agents/*.md`）の頭書き**

```markdown
---
name: example-agent
description: ...
model: sonnet
effort: high
---
```

- `model` に入れられる物：`sonnet`・`opus`・`haiku`・`fable`、`claude-opus-5-5` のような正式な名前、または `inherit`。書かなければ、決まった順で選ばれます。
- `effort` に入れられる物：`low`・`medium`・`high`・`xhigh`・`max`。使える値はモデルによって変わります。窓全体の effort より強いですが、環境変数 `CLAUDE_CODE_EFFORT_LEVEL` には負けます。

**(b) Agent の道具を呼ぶ時に、その回だけ渡す**

- `model`：呼び名（`sonnet`・`opus`・`haiku`・`fable`）だけが入ります。正式な名前や `inherit` は入りません。
- `effort`：fork 以外の下請けにだけ渡せます。定義ファイルの `effort` より強く、下請けを再開した後も続きます。Claude Code v2.1.292 以降が要ります。
- モデルが決まる順：呼ぶ時の `model` → 定義ファイルの `model` → `CLAUDE_CODE_SUBAGENT_MODEL` → 親の窓のモデル。
- effort はどちらの書き方でも、`CLAUDE_CODE_EFFORT_LEVEL` が一番強いです。
- `CLAUDE_CODE_SUBAGENT_MODEL_FORCE=1` にすると、`model` の指定は無視されます。effort も無視されるかどうかは、頁に書いてありません。

**元の URL**：
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/model-config（下請けの effort について一文あり）

主に頼ったのは一つ目の頁です。この窓の Agent の道具にも `model` と `effort` の入れ口があり、頁の説明と合っています。

## 3. effort を選べないモデルに effort を渡すとどうなるか

**答え**：分からない、です。無視されるのか断られるのか、どちらの頁にも書いてありません。読み取れた事は次の通りです。

- **選べるモデルに、選べない値を渡した時（Claude Code）**：設定した値以下で、そのモデルが選べる一番高い値に下がります。頁の例では、Opus 4.6 に `xhigh` を渡すと `high` で動きます。
  - 元：https://code.claude.com/docs/en/model-config（この一文は一つの頁にしか無いので未確かめ）
- **選べないモデルに渡した時（Claude Code）**：書いてありません。あるのは「表に無いモデルは effort を選べない」だけです。
- **API に直接渡した時**：effort の頁にも Messages API の頁にも書いてありません。Messages API の頁には「Valid values are low, medium, high, xhigh, or max」とあるだけです。
- **近い話（effort そのものではない）**：
  - 会話の途中でメッセージごとに effort を変える機能は、使えないモデル（例：Fable 5）だと 400 で断られます。
    - 元：https://platform.claude.com/docs/en/build-with-claude/effort-per-message（一つの頁だけなので未確かめ）
  - 考える仕組み（thinking）を切った時の組み合わせ次第で、400 で断られる場合があります。例：Haiku 5.5 で thinking を切り、`xhigh` か `max` にした時。Opus 5.5 で thinking を切った時（effort の値に関わらず）。
    - 元：https://platform.claude.com/docs/en/build-with-claude/effort
- **読み残し**：エラーの頁（https://platform.claude.com/docs/en/api/errors）の後ろ半分にある「Common validation errors」の節は、原文で読めていません。ここに答えが書いてあるかもしれません。

---
頁は、web を読む下請けを通して読みました。自分では直接開いていません。
