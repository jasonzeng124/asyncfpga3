#!/bin/bash
# test_body_step.sh NAME CORNER CPUS -- helper benchfall: runs the body patch's step (c') (v34_build.sh, extracted from the
# patched worktree /tmp/bot/tmp/bf/pw, lines '# (c'"'"')' .. its 'fi') on a rebuilt route, with the farm's kwin_<c>.tsv as
# step (c)'s output, and prints the tokens the flow would write.  Same variables as v34_build.sh: HW K V SO NR RUNS OUT c.
set -uo pipefail
N=$1; c=$2; CPU=$3
B=/tmp/bot/tmp/bf; PW=$B/pw; SP=$B/wt/bfspec/$N.spec
K=$(sed -n 's/^K=//p' "$SP"); S=${N#${K}_s}; S=${S%%_*}; WS=$(sed -n 's/^SDF=//p' "$SP")
HW=""; for h in $B/bq_*/hw/bq_${K}_*; do [ -s "$h/${K}_bench_gen.bit" ] && [ "$(md5sum < "$h/${K}_bench_gen.sdf" | cut -c1-8)" = "$WS" ] && HW=$h; done
[ -n "$HW" ] || { echo "no hw dir"; exit 1; }
SO=$B/res/$N; NR=$(awk -F'\t' '!/^#/ && NF > 2 {print $2; exit}' "$SO/kwin_$c.tsv")
OUT=$B/bodyt/$N/out; RUNS=$B/bodyt/$N/runs; rm -rf "$B/bodyt/$N"; mkdir -p "$OUT" "$RUNS"
cp "$SO/kwin_$c.tsv" "$OUT/kwin_$c.tsv"
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$PW/research/tools/suite/suite_one.sh")
V=""; read -r V _ <<< "$(R=$PW; cd "$PW"; eval "$CASE"; echo "$V x")"
BLK=$(sed -n "/^    # (c') the bench's request fall/,/^    fi\$/p" "$PW/research/data/v34/v34_build.sh")
[ -n "$BLK" ] || { echo "no (c') block"; exit 1; }
export TMPDIR=$B/t COLUMNS=1000
cd "$PW" || exit 1
BFK=NA BFS=not-run BFC=NA BFV=not-run
T0=$(date +%s)
eval "$(echo "$BLK" | sed 's#research/tools/margin/margin_gate.sh#taskset -c '"$CPU"' research/tools/margin/margin_gate.sh#')"
echo "$N $c: kwin_bf_${c}_ps=${BFK:-NA} bf_${c}_status=${BFS:-not-run} bf_clr_${c}_ps=${BFC:-NA} verdict_bf_$c=${BFV:-not-run} | farm kwin $(awk -F'\t' '!/^#/ {s += $4} END {print s}' "$OUT/kwin_$c.tsv") | wall $(( $(date +%s) - T0 )) s"
ls "$OUT"; ls "$RUNS"
