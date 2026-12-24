# kekka 0024-orca-shirabe.md

2026-12-25 00:04 / machine: second

済み

1. Windows 10 で動くか：動く。Windows 10 は公式に書かれている。Download の頁の Desktop の節に「Windows — Windows 10/11 x64 installer」とある（ARM64 版は Windows 11 だけ）。ただ、Install の頁の Platform notes > Windows の節には、いちばん古くてどの版まで動くかは書いていない（未確認）。
2. 要る物：Claude Code などの AI は自分の契約のまま使う（What is Orca? の頁、「bring your own Claude, Codex, or OpenCode subscription」）。スマホとつなぐには、同じ家の回線か Tailscale でつなぐやり方と、Orca Relay を通すやり方がある。Relay のほうだけ、パソコンの Orca に入る登録（サインイン）が要る（Mobile companion の頁、Pairing の節）。macOS は 13.4 以上と書いてある（Install の頁）。ほかの事は未確認：git・Node・Claude Code 本体を先に入れておく要るか、パソコンの Orca 自体に登録が要るか、iOS と Android はどの版から動くか。
3. 料金：無料。決まりは MIT License の公開ソース（README の License の節、Download の頁の下の欄）。お金が掛かるのは、使う AI の契約の分（What is Orca? の頁）。有料の版があるか、Enterprise の中身、スマホの道具の値段は未確認（Enterprise の頁は読んでいない）。
4. 外へ送る物：使い方の記録が、初めから入（オン）の形で米国の PostHog へ行く。中身は Orca の版、OS、CPU の種類、でたらめに作った番号で、ほかに送り元の IP も届く。ファイルの中身、頼んだ言葉、AI の返事、端末に出た字、リポジトリ名は外す作りになっている。Settings → Privacy で切れる。ここまでは Privacy & Telemetry の頁、「Where product telemetry goes」と「How to opt out」の節による。スマホは端末の最近の字を見て、字を打ち込める（Mobile companion の頁）。Relay を使うと、つなぐための情報が Orca の Relay の機械を通る。中身は暗号にしてあるが、Relay を通るかどうかははっきり書いていない（未確認）。知らせの題と本文は Apple か Google の知らせの仕組みへ送られる（Privacy & Telemetry の頁）。スマホの落ちた記録は「Send report」を押した時だけ Orca へ送られる（Mobile companion の頁、Crash reports の節）。パソコン側の細かい不具合の記録は手元に残り、自分で渡した時だけ Orca へ行く。AI の会社には、頼んだ分の中身がその会社の決まりのとおり届く（Privacy & Telemetry の頁）。

1. Windows 10 で動くか：動く。Windows 10 は公式に書かれている。Download の頁の Desktop の節に「Windows — Windows 10/11 x64 installer」とある（ARM64 版は Windows 11 だけ）。ただ、Install の頁の Platform notes > Windows の節には、いちばん古くてどの版まで動くかは書いていない（未確認）。
2. 要る物：Claude Code などの AI は自分の契約のまま使う（What is Orca? の頁、「bring your own Claude, Codex, or OpenCode subscription」）。スマホとつなぐには、同じ家の回線か Tailscale でつなぐやり方と、Orca Relay を通すやり方がある。Relay のほうだけ、パソコンの Orca に入る登録（サインイン）が要る（Mobile companion の頁、Pairing の節）。macOS は 13.4 以上と書いてある（Install の頁）。ほかの事は未確認：git・Node・Claude Code 本体を先に入れておく要るか、パソコンの Orca 自体に登録が要るか、iOS と Android はどの版から動くか。
3. 料金：無料。決まりは MIT License の公開ソース（README の License の節、Download の頁の下の欄）。お金が掛かるのは、使う AI の契約の分（What is Orca? の頁）。有料の版があるか、Enterprise の中身、スマホの道具の値段は未確認（Enterprise の頁は読んでいない）。
4. 外へ送る物：使い方の記録が、初めから入（オン）の形で米国の PostHog へ行く。中身は Orca の版、OS、CPU の種類、でたらめに作った番号で、ほかに送り元の IP も届く。ファイルの中身、頼んだ言葉、AI の返事、端末に出た字、リポジトリ名は外す作りになっている。Settings → Privacy で切れる。ここまでは Privacy & Telemetry の頁、「Where product telemetry goes」と「How to opt out」の節による。スマホは端末の最近の字を見て、字を打ち込める（Mobile companion の頁）。Relay を使うと、つなぐための情報が Orca の Relay の機械を通る。中身は暗号にしてあるが、Relay を通るかどうかははっきり書いていない（未確認）。知らせの題と本文は Apple か Google の知らせの仕組みへ送られる（Privacy & Telemetry の頁）。スマホの落ちた記録は「Send report」を押した時だけ Orca へ送られる（Mobile companion の頁、Crash reports の節）。パソコン側の細かい不具合の記録は手元に残り、自分で渡した時だけ Orca へ行く。AI の会社には、頼んだ分の中身がその会社の決まりのとおり届く（Privacy & Telemetry の頁）。
