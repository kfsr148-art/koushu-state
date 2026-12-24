<!-- yomu-dake -->
# 0038 Windows 7 の PowerShell 2.0 から TLS 1.2 で出るのに要る物を調べる（読むだけ・15 分まで・枠 1043）

0035・0036 の続き。外の元で確かめる調べ。手元の物は何も書き替えない・何も入れない。

する事：
1. .NET 3.5.1（CLR 2.0）で TLS 1.2 を使えるようにする更新の KB 番号（Windows 7 SP1 向け。KB3154518 系など）。
2. SchUseStrongCrypto と SystemDefaultTlsVersions のレジストリの道と値（v2.0.50727 の 64 ビット側・Wow6432Node 側の両方）。
3. OS 側の KB3140245 と DefaultSecureProtocols が要るか（PowerShell 2.0 の WebClient から出る時）。
4. `[Net.ServicePointManager]::SecurityProtocol = [Enum]::ToObject([Net.SecurityProtocolType], 3072)` が、1 の更新が無くても効くか（値が入るのと、本当に繋がるのとを分けて）。
5. Microsoft の公式の元と別の元の二つ以上で確かめる。元が一つしか無い言い分は「未確かめ」と書く。

書く形：言い分ごとに一行、末尾に元の URL。結論を頭に四行。

書かない物：人の名・家の道・鍵・窓の題・機械の名。調べの言葉にもそれらを入れない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
