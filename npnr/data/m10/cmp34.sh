#!/usr/bin/env bash
# m10 copy of scratch/m9/cmp34.sh: runs/m9/ -> runs/m10/ (m10's binaries, outputs in runs/m10); otherwise unchanged.
# m9 copy of scratch/m5c2/cmp34.sh: outputs in runs/m10/cx, binary runs/m10/npnr (npnr-m9), pinned to CPUs 6-7.
# cmp34.sh ID CORNERS TAG [rulec_size args...] -- the C++ sign-off sizing (rulec_size --signoff, runs/m5c2/npnr's
# standalone build unless BIN is set) of reference round runs/m5c2/ref34/ID at each corner, against the v34 pin's Python
# dumps of every run (scratch/m5c/cmp_runs.py), sizes.vh and negative_sized.tsv; with CORNERS "slow fast", rulec_size
# --merge of the two against merge_rules.py's rule/.  TAG names the output: runs/m5c2/cx/ID/TAG_C.  Compat semantics
# (--py-round --line-order cpython --set-order cpython) unless TAG ends in F (the flow build's).  Extra args go to
# rulec_size (e.g. --base-only, --mode check --check-every 4, --threads 2).
set -u
id=$1; CS=$2; tag=$3; shift 3
# REF=1a (default): the reference runs/m5c2/ref1a/ID at research c100d8aad5 (v34.1a); REF=34: runs/m5c2/ref34/ID at the
# pin 5b6a08845e (give BIN= a cde878cd rulec_size: rule F at MIN; res34 re-made).  Out: runs/m5c2/cx/ID/TAG_C (REF=34: cx34).
REF=${REF:-1a}
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m5c; R=$D/runs/m5c2/ref$REF/$id; T=$D/runs/m10/cx$([ $REF = 1a ] || echo 34)/$id; mkdir -p $T
B=${BIN:-$D/runs/m10/npnr/xilinx/rulec/rulec_size}
A=(--py-round --line-order cpython --set-order cpython); [ "${tag%F}" != "$tag" ] && A=()
for c in $CS; do
  P=$R/rule_$c; [ -s $P/signoff_rows.tsv ] || P=$R/base_$c
  DP=$R/dump_$c; [ -d $DP ] || DP=$R/dumpb_$c
  O=$T/${tag}_$c; rm -rf $O; mkdir -p $O
  /usr/bin/time -f "%e s wall %U user %S sys %M KB" -o $O.time nice -n 10 taskset -c ${CPUS:-6,7} $B --signoff $c \
    --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json --sizes $R/route/pnr/sizes.vh \
    --out $O --netsplit $P/netsplit.json --so-dump $O/dump "${A[@]}" --route $R/route \
    --prefix bridge_i.udut. --pad-stall 10 "$@" > $O.err 2>&1; rc=$?
  echo "== $id $c $tag rc=$rc $(cat $O.time)"
  [ -d $P/jd ] && [ -d $O/jd ] && python3 $D/scratch/m5c2/cmp_jd.py $P/jd $O/jd $c
  python3 $D/scratch/m5c2/cmp_runs.py $DP $O/dump ${HOW:-} > $O.cmp; grep -E "^[A-Za-z']{1,5} |differing \(b\)|^by run|^runs|RESULT" $O.cmp
  if [ -s $P/sizes.vh ] && [ -s $O/sizes.vh ]; then
    diff <(grep define $P/sizes.vh) <(grep define $O/sizes.vh) > /dev/null && echo "sizes.vh SAME" || echo "sizes.vh DIFFER"
    diff $P/negative_sized.tsv $O/negative_sized.tsv > /dev/null && echo "negative_sized SAME" \
      || { echo "negative_sized DIFFER:"; diff $P/negative_sized.tsv $O/negative_sized.tsv | head -8; }
  fi
done
if [ "$CS" = "slow fast" ] && [ -s $R/rule/sizes.vh ] && [ -s $T/${tag}_slow/sizes.vh ]; then
  norm() { grep define $1 | awk '{s=$5; sub(/^rule_/,"",s); sub(/^[a-zA-Z0-9]+_/,"",s); print $2, $3, s}' | sort; }
  mkdir -p $T/${tag}_rule; $B --merge $T/${tag}_rule $T/${tag}_slow $T/${tag}_fast > /dev/null 2>&1
  diff <(norm $R/rule/sizes.vh) <(norm $T/${tag}_rule/sizes.vh) > /dev/null && echo "== $id merged $tag: sizes.vh SAME ($(grep -c define $R/rule/sizes.vh) defines)" \
    || echo "== $id merged $tag: sizes.vh DIFFER"
  diff <(cut -f1-4 $R/rule/negative_sized.premerge_dip.tsv | sort) <(cut -f1-4 $T/${tag}_rule/negative_sized.tsv | sort) > /dev/null \
    && echo "   merged negative_sized (before the dip gate) SAME" || { echo "   merged negative_sized DIFFER:"; \
    diff <(cut -f1-4 $R/rule/negative_sized.premerge_dip.tsv | sort) <(cut -f1-4 $T/${tag}_rule/negative_sized.tsv | sort) | head -6; }
fi
# the join dip gate (item 5) on the C++ corners: the pin's own signoff_size.py --dip-gate on a CA dir of the C++
# outputs, against the Python's (ref34.sh ran it on the Python's)
if [ "$CS" = "slow fast" ] && [ -d $T/${tag}_slow/jd ] && [ -d $T/${tag}_fast/jd ] && [ -s $T/${tag}_rule/negative_sized.tsv ]; then
  G=$T/${tag}_gate; rm -rf $G; mkdir -p $G/rule
  ln -s $T/${tag}_slow $G/rule_slow; ln -s $T/${tag}_fast $G/rule_fast
  cp $T/${tag}_rule/negative_sized.tsv $G/rule/negative_sized.tsv
  python3 $D/runs/m5c2/res$REF/research/tools/signoff_size.py --dip-gate $G $G/rule/negative_sized.tsv $G/rule/dip.tsv > $G/joindip.txt 2>&1
  echo "== $id dip gate on C++ $tag: rc=$? $(head -1 $G/joindip.txt)"
  diff $R/jd/joindip.tsv $G/jd/joindip.tsv > /dev/null && echo "   joindip.tsv SAME ($(($(wc -l < $R/jd/joindip.tsv)-1)) row(s))" \
    || { echo "   joindip.tsv DIFFER:"; diff $R/jd/joindip.tsv $G/jd/joindip.tsv | head -6; }
  diff <(cut -f1-4 $R/rule/negative_sized.tsv | sort) <(cut -f1-4 $G/rule/negative_sized.tsv | sort) > /dev/null && echo "   negative_sized after the gate SAME (cols 1-4)" \
    || { echo "   negative_sized after the gate DIFFER:"; diff <(cut -f1-4 $R/rule/negative_sized.tsv | sort) <(cut -f1-4 $G/rule/negative_sized.tsv | sort) | head -6; }
  cmp -s $R/rule/dip.tsv $G/rule/dip.tsv && echo "   dip.tsv SAME ($(wc -l < $G/rule/dip.tsv) line(s))" || echo "   dip.tsv DIFFER"
fi
