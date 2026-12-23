#!/usr/bin/env bash
# mktree_real.sh VARIANT -> /tmp/bot/t273/rr/real/t_VARIANT: rsr (HEAD + dynsta patches, no .git) with research/tools/{dyn38,ctl}
# copied and judge38.py = mutate.py VARIANT; everything else symlinked.
S=/tmp/bot/t273/rr/rsr; T=/tmp/bot/t273/rr/real/t_$1; rm -rf $T; mkdir -p $T/research/tools
for e in $S/* $S/.[!.]*; do [ "$(basename $e)" = research ] || ln -s $e $T/; done
for e in $S/research/*; do [ "$(basename $e)" = tools ] || ln -s $e $T/research/; done
for e in $S/research/tools/*; do case $(basename $e) in dyn38|ctl) cp -a $e $T/research/tools/;; *) ln -s $e $T/research/tools/;; esac; done
python3 -I /tmp/bot/t273/rr/neg/mutate.py $S/research/tools/dyn38/judge38.py $T/research/tools/dyn38/judge38.py $1
echo "t_$1: judge $(md5sum < $T/research/tools/dyn38/judge38.py | cut -c1-12) dyn_ctl $(md5sum < $T/research/tools/ctl/dyn_ctl.sh | cut -c1-12)"
