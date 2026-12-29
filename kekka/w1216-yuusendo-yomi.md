# kekka w1216-yuusendo-yomi.md

2026-12-30 02:47 / machine: second

済み

# 枠 1216：Windows で子のプロセスが親の優先度を継ぐか（公式の頁の読み）

**答え：** 台本の作り（起きてすぐ Normal に上げ、その後で git を起こす）なら、git は Normal で起きます。これは公式の頁の決まりから言えます。ただし Windows の子は親の組をいつも継ぐわけではありません。継ぐのは親が Idle か BelowNormal の時だけです。親が Normal 以上なら、子は既定の Normal になります。

読んだ頁は Microsoft Learn の六つです：CreateProcessW・Process Creation Flags・Scheduling Priorities・SetPriorityClass・TaskSettings.Priority・.NET の Process.PriorityClass。

## 1. 子は親の優先度の組を継ぐか
- **頁の題：** CreateProcessW function（dwCreationFlags の所）
- **引き：** "If none of the priority class flags is specified, the priority class defaults to NORMAL_PRIORITY_CLASS unless the priority class of the creating process is IDLE_PRIORITY_CLASS or BELOW_NORMAL_PRIORITY_CLASS. In this case, the child process receives the default priority class of the calling process."
- **同じ決まりの別の頁：** Scheduling Priorities に "If the calling process is IDLE_PRIORITY_CLASS or BELOW_NORMAL_PRIORITY_CLASS, the new process will inherit this class."
- **台本に効くか：** 効きます。
  - 上げる前の BelowNormal の時に起こした子は、BelowNormal を継ぎます。
  - Normal に上げた後に起こした git は、既定の Normal になります。親の組を継いだからではありません。
  - 親を AboveNormal 以上に上げても、子は Normal です。

## 2. 親が後から組を上げた時、その前と後に起こした子はどうなるか
- **頁の題：** SetPriorityClass function／Process.PriorityClass Property
- **引き：** "Sets the priority class for the specified process."（SetPriorityClass）。"Gets or sets the overall priority category for the associated process."（.NET）
- **後から上げた時：** 「起こした時に決まる」とも、「後で親を変えると前の子も変わる」とも、六つの頁のどれにも書いてありません。
  - 頁から読み取れるのはここまでです：1 の決まりは CreateProcess を呼んだ時の「creating process の組」で決まります。SetPriorityClass の対象は指定したプロセスだけです。
  - ここから「後の子は上げた後の組で決まる」「前の子は変わらない」と読めます。ただしこれは私の推し量りです。
- **台本に効くか：** 効きます。上げるのを git を起こす前にしている今の順が要です。順が逆になると、git は BelowNormal のまま残ります。

## 3. 予定表の Priority 7 は何の組か・既定は 7 か
- **頁の題：** TaskSettings.Priority property
- **引き：** "The default is 7." 表の行は「7 | BELOW_NORMAL_PRIORITY_CLASS | THREAD_PRIORITY_BELOW_NORMAL」です。8 も BelowNormal、4〜6 は NORMAL、9〜10 は IDLE です。
- **台本に効くか：** 効きます。予定表から起きた時は既定の 7、つまり BelowNormal で起きます。起きてすぐ Normal に上げる手が要ります。予定表の Priority を 4〜6 にしても Normal で起きますが、それは設定の変更なのでこの枠ではしていません。

## 4. 子が親の組を継がない場合（旗）
- **頁の題：** CreateProcessW／Process Creation Flags
- **組の旗：** 1 の決まりは "If none of the priority class flags is specified" の時だけです。dwCreationFlags に組の旗（IDLE_PRIORITY_CLASS など）を付ければ、子はその組で起きます。継ぐ決まりより旗が先に効く、という言い方は頁にはありません。条件の書き方から読み取ったものです。
- **SetPriorityClass の頁の一行：** "The idle-priority class is inherited by child processes."
- **CREATE_NEW_PROCESS_GROUP：** 引きは "The new process is the root process of a new process group." 優先度の事は書いてありません。CREATE_BREAKAWAY_FROM_JOB にも優先度の事は書いてありません。
- **台本に効くか：** 効きません。PowerShell から git を起こす時に組の旗を付けるかどうかは、頁には書いてありません。旗を付けていないなら 1 の決まりのとおりで、試しの結果（Normal）とも合います。

## やった事とゲート
- 変えたファイル・commit・push・版はありません。読むだけの枠です。
- そのためゲートはどれも走らせていません（core.hooksPath の確かめ・node --check・split-build check・serifu-extract・pre-commit・push-mine.ps1）。
- 頁を開いて読んだのは下請け（web-fetch）で、六つの頁はどれも開けました。私は下請けが返した引きを使い、頁を自分で開き直してはいません。

MARK: OWARI
