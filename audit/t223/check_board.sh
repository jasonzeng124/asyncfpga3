#!/usr/bin/env bash
# T223 post-run: own C oracle on every kernel board.log of board item 53c (claude/board bcf09a8cbf); rebuild lines.
A=/tmp/bot/repo/audit; R=/tmp/bot/wt-r223; B=/tmp/bot/b53c/results/2026-11-30-item53c-suite-v14-1a/kernels; O=/tmp/bot/t223_board; mkdir -p $O
for d in $B/*/; do k=$(basename $d); L=$d/board.log
  V=$(grep -o 'vec [^ ]*' $L | head -1 | cut -d' ' -f2 | sed 's#^\.\./##')
  if [ -f $R/kernels/$k/$k.c ]; then SRC=$R/kernels/$k/$k.c; else SRC=$(ls $HOME/dynamatic/integration-test/$k/$k.c $HOME/dynamatic/integration-test/*/$k/$k.c 2>/dev/null | head -1); fi
  if head -1 $R/$V | grep -q 'mems=0' || ! head -1 $R/$V | grep -q benchvec; then r=$(python3 -I $A/t195/scalar_check.py $k $SRC $HOME/dynamatic/include $L $O/wd_$k 2>&1 | tail -1)
  else r=$(python3 -I $A/t195/mem_check.py $k $SRC $HOME/dynamatic/include $L $R $O/wd_$k 2 2>&1 | tail -1); fi
  echo "$k [$V]: $(echo "$r" | grep -o 'own C oracle [0-9]* / [0-9]* calls right.*' || echo "$r" | cut -c1-160) | rebuild: $(cat $d/rebuild.txt 2>/dev/null | grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*' | head -1)"
done
