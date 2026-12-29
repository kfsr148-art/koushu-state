# 1779：二代目の McAfee が消えたかを見る（読むだけ）

読むだけ。何も変えない。本人が 13:23 までに、二つのアンインストールの釦を押した。

1. アンインストールの登録に、McAfee の物（ウェブアドバイザー・マルチアクセス - PCセキュリティセンター）が残っているか。
2. `~/.claude/mcafee-kesu.log` の中身を全部。
3. McAfee のサービスと、動いている物が残っているか。消し手がまだ動いている途中なら、そう書く。
4. `Get-MpComputerStatus` の AMRunningMode・AntivirusEnabled・RealTimeProtectionEnabled と、Windows のファイアウォール（三つの型とも）が入っているか。
5. 再起動の待ちが在るか。再起動はしない。
6. 数えの走り（w1137-7）が続いているか。

全部書けたら `MARK: OWARI`。
