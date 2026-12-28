#!/bin/bash
# kwgate.sh TREE RUNS OUTDIR CPUS SEED KERNEL (polf's tools/kwgate.sh, the kernel an argument) -- rerun v34_build.sh's
# kernel-window GLS (block (c): margin_gate.sh smax and meas on the
# judged bits, the suite's vectors and expected values from the C) of a finished run, with GATE_ANNOTATE=1 added (bench_gate.sh:
# annot_gate.py -> annotate.log, ANNOTATE_DONE + SDF warning count). Same env as v34_build.sh's block; work kept in OUTDIR.
TREE=$1; RUNS=$2; O=$3; C=$4; S=$5; K=${6:?kernel}; N=su
cd "$TREE" || exit 1
export TMPDIR=/tmp/bot/tmp/v341d/t COLUMNS=1000
mkdir -p "$O"
SO=$RUNS/suite/${K}_$S; SL=$(tail -1 "$SO/result.txt")
IT=$(echo "$SL" | grep -o ' it=[^ ]*' | head -1 | cut -d= -f2)
HW=$RUNS/hw/${N}_${K}_${S}_$IT
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' research/tools/suite/suite_one.sh)
V=""; read -r V _ <<< "$(R=$PWD; eval "$CASE"; echo "$V x")"
NR=$(sed -n 's/^nondegen: GATE_NRUNS [0-9]* -> \([0-9]*\).*/\1/p' "$SO/oracle.note" 2>/dev/null | tail -1)
echo "HW $HW V $V NR ${NR:-unset} fasm $(md5sum < $HW/${K}_bench_gen.fasm | cut -c1-8) start $(date -u +%T)" > "$O/kwgate.txt"
for c in smax meas; do
  ( [ -s "$SO/memexp.txt" ] && export GATE_MEMEXP=$SO/memexp.txt
    [ -n "$NR" ] && export GATE_NRUNS=$NR
    GATE_ANNOTATE=1 GATE_STOP_FIRST=1 GATE_TBATCH=1200000 taskset -c "$C" research/tools/margin/margin_gate.sh "$HW" "$K" "$V" "$SO/exp.txt" "$O/kw_$c" "$c" \
      < /dev/null 2>&1 | tail -1 ) > "$O/verdict_$c.txt"
  E=$O/kw_$c/env
  echo "$c: $(head -1 $O/verdict_$c.txt | cut -c1-300)" >> "$O/kwgate.txt"
  echo "$c: kwin $(sed -n 's/.*\bkwin_call_sum_ps=\([^ ]*\).*/\1/p' $E/kwin.txt | head -1); annotate.log: $(find $O/kw_$c -name annotate.log | head -1); ANNOTATE_DONE $(find $O/kw_$c -name annotate.log -exec grep -c ANNOTATE_DONE {} + | head -1); SDF warn/err $(find $O/kw_$c -name annotate.log -exec grep -ciE 'SDF (WARNING|ERROR)' {} + | head -1); $(find $O/kw_$c -name annotate.log -exec grep -h GENANNOT {} + | head -1 | cut -c1-200)" >> "$O/kwgate.txt"
done
echo "end $(date -u +%T)" >> "$O/kwgate.txt"
