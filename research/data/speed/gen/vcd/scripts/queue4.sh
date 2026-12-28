#!/usr/bin/env bash
# queue4.sh LIST (queue3 + arm gencold: the gen arm with HW/gls_cache/gensim_dump removed first) -- lines "name hw d vec arms [ENV=V ...]" (arms: vvp, gen, vvp2 = vvp again, genO1 = gen with -O1) or
# "cmp name hw d kv" (cmp_route.sh); one at a time
set -uo pipefail
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; R=/tmp/bot/runs/gen_vcd
mapfile -t L < "$1"
for line in "${L[@]}"; do
  set -- $line
  if [ "$1" = run ]; then
    shift; echo "$(date -u +%FT%TZ) run $* start"; "$@" > "$R/run_$(basename "$1" .sh).log" 2>&1; echo "$(date -u +%FT%TZ) run $1 rc=$?"
    continue
  fi
  if [ "$1" = cmp ]; then
    echo "$(date -u +%FT%TZ) cmp $2 start"
    "$R/cmp_route.sh" "$2" "$3" "$4" "$5" > "$R/$2/cmp.log" 2>&1
    echo "$(date -u +%FT%TZ) cmp $2 done: $(grep -E '^VCD-|^run.log' $R/$2/cmp.txt | tr '\n' ' ') readers-different: $(grep -c ' DIFFERENT ' $R/$2/cmp.txt)"
    continue
  fi
  n=$1; hw=$2; d=$3; v=$4; arms=$5; shift 5
  for a in ${arms//,/ }; do
    ex=()
    dir=$a; case $a in vvp|vvp2) sc=fullstack_dump_vvp.sh;; gen) sc=fullstack_dump.sh;; genO1) sc=fullstack_dump.sh; ex=(GENSIM_DUMP_OPT=-O1);; gencold) sc=fullstack_dump.sh; rm -rf "$hw/gls_cache/gensim_dump";; bandvvp) sc=fullstack_bands_vvp.sh; dir=vvp;; bandgen) sc=../corner/fullstack_bands.sh; dir=gen;; esac
    echo "$(date -u +%FT%TZ) $n $a start"
    "$R/arm2.sh" "$WT" "$sc" "$hw" "$d" "$R/$n/$dir" "$v" "$@" "${ex[@]}"
    echo "$(date -u +%FT%TZ) $n $a done $(tail -1 $R/$n/$dir.arm)"
  done
done
echo "$(date -u +%FT%TZ) queue done"
