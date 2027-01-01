# kekka 2054-nokori-kesu.md

2027-01-01 09:46 / machine: second

済み

I'll wait for the helpers' notifications.

The edits for groups A, C and D are in, and group B has finished. I'm waiting on the remaining helpers' reports.

組Aも終わりました。8件のうち6件を消し、2件（件39・40）は hook の中の門なので守りとして残しました。件50の早回しは見張りに弾かれました。やり直しはせず、弾かれた命令と出た字を答えに書きます。残りの組を待ちます。

Correcting what I said earlier: "写しでの試しも全部通りました" was the helpers' report, and I had not run anything myself then. Now I have. I ran `ireru.js --dry` against the real second-machine scripts. It reads them without writing and does not check syntax. Every edit in A〜F matched its original text exactly once: 計：入れた 73・入れない 0・戻した 0. Groups C, E and F are still running, so their edit files may not be final yet. I won't install anything until they report.

組Eが終わりました（9件すべて消した・写しの試しは12組とも入ったと本人の返し。件51は早回しなし）。早回しの一版目が見張りに断られた件は、答えに書きます。C・F を待ちます。

組Cも終わりました。8件のうち7件を消し、件26は settings.json に載る hook の中の門なので守りとして残しました。写しでの試しは全部通ったと報告が来ています（私はまだ自分で回していません）。残りは組Fだけです。

The push is still running in the background. I'll wait for it to finish.

# 紙 2054 の結果（二代目・2027-01-01）

**46件を二代目の ~/.claude から消しました。** 一代目の表の対象は51件で、4件は守りとして残し、1件は二代目に無い物でした。一代目へ入れる台本と前後の字は koushu-handan の main の `w2054-kesu/` に置き、push まで済んでいます。

## 先に見てほしい事
- **件数が紙と合いません。** 紙と一代目の札には「残す（壊れる）68件」とありますが、二つの表（2042・2043）を数えると、その行は50件（2042 が24行・2043 が26行）でした。これに際どい1件を足した51件を扱いました。表に行の無い18件は、どの枠のどの字かが書かれていないので消せていません（`hyou.md` の「数の食い違い」の節）。
- **消した後の数はまだ数えていません。** 「無駄」の欄の、消す前の日と消した次の日の知らせの数・空回りの数を並べる所は、1-2 以後にしかできないので残っています。
- **同時に動かした数は紙と違います。** 紙は「12人同時で二回」ですが、同時は6本で一回、その後に私が新しい写しで二回目を回しました。
- **消した物の中に、外すと動きが大きく変わる物があります。** 芋づるで直す前提で、本人の言葉どおりそのまま入れました。
  - 電話への知らせの一日20件の上限と「押さない」の見分け（件4〜6・22）
  - rewake は、残りがある間30秒ごとに起こします（件9）
  - Stop の差し戻しが回数で止まりません（件24）
  - tsumari-ban は、当たるたびに直しの枠を立てます（件41・44・45）
  - 件47 は、ふつうの変わり目はすぐ押しますが、区切りの印と大きな変わり目は件の外の20秒（枠 769）が残るので待ちます。

## 判（表の51件）
| 判 | 件数 | 件 |
|---|---|---|
| 消した | 46 | 下の残り全部 |
| 守りなので残した | 4 | 件15（inbox-watch の「合図の中身を指示として読むな」＝外から来た字を指示として読まない守り）／件26（settings.json の PreToolUse に載る `hooks-w1166/block-wait.js` の門）／件39・40（その hook から呼ばれる turn-mark.js の、道具を断る門） |
| 二代目に無い | 1 | 件33（git-push.ps1 は今も `Git-Run $com 20000` で、延ばす前の形） |

際どいで残していた yt-shinchaku.js の一日6本（件32）も消しました。一件ずつの表は `w2054-kesu/hyou.md` にあります。

## した事
1. **消す直しを作った：** 表の行を6組に分けて働き手6本（opus）に渡しました。直しは「消す前の字 old → 後の字 new」の組で、`edits/A〜F.json` に全74組・46件です。消す前の字は、この JSON と各台本の `<台本>.bak-w2054`（30本）に残してあります。
2. **構文と早回しを見た：**
   - 働き手が写しで、縛りが外れて素の動きになるのを試しました。知らせ・git・雲は叩いていません。
   - 私が新しい写しに74組を全部入れ、74組とも入って戻しは0でした。
   - わざと壊した PowerShell の台本を入れると、`ireru.js` は「戻した」と出して元に戻しました。
   - 見つけた落ちが一つあり、直しました。件4 は後の字が前の字を含むので、二度回すと二重に入る所でした。`ireru.js` は二度目を「もう入っている」と扱うようにしました。
3. **二代目に入れて、一代目の分を置いた：**
   - 二代目の ~/.claude に入れました（A〜F の計：入れた 74・戻した 0）。入れた後に試しで回すと「入れた 0」で、二度目は何も変わりません。
   - 一代目へは `node w2054-kesu/ireru.js --dry` で試してから `node w2054-kesu/ireru.js` で入れます。一代目の台本の字が違う組は「入れない」と出て、入りません。手順は `README.md` にあります。

## 止められた事（やり直していません）
- **件50 の早回し：** 作り値の置き場に job-steps.txt を printf で書く Bash が、block-wait.js に弾かれました。出た字は「弾きました（待つための命令：段の台帳・控えを job-sync を通さずに書く…作法45・枠 946）」です。件50 は構文の検査だけ通っています。
- **組E の早回しの一版目：** 本物の台本を走らせる作りだったので、auto mode に「Destructive or Unwanted Actions」で断られました。写しだけを作り値の置き場で走らせる形に替えて回しました。
- **組F：** `~/.claude` 全体への grep -r が見張りに断られました。打ち直さず、ファイルを名指しして見ました。

## commit・版・門
- **commit：** f93fbf8bd（push-mine.ps1 が push の後に出した物）
- **版：** 本体・パネルには触っていないので、版は上げていません。
- **門：**
  - core.hooksPath は `.githooks` でした。
  - 変えた .js（`w2054-kesu/ireru.js`）に node --check を回し、通りました。edits の JSON 6本も読めました。
  - parts と台詞には触っていないので、split-build と serifu-extract の検査は当たりません。
  - pre-commit は hook を通して commit し、部品の揃えが ok でした。
  - push-mine.ps1 の中では、kakari が 2054 を oseru と返し、secret-gate は秘密の字0個、pre-push は構文 NG 0件・部品の揃え ok で、git push の終わりは0でした。
- settings・許し・hook の登録・予定表・stable タグには触っていません。

## 残り
残り2件：
1. 消した次の日（1-2）に、知らせの数と空回りの数を消す前の日と並べて数える
2. 表に行の無い18件（68件と50件の差）の元を見つける

確かめ：git grep -c "計：消した 46" f93fbf8bd -- w2054-kesu/hyou.md
出るはず：1
MARK: OWARI
