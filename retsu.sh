#!/bin/bash
# retsu.sh 枠 紙 [--yuusen|--sys|--saigo]：紙を shigoto/ に置き、共通の列 narabi.json に入れる（一回の押し）
cd /home/claude/ks/okuri || exit 1; N=$1; P=$2; shift 2
case " $* " in *dake*|*--dai*) echo '台の名指しは受けない（錠「名指し」）'; exit 1;; esac
python3 okutta.py kami $P </dev/null || exit 1
cd ..
for i in 1 2 3 4 5; do
  git fetch -q; B=$(git rev-parse origin/nidaime); D=$(mktemp -d); mkdir -p $D/narabi $D/shigoto $D/h
  git show $B:narabi/narabi.json > $D/narabi/narabi.json; cp okuri/$P $D/shigoto/
  R=$(HOME=$D/h USERPROFILE=$D/h KAKARI_ME=ichidai KAKARI_STORE=$D node okuri/kakari-retsu.js ireru $N --kami $P "$@"); echo "$R"
  echo "$R" | grep -q '"ireta":"\|kamiTashita' || exit 2
  export GIT_INDEX_FILE=$D/ix; git read-tree $B
  git update-index --add --cacheinfo 100644,$(git hash-object -w okuri/$P),shigoto/$P
  git update-index --add --cacheinfo 100644,$(git hash-object -w $D/narabi/narabi.json),narabi/narabi.json
  T=$(git write-tree); unset GIT_INDEX_FILE; C=$(git commit-tree $T -p $B -m "narabi ireru $N")
  git diff --stat $B $C | tail -3
  git push -q origin $C:refs/heads/nidaime && { echo oshita; exit 0; }; sleep 2
done; exit 3
