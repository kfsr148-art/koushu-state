# kekka 1766-kensa-naze-osoi.md

2026-12-29 00:23 / machine: second

済み

# 1766 の答え：公開までの雲の検査が遅い訳（読むだけ）

結論から書きます。

- **d75688eef（panel v389）は配信されていません。** 走りは「取り消し（cancelled）」で終わりました。声の漏れ（yoji）の job が、`actions/checkout` の段で 15 分固まりました。そこで job の打ち切り（`timeout-minutes: 15`）に掛かり、配信と「印（check-pass）を進める」の段は飛ばされました。公開は今も **388** のままです。
- **待たされた時間はほぼありません。** どの job も、作られてから動き出すまで 5〜22 秒です。同じ組（concurrency）の待ちも、機械の空き待ちも起きていません。
- **ふだんの遅さの元は、パネルだけの押しでも「声の漏れ」9 本が走ることです。** これは配信の前に必ず通る段です。`voice-reach` は条件が `heavy == '1'` で、`body` を見ていません（`.github/workflows/check.yml:242`）。パネルの検査そのものは 3 分ほどで済みますが、声の漏れの一番遅い方言（4〜6 分）が終わるまで配信が待たされます。

刻はすべて日本時間です（UTC に +9 時間）。

---

## 1. job ごとの表

### `d75688eef`（panel v389）：走り 52319410451、取り消し（cancelled）
押した刻は 23:51:23、走りが作られたのは 23:51:25 です。

| job | 始まり | 終わり | 待ち | 動いた分 | 結果 |
|---|---|---|---|---|---|
| scope | 23:51:33 | 23:51:37 | 7 秒 | 4 秒 | success |
| check（種類:panel） | 23:51:45 | 23:52:08 | 7 秒 | 23 秒 | success |
| パネルとウィジェット（B） | 23:51:44 | 23:54:31 | 6 秒 | 2分47秒 | success |
| パネルとウィジェット（A） | 23:51:55 | 23:54:47 | 17 秒 | 2分52秒 | success |
| 声の漏れ osaka | 23:51:51 | 23:54:45 | 13 秒 | 2分54秒 | success |
| 声の漏れ miyazaki | 23:51:45 | 23:56:11 | 7 秒 | 4分26秒 | success |
| 声の漏れ okinawa | 23:51:43 | 23:54:33 | 5 秒 | 2分50秒 | success |
| **声の漏れ yoji** | 23:51:44 | **00:06:45** | 6 秒 | **15分01秒** | **cancelled** |
| 声の漏れ kyoto | 23:51:44 | 23:55:18 | 6 秒 | 3分34秒 | success |
| 声の漏れ std | 23:51:45 | 23:52:51 | 7 秒 | 1分06秒 | success |
| 声の漏れ hakata | 23:51:45 | 23:57:59 | 7 秒 | 6分14秒 | success |
| 声の漏れ bushi | 23:51:51 | 23:55:30 | 13 秒 | 3分39秒 | success |
| 声の漏れ aomori | 23:51:45 | 23:57:30 | 7 秒 | 5分45秒 | success |
| 印（check-pass）を進める | 00:06:46 | 00:06:46 | – | 0 | skipped |
| deploy | 00:06:46 | 00:06:46 | – | 0 | skipped |

### `0cd08e6ab`（panel v388）：走り 52307935305、success、作られてから終わるまで 8分15秒
作った刻（commit）は 22:12:51 ですが、**押した刻（push）は 22:46:06** でした（置き場の動きの記録で確かめました）。走りは 22:46:08 に作られています。22:12 からの 34 分は手元の側の間で、雲の待ちではありません。

