#!/usr/bin/env bash
# full_cmp.sh ID CORNERS BIN_TAG... -- the C++ sizing (rulec_size --signoff, compat semantics, INCR) of reference round
# runs/m5c/ref2/ID at each corner, with each build (npnr: runs/m5c/npnr = npnr-m5c; npnrx: the trial merge with
# npnr-m5b; npnrF: npnr-m5c in the flow build's semantics), against the v2 Python's dumps of every run (cmp_runs.py),
# sizes.vh and negative_sized.tsv; then rulec --merge of the corners vs merge_rules.py's rule/.  Waits for the Python's
# corner outputs.  Out: runs/m5c/cx/v2full/ID/.  PAUSE_PGID: a process group stopped while the C++ runs (CPU cap).
set -u
id=$1; CS=$2; shift 2
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m5c; R=$D/runs/m5c/ref2/$id; T=$D/runs/m5c/cx/v2full/$id; mkdir -p $T
for c in $CS; do
  while [ ! -s $R/rule_$c/sizes.vh ]; do sleep 20; done; sleep 30
  for b in "$@"; do
    src=${b%F}; A=(--py-round --line-order cpython --set-order cpython); [ "$b" != "$src" ] && A=()
    B=$D/runs/m5c/$src/xilinx/rulec/rulec_size
    [ -n "${PAUSE_PGID:-}" ] && kill -STOP -$PAUSE_PGID 2>/dev/null
    rm -rf $T/${b}_$c; mkdir -p $T/${b}_$c
    /usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $T/${b}_$c.time nice -n 10 $B --signoff $c \
      --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh \
      --out $T/${b}_$c --netsplit $R/rule_$c/netsplit.json --so-dump $T/${b}_$c/dump "${A[@]}" --route $R/route \
      --prefix bridge_i.udut. --pad-stall 10 > $T/${b}_$c.err 2>&1; rc=$?
    [ -n "${PAUSE_PGID:-}" ] && kill -CONT -$PAUSE_PGID 2>/dev/null
    echo "== $id $c $b rc=$rc $(cat $T/${b}_$c.time)"
    python3 $S/cmp_runs.py $R/dump_$c $T/${b}_$c/dump | grep -E "^[A-Za-z]{1,5} |differing \(b\)|^by run|^runs|RESULT"
    diff <(grep define $R/rule_$c/sizes.vh) <(grep define $T/${b}_$c/sizes.vh) > /dev/null && echo "sizes.vh SAME" || echo "sizes.vh DIFFER"
    diff $R/rule_$c/negative_sized.tsv $T/${b}_$c/negative_sized.tsv > /dev/null && echo "negative_sized SAME" \
      || { echo "negative_sized DIFFER:"; diff $R/rule_$c/negative_sized.tsv $T/${b}_$c/negative_sized.tsv | head -6; }
  done
done
if [ "$CS" = "slow fast" ]; then
  while [ ! -s $R/rule/sizes.vh ]; do sleep 20; done; sleep 10
  norm() { grep define $1 | awk '{s=$5; sub(/^rule_/,"",s); sub(/^[a-zA-Z]+_/,"",s); print $2, $3, s}' | sort; }
  for b in "$@"; do
    mkdir -p $T/${b}_rule; $D/runs/m5c/${b%F}/xilinx/rulec/rulec_size --merge $T/${b}_rule $T/${b}_slow $T/${b}_fast > /dev/null 2>&1
    diff <(norm $R/rule/sizes.vh) <(norm $T/${b}_rule/sizes.vh) > /dev/null && echo "== $id merged $b: sizes.vh SAME ($(grep -c define $R/rule/sizes.vh) defines)" \
      || echo "== $id merged $b: sizes.vh DIFFER"
    diff <(cut -f1-4 $R/rule/negative_sized.premerge_dip.tsv | sort) <(cut -f1-4 $T/${b}_rule/negative_sized.tsv | sort) > /dev/null \
      && echo "   merged negative_sized (before the dip gate) SAME" || { echo "   merged negative_sized DIFFER:"; \
      diff <(cut -f1-4 $R/rule/negative_sized.premerge_dip.tsv | sort) <(cut -f1-4 $T/${b}_rule/negative_sized.tsv | sort) | head -6; }
  done
  echo "== $id the Python's dip gate: $(tail -1 $R/joindip.txt 2>/dev/null)"
fi
