#!/bin/bash
# 二つの錠の試し：見た物の錠・貼る一行の錠
cd "$(dirname "$0")/.."; D=$(mktemp -d); export OKUTTA_TAMESHI=$D/t.tsv OKUTTA_TOME=$D/tome.txt OKUTTA_HATTA=$D/hatta.txt OKUTTA_HAZUSHI=$D/hz.tsv OKUTTA_TOMELOG=$D/tl.tsv OKUTTA_JOU=$D/jou.tsv OKUTTA_GOTOME=$D/go.tsv; n=0; b=0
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
printf '! echo OK # kekka/\n' > $D/w.txt; k 1 '試していない枠は出ない' python3 okutta.py haru $D/w.txt
k 1 '試しが落ちたら控えない' python3 okutta.py tamesu $D/w.txt false
k 1 '落ちた後も出ない' python3 okutta.py haru $D/w.txt
k 0 '試しが通れば控える' python3 okutta.py tamesu $D/w.txt true
k 0 '試した字は出る' python3 okutta.py haru $D/w.txt
printf '前\n```\n! echo OK # kekka/\n```\n後\n' > $D/h.md; k 0 '返事の枠が同じなら通る' python3 okutta.py terasu $D/w.txt $D/h.md
printf '```\necho OK # kekka/\n```\n' > $D/h.md; k 1 '「!」が抜けた返事は止まる' python3 okutta.py terasu $D/w.txt $D/h.md
printf '! echo OK2 # kekka/\n' > $D/w.txt; k 1 '一字変えたら出ない' python3 okutta.py haru $D/w.txt
printf 'echo OK # kekka/\n' > $D/w.txt; python3 okutta.py tamesu $D/w.txt true >/dev/null; k 1 '試しても「!」が無ければ出ない' python3 okutta.py haru $D/w.txt
printf '! echo OK # kekka/\n' > $D/w.txt; k 0 '止める前は出る' python3 okutta.py haru $D/w.txt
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
k 0 '記録に字があれば言える' python3 okutta.py iu "nidaime:$N" 'machine: second' '返りが来た'
k 1 '記録に無い字では言えない' python3 okutta.py iu "nidaime:$N" 'こんな字は無いはず' '入った'
k 1 '古い記録では言えない' python3 okutta.py iu "nidaime:$F" 'machine: second' '入っていない'
k 1 '印だけでは言えない' python3 okutta.py iu 'main:state.json' 'order' '入っていない'
printf '! node a.js\n' > $D/w.txt; python3 okutta.py tamesu $D/w.txt true >/dev/null; k 1 '結果を上げない枠は出ない' python3 okutta.py haru $D/w.txt
echo 'x' > $D/a.js; k 1 '台本にも無ければ出ない' python3 okutta.py haru $D/w.txt $D/a.js
echo 'put kekka/x.md' > $D/a.js; k 0 '台本が上げるなら出る' python3 okutta.py haru $D/w.txt $D/a.js
echo 'put kekka/x.md' > $D/b.js; k 1 '呼んでいない台本では通らない' python3 okutta.py haru $D/w.txt $D/b.js
k 1 '実測が二つでは見込みを言えない' python3 okutta.py mikomi 10,20
k 0 '実測が三つあれば言える' python3 okutta.py mikomi 10,20,31
python3 okutta.py mikomi 10,20,31 | grep -q 'あと30分' && echo 'ok  15分刻み' || { echo NG; b=$((b+1)); }
k 0 '紙の実測から出せる' python3 okutta.py mikomi kami; cat $D/o
M=$(python3 okutta.py nanmai); m(){ python3 okutta.py mae $1 kotoba-1166-3.txt | grep -c '二代目の枚数を見ていない'; }
cp kurabe.md tanomi.tsv $D/
cp waku-1166-3.md $D/w.md; [ $(m $D/w.md) = 1 ] && echo 'ok  枚数の無い枠は止まる' || { echo NG1; b=$((b+1)); }
echo "- 台：二代目は今日$((M+3))枚。この枠は二代目へ" >> $D/w.md; [ $(m $D/w.md) = 1 ] && echo 'ok  違う枚数は止まる' || { echo NG2; b=$((b+1)); }
cp waku-1166-3.md $D/w.md; echo "- 台：二代目は今日${M}枚。この枠は二代目へ" >> $D/w.md; [ $(m $D/w.md) = 0 ] && echo 'ok  合う枚数は通る' || { echo NG3; b=$((b+1)); }
k 0 '貼ったを控える' python3 okutta.py hatta 二代目
k 1 '5分経つまで見に行けない' python3 okutta.py matsu "nidaime:$N"
k 1 '5分経つまで様子も言えない' python3 okutta.py iu "nidaime:$N" 'machine: second' '来た'
echo "$(( $(date +%s)-301 )) 二代目" > $D/hatta.txt; k 0 '5分経てば見に行ける' python3 okutta.py matsu "nidaime:$N"
echo "$(( $(date +%s)-301 )) 一代目" > $D/hatta.txt; k 1 '一代目は15分' python3 okutta.py matsu "nidaime:$N"
k 1 '自分で見られる物は頼めない' python3 okutta.py tanomu '見て' true
k 0 '見られない物だけ頼める' python3 okutta.py tanomu '見て' false
u(){ python3 okutta.py mae $1 kotoba-1166-3.txt | grep -c '^見届け'; }
grep -v '済' waku-1166-3.md > $D/w.md; echo '- 済：貼る一行を橋に書いた刻' >> $D/w.md; [ $(u $D/w.md) = 1 ] && echo 'ok  見届けの無い枠は止まる' || { echo NG4; b=$((b+1)); }
echo '- 済：二代目が一つ仕上げたのを記録で見た刻' >> $D/w.md; [ $(u $D/w.md) = 0 ] && echo 'ok  見届けがあれば通る' || { echo NG5; b=$((b+1)); }
g(){ python3 okutta.py mae $D/w.md kotoba-1166-3.txt | grep -c "^$1"; }; e(){ [ "$2" = "$3" ] && echo "ok  $1" || { echo "NG  $1 ($2)"; b=$((b+1)); }; }
cp waku-1166-3.md $D/w.md; e '急かしの無い最優先は通る' $(g 急かしている) 0
echo '- 事：今すぐやる' >> $D/w.md; e '今すぐと書いた最優先は止まる' $(g 急かしている) 1
grep -q '急かしている' $D/tl.tsv; e '止めたのが控えに残る' $? 0
k 1 '訳の無い解除はできない' python3 okutta.py hazusu 急かしている ''
k 0 '訳があれば外せる' python3 okutta.py hazusu 急かしている '試し'
e '外した錠は効かない' $(g 急かしている) 0
k 1 '外した錠は二度書かない' python3 okutta.py hazusu 急かしている 'また'
k 1 '前の枠を止める錠は入らない' python3 okutta.py jou 広すぎ 全部 '二代目' '訳' '- 事：二代目'
k 1 '悪い行を止められない錠は入らない' python3 okutta.py jou 空振り 全部 'zzz' '訳' '- 事：qqq'
k 0 '新しい形の錠が入る' python3 okutta.py jou 丸投げ 全部 'あとはよろしく' '中身を書かない' '- 事：あとはよろしく'
echo '- 事：あとはよろしく' >> $D/w.md; e '新しい錠が効く' $(g 丸投げ) 1
k 0 '誤って止めた一回目' python3 okutta.py gotome 丸投げ 2001 '要る字だった'; e '一回では外れない' $(g 丸投げ) 1
k 0 '誤って止めた二回目' python3 okutta.py gotome 丸投げ 2002 '要る字だった'; e '二回で自動で外れる' $(g 丸投げ) 0
k 1 '外した錠は同じ名で掛け直せない' python3 okutta.py jou 丸投げ 全部 'あとはよろしくね' '訳' '- 事：あとはよろしくね'
k 1 '名を変えても同じ形は掛け直せない' python3 okutta.py jou 丸投げ2 全部 'あとはよろしく' '訳' '- 事：あとはよろしく'
python3 okutta.py gotome 見届け 2001 a >/dev/null; python3 okutta.py gotome 見届け 2002 a >/dev/null; grep -q '見届け' $D/hz.tsv; e '本人が決めた錠は自動で外れない' $? 1
echo "$n 本・外れ $b"; exit $b
