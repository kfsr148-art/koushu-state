# kekka 0041-win7-vnc-phone.md

2026-12-25 07:12 / machine: second

済み

**結論（口を開けずに外から見られる物）**
- 中継を自分で持っているのは AnyDesk（私用なら無償）と、足した RustDesk（無償の公開の中継あり。ただし今の版が Win7 に入るかは未確かめ）です。
- TightVNC と UltraVNC は「外から見るには口を開ける」物です。UltraVNC の Repeater も、Repeater を外から届く所に置かない限りは口を開ける要ります。

調べたのは外の元だけです。手元の物は書き替えず、何も入れず、別の紙も載せていません。

---

### TightVNC
| 項目 | 内容 |
|---|---|
| 1. Win7 SP1 に入るか | 入る。公式 FAQ の字は「TightVNC 4 は Windows 7 SP1 以降・Server 2008 R2 SP1 以降（32/64bit）で動く」。旧系 2.8.88 も公式の落とし場で「Windows XP 以降」。https://www.tightvnc.com/faq.php ・ https://www.tightvnc.com/download.html |
| 2. iPhone から | 公式の iPhone アプリは無い。RealVNC Viewer や Mocha VNC など VNC の見る側のアプリで見る。Mocha VNC は「TightVNC で試した」と自分で書いている。RealVNC Viewer とつながるかは元が一つで未確かめ。 |
| 3. 外から | 中継は無い。**外から見るには口を開ける**（VNC の口を家の機械へ向ける）。TechRadar は「LAN の外で安全に使うには SSH の管が別に要る」と書いている。 |
| 4. 無償の条件 | 2.x は GNU GPL で、商用でも無償。4 の Pro は暗号化の有償の版で、見る側と見られる側の両方に Pro が要る（公式 FAQ）。https://www.tightvnc.com/licensing.php |
| 5. 確かめ | Win7 対応：公式＋FileHorse。GPL：公式＋TechRadar。4 の Pro の値段・条件は元が公式だけで未確かめ。 |

### UltraVNC
| 項目 | 内容 |
|---|---|
| 1. Win7 SP1 に入るか | 入る。公式の版ごとの頁に「Minimum OS: Windows 7」（1.8.2.x）。公式の頭の頁でも Windows 7/8/8.1/10/11 が並ぶ。https://uvnc.com/downloads/ultravnc/167-ultravnc-1-8-2-4.html ・ https://uvnc.com/ 。ただし仮の画面（virtual display）の働きは Win10 が要る。 |
| 2. iPhone から | 公式の iPhone アプリは無い。VNC の見る側のアプリで見る（Mocha VNC は「UltraVNC で試した」と書いている）。暗号化は足し物（plug-in）が要る。この点は RealVNC の言い分で、元が一つ。 |
| 3. 外から | **外から見るには口を開ける**。UltraVNC Repeater を使えば両方の側が NAT の後ろでもつながるが、Repeater そのものは外から届く所に置く要る。Repeater を家に置くなら、結局口を一つ開ける。https://uvnc.com/products/uvnc-repeater.html と公式の掲示板で一致。 |
| 4. 無償の条件 | 無償で開いた元（GPL。GitHub の ultravnc/UltraVNC）。 |
| 5. 確かめ | Win7：公式の版の頁＋FileHorse。Repeater の口の要：公式の頁＋公式の掲示板。「最新は 1.8.2.9」は FileHorse だけの言い分で未確かめ。 |

### AnyDesk
| 項目 | 内容 |
|---|---|
| 1. Win7 SP1 に入るか | 入る。公式の対応一覧の字は「Windows XP SP2 and later … Including Windows 7, 8.1, 10, 11」。https://support.anydesk.com/supported-operating-systems 。ただしこの頁には「古い」の印があり、今の版の番号は公式で確かめ切れていない。 |
| 2. iPhone から | 公式の iOS アプリがあり、iPhone から見る・動かすことができる。 |
| 3. 外から | 道具の側で中継する（AnyDesk の網を通る）。**口は開けなくてよい。** |
| 4. 無償の条件 | 私用は無償、商用は有償。使い方が商用に見えると「commercial use detected」で止められることがあり、公式に解除の頼みを出せる。https://anydesk.com/en/commercial-use |
| 5. 確かめ | Win7：公式の一覧＋FileHorse／Softpedia（8.0.10 の直しの記録に Win7 の字がある）。無償の条件：公式＋外の解説数件。 |

### （足した物）RustDesk
| 項目 | 内容 |
|---|---|
| 1. Win7 SP1 に入るか | **未確かめ**。公式の blog（2024 年 12 月）には「Flutter が Win7 を切ったので、手を入れて Win7 で動くよう戻した」とある。https://rustdesk.com/blog/how-to-make-flutter-3-24-run-on-windows-7 。今の 1.4.x でも続いているかは見つからず、「Win10/11」とだけ書く外の一覧もある。 |
| 2. iPhone から | 公式の iOS アプリ（無償・iOS 13 以降）がある。iPhone からは相手を動かす側としてだけ使える。 |
| 3. 外から | 公式の無償の公開中継がある。**口は開けなくてよい。**中継を自分で立てることもできる。 |
| 4. 無償の条件 | 開いた元で無償（AGPL）。中継の Pro 版は有償。 |
| 5. 確かめ | 中継と iOS：公式＋Wikipedia などの外の元。Win7 の今の対応は元が足りず未確かめ。 |

---

**開いていない所**
- 時間を 15 分に抑えたので、ほとんどは検索の結果の字で確かめ、頁を一つずつ開いて読み通してはいません。
- AnyDesk と RustDesk の今の版の番号、RustDesk が今も Win7 に入るかは確かめていません。入れる前に GitHub の releases か公式の変更の記録で見る要ります。

元：
- [TightVNC FAQ](https://www.tightvnc.com/faq.php)
- [TightVNC Download](https://www.tightvnc.com/download.html)
- [TightVNC Licensing](https://www.tightvnc.com/licensing.php)
- [TechRadar TightVNC review](https://www.techradar.com/reviews/tightvnc-review)
- [FileHorse TightVNC](https://www.filehorse.com/download-tightvnc/)
- [UltraVNC](https://uvnc.com/)
- [UltraVNC 1.8.2.4](https://uvnc.com/downloads/ultravnc/167-ultravnc-1-8-2-4.html)
- [UltraVNC Repeater](https://uvnc.com/products/uvnc-repeater.html)
- [uvnc forum](https://forum.uvnc.com/viewtopic.php?p=97827)
- [AnyDesk supported OS](https://support.anydesk.com/supported-operating-systems)
- [AnyDesk commercial use](https://anydesk.com/en/commercial-use)
- [Softpedia AnyDesk changelog](https://www.softpedia.com/progChangelog/AnyDesk-Changelog-246579.html)
- [RustDesk Win7 blog](https://rustdesk.com/blog/how-to-make-flutter-3-24-run-on-windows-7)
- [RustDesk iOS](https://apps.apple.com/app/id1581225015)
- [RustDesk Wikipedia](https://en.wikipedia.org/wiki/RustDesk)
- [RealVNC Viewer iOS](https://www.realvnc.com/en/connect/download/viewer/ios/)
- [Mocha VNC Lite](https://apps.apple.com/nl/app/mocha-vnc-lite/id284984448?l=en)
