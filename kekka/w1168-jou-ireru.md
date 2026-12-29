# kekka w1168-jou-ireru.md

2026-12-29 13:40 / machine: second

jou-ireru w1168  2026-12-29 13:40:11
1) fetched and checked: manifest + 5 files (SHA256, parse, node --check)
2) tried on a copy (a temp home; the real ~/.claude not touched)
   PASS lock O stops a force push  | 弾きました（錠オ：force の押し（git push -f・--force・+refspec））。枠 1168：検査を飛ばす印（--no-verify・com
   PASS lock O stops --no-verify
   PASS lock O stops a git push not through push-mine.ps1
   PASS lock O stops -c core.hooksPath
   PASS lock O lets push-mine.ps1 through
   PASS lock O lets git stash push through
   PASS lock O still stops after three (never off)
   PASS lock A stops an unpushed commit (1)
   PASS lock A stops again (2) and is then off
   PASS lock A is off and stays off (lets it through)
   PASS jou-a.json says off, n=2
   PASS lock O is never off (jou.js on o = 0)
   PASS w1173 rule 4: oseru refuses a frame whose mark was taken off (exit 5)
   PASS w1173 rule 4: oseru lets its own mark through (exit 0)
   copy try: PASS 14, FAIL 0
3) settings.json read: the hook runs hooks-w1166/block-wait.js (not written)
4) the real place
   placed: jou.js (8D64EA7617DF36D4)
   backup made: kakari.js.backup-w1168
   placed: kakari.js (221D21AC296D11FE)
   backup made: block-wait.js.backup-w1168
   placed: block-wait.js (6D68C1FA7398107E)
   backup made: push-mine.ps1.backup-w1168
   placed: push-mine.ps1 (A13476F8AEEDC297)
   backup made: nidaime-shigoto.ps1.backup-w1168
   placed: nidaime-shigoto.ps1 (E0DF9272AB7E4D1D)
   tei-soroe.ps1 not here: the clone was not brought up
5) koushu-handan .githooks/pre-commit has lock E: True

== summary: added or changed: jou.js, kakari.js, block-wait.js, push-mine.ps1, nidaime-shigoto.ps1
   jou: a	ア	掛かっている 0 件
   jou: u	ウ	掛かっている 0 件
   jou: e	エ	掛かっている 0 件
   jou: o	オ	外れない
   jou: 置き場	~\.claude\hooks-w1166
undo: copy each <name>.backup-w1168 back over <name> (settings.json was never written)