| job | 始まり | 終わり | 待ち | 動いた分 | 結果 |
|---|---|---|---|---|---|
| scope | 22:46:15 | 22:46:19 | 6 秒 | 4 秒 | success |
| check（種類:panel） | 22:46:27 | 22:46:49 | 7 秒 | 22 秒 | success |
| パネルとウィジェット（B） | 22:46:40 | 22:49:15 | 20 秒 | 2分35秒 | success |
| パネルとウィジェット（A） | 22:46:26 | 22:49:28 | 6 秒 | 3分02秒 | success |
| 声の漏れ hakata | 22:46:26 | 22:50:52 | 6 秒 | 4分26秒 | success |
| 声の漏れ kyoto | 22:46:42 | 22:49:42 | 22 秒 | 3分00秒 | success |
| 声の漏れ aomori | 22:46:26 | 22:49:10 | 6 秒 | 2分44秒 | success |
| **声の漏れ okinawa** | 22:46:30 | **22:52:11** | 10 秒 | **5分41秒** | success |
| 声の漏れ miyazaki | 22:46:34 | 22:50:03 | 14 秒 | 3分29秒 | success |
| 声の漏れ std | 22:46:27 | 22:47:29 | 7 秒 | 1分02秒 | success |
| 声の漏れ osaka | 22:46:42 | 22:49:35 | 22 秒 | 2分53秒 | success |
| 声の漏れ yoji | 22:46:25 | 22:50:47 | 5 秒 | 4分22秒 | success |
| 声の漏れ bushi | 22:46:25 | 22:49:20 | 5 秒 | 2分55秒 | success |
| 印（check-pass）を進める | 22:52:17 | 22:52:22 | 6 秒 | 5 秒 | success |
| deploy（種類:panel） | 22:52:28 | 22:54:22 | 6 秒 | 1分54秒 | success |

「印」の段は okinawa が終わった 22:52:11 に作られています。この走りで配信を遅らせていたのは okinawa です。

## 2. 一番長い job の中の段（長い順に五つ）

**d75688eef の yoji（15分01秒）**
1. Run actions/checkout@v4：14分59秒（取り消し）
2. Set up job：1 秒
3. setup-node：0 秒（飛ばされた）
4. 声の名だけ空のファイルで置く：0 秒（飛ばされた）
5. 呼びうる名−声のある名＝0：0 秒（飛ばされた）

**0cd08e6ab の okinawa（5分41秒）**
1. 呼びうる名−声のある名＝0：5分18秒
2. Run actions/checkout@v4：14 秒
3. setup-node：3 秒
4. Set up job：1 秒
5. 声の名だけ空のファイルで置く：1 秒

## 3. 動き出すまでの待ちと、その訳

- 待ちはどちらの走りでも 5〜22 秒です。走り全体に同じ組（concurrency）の決まりはありません。組 `pages` が掛かっているのは deploy の段だけです。その時刻に他の配信は走っていなかったので、**組の待ちも機械の空き待ちも起きていません。** 遅さは「動いている時間」の方にあります。
- 同時に走っていた走りは次のとおりです。
  - d75688eef の時：「雲で回す」23:51:25〜23:58:46（7分21秒・success）と、「w848 訳す・要点を WebKit で押して知らせまで」23:51:25〜00:06:28（15分03秒・failure）。後に続く「公開の後の試し」と「通しの確かめ」は 00:06 に skipped でした。
  - 0cd08e6ab の時：「雲で回す」22:46:08〜22:53:07（6分59秒）と、「w848」22:46:08〜22:57:01（10分53秒）。終わった後に「公開の後の試し」22:54:25〜22:55:51（1分26秒）と、「通しの確かめ」22:55:52〜22:59:34（3分42秒）が続きました。

## 4. d75688eef の今

走りはもう終わっています（00:06:46・cancelled）。印も配信も skipped なので、v389 は公開に出ていません。

- 落ちた job：**声の漏れ（yoji）**
- 落ちた段：**Run actions/checkout@v4**
- 中で 23:51:46 に `git checkout --progress --force -B main refs/remotes/origin/main` が始まり、00:06:44 に job の打ち切り（15 分）で止められました。
- 出た字の終わりの 20 行：

