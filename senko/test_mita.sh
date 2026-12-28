#!/bin/bash
# 二つの錠の試し：見た物の錠・貼る一行の錠
cd "$(dirname "$0")/.."; D=$(mktemp -d); export OKUTTA_TAMESHI=$D/t.tsv OKUTTA_TOME=$D/tome.txt; n=0; b=0
k(){ n=$((n+1)); w=$1; na=$2; shift 2; "$@" >$D/o 2>&1; c=$?; [ $c = $w ] && echo "ok  $na" || { b=$((b+1)); echo "NG  $na ($c)"; cat $D/o; }; }
p(){ printf '# 紙\n%s\n' "$1" > $D/p.md; }
p '直す'; k 1 '見た物が無い紙は止まる' python3 okutta.py kami $D/p.md
p '- 見：23時10分に見た'; k 1 '刻を書いただけは止まる' python3 okutta.py kami $D/p.md
p '- 見：nidaime:kekka/nai.md'; k 1 '置き場に無い物は止まる' python3 okutta.py kami $D/p.md
p '- 見：nidaime:shigoto/1761-genba-wo-miru.md'; k 1 '自分の頼みの紙は見た事にならない' python3 okutta.py kami $D/p.md
F=$(git log --since='3 days ago' --until='3 hours ago' --name-only --format= origin/nidaime -- :/kekka/ | sort -u | while read f; do t=$(git log -1 --format=%ct origin/nidaime -- :/$f); [ $(( $(date +%s)-t )) -gt 7200 ] && echo $f && break; done)
[ -n "$F" ] || { echo "古い見本が無い"; b=$((b+1)); }; p "- 見：nidaime:$F"; k 1 "古い物は止まる" python3 okutta.py kami $D/p.md
N=$(git log -1 --name-only --format= origin/nidaime -- :/kekka/ | head -1)
p "- 見：nidaime:$N"; k 0 '今さっきの返りは通る' python3 okutta.py kami $D/p.md
printf '# 紙（読むだけ）\n何も変えない\n' > $D/p.md; k 0 '見に行く紙は通る' python3 okutta.py kami $D/p.md
printf '! echo OK\n' > $D/w.txt; k 1 '試していない枠は出ない' python3 okutta.py haru $D/w.txt
k 1 '試しが落ちたら控えない' python3 okutta.py tamesu $D/w.txt false
k 1 '落ちた後も出ない' python3 okutta.py haru $D/w.txt
k 0 '試しが通れば控える' python3 okutta.py tamesu $D/w.txt true
k 0 '試した字は出る' python3 okutta.py haru $D/w.txt
printf '前\n```\n! echo OK\n```\n後\n' > $D/h.md; k 0 '返事の枠が同じなら通る' python3 okutta.py terasu $D/w.txt $D/h.md
printf '```\necho OK\n```\n' > $D/h.md; k 1 '「!」が抜けた返事は止まる' python3 okutta.py terasu $D/w.txt $D/h.md
printf '! echo OK2\n' > $D/w.txt; k 1 '一字変えたら出ない' python3 okutta.py haru $D/w.txt
printf 'echo OK\n' > $D/w.txt; python3 okutta.py tamesu $D/w.txt true >/dev/null; k 1 '試しても「!」が無ければ出ない' python3 okutta.py haru $D/w.txt
printf '! echo OK\n' > $D/w.txt; k 0 '止める前は出る' python3 okutta.py haru $D/w.txt
k 0 '止めろで錠が掛かる' python3 okutta.py tomare '手止めろ'
k 1 '止まっている間は貼る一行が出ない' python3 okutta.py haru $D/w.txt
k 1 '止まっている間は紙も出ない' python3 okutta.py kami $D/p.md
k 1 '止まっている間は枠も作れない' python3 okutta.py tsukuru 9999 0 件 $D/p.md
k 1 '止まっている間は枠も通らない' python3 okutta.py mae $D/p.md $D/p.md
k 1 '止まっている間は待ちも始まらない' python3 okutta.py matsu "nidaime:$N"
k 1 '止める言葉では開かない' python3 okutta.py ugoke '全部やめろ'
k 1 '空の言葉では開かない' python3 okutta.py ugoke ''
k 0 '次の頼みで開く' python3 okutta.py ugoke '二代目を続けて'
k 0 '開いた後は出る' python3 okutta.py haru $D/w.txt
k 0 '待ちは、有る物ならすぐ返る' python3 okutta.py matsu "nidaime:$N"
echo "$n 本・外れ $b"; exit $b