```
2026-12-28T14:51:46.8498334Z [command]/usr/bin/git checkout --progress --force -B main refs/remotes/origin/main
2026-12-28T15:06:44.2518023Z ##[error]The operation was canceled.
2026-12-28T15:06:44.2650881Z Post job cleanup.
2026-12-28T15:06:44.3344065Z [command]/usr/bin/git version
2026-12-28T15:06:44.3381626Z git version 2.56.1
2026-12-28T15:06:44.3414038Z Temporarily overriding HOME='/home/runner/work/_temp/…' before making global git config changes
2026-12-28T15:06:44.3415625Z Adding repository directory to the temporary git global config as a safe directory
2026-12-28T15:06:44.3420128Z [command]/usr/bin/git config --global --add safe.directory /home/runner/work/koushu-handan/koushu-handan
2026-12-28T15:06:44.3469643Z [command]/usr/bin/git config --local --name-only --get-regexp core\.sshCommand
2026-12-28T15:06:44.3491270Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'core\.sshCommand' && git config --local --unset-all 'core.sshCommand' || :"
2026-12-28T15:06:44.3806928Z [command]/usr/bin/git config --local --name-only --get-regexp http\.https\:\/\/github\.com\/\.extraheader
2026-12-28T15:06:44.3838782Z http.https://github.com/.extraheader
2026-12-28T15:06:44.3878889Z [command]/usr/bin/git config --local --unset-all http.https://github.com/.extraheader
2026-12-28T15:06:44.3881102Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'http\.https\:\/\/github\.com\/\.extraheader' && git config --local --unset-all 'http.https://github.com/.extraheader' || :"
2026-12-28T15:06:44.4308835Z [command]/usr/bin/git config --local --name-only --get-regexp ^includeIf\.gitdir:
2026-12-28T15:06:44.4343691Z [command]/usr/bin/git submodule foreach --recursive git config --local --show-origin --name-only --get-regexp remote.origin.url
2026-12-28T15:06:44.5029944Z Cleaning up orphan processes
2026-12-28T15:06:44.5338327Z Terminate orphan process: pid (2123) (git)
2026-12-28T15:06:44.5470811Z Terminate orphan process: pid (2124) (git)
2026-12-28T15:06:44.5608289Z Terminate orphan process: pid (2125) (git)
```

その後に `git-remote-https` を止めた一行と、Node.js 20 の古さの警告が続きます。checkout の途中で git が取り寄せ（`git-remote-https`）を待ったまま止まっていたと見えます。同じ刻に w848 も落ちていますが、その訳はこの紙の外なので開いていません。

## 5. この七日の成功した走り（12-22 から 12-29 0 時まで・46 本）

`scope` が決めた種類（check job の名）で分けました。掛かった分は、走りが作られてから終わるまでです。

| 種類 | 数 | 真ん中の値 | 一番短い〜一番長い |
|---|---|---|---|
| パネルだけを変えた押し（panel） | 14 | **9.5 分** | 8.3〜12.3 分 |
| 本体も変えた押し（honta） | 6 | **15.6 分** | 13.8〜16.4 分 |
| （控えだけで検査なし・参考） | 26 | 3.1 分 | 2.6〜5.5 分 |

パネルだけの押しも 14 本すべてで声の漏れ 9 本が走っていました。パネルの検査（A・B）は約 3 分で終わるのに 9.5 分掛かる訳は、ここにあります。

## 6. 今の公開の `panel-ver.txt`

- 字：**`388`**
- 読んだ刻：2026-12-29 00:25:28
- 読んだ所：`https://kfsr148-art.github.io/koushu-handan/panel-ver.txt`

---

**変えた物と関所：** 読むだけの紙なので、置き場には何も変えていません。commit も push もしていないので、版も commit の番号もありません。commit と push の関所はどれも当たらず、走らせていません。走りを止めたりやり直したりもしていません。集計のために、仕事の置き場 `C:\Users\kokoa\.claude\nidaime-jobs\1766-kensa-naze-osoi\` に控えを三つ置きました（`ok.tsv`、`kind.js`、`kind.json`）。中身は gh api で読んだ物だけです。

直すなら次の二つが考えられます。今回は読むだけなので、どちらも手を付けていません。
- yoji の checkout の固まりは再び走らせれば通るかもしれませんが、走らせ直しは頼まれていないので本人の判断です。
- パネルだけの回（`body == '0'`）で声の漏れを飛ばすようにすれば、パネルの回は 9.5 分から 4 分ほどに縮む見込みです。

MARK: OWARI
