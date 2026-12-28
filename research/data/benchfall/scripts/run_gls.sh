#!/bin/bash
# run_gls.sh NAME MODE CORNER CPUS -- one kernel-window GLS run of a rebuilt flow-v34 route, as v34_build.sh step (c) runs it
# (margin_gate.sh CORNER, GATE_STOP_FIRST=1, GATE_TBATCH=1200000, the farm task's exp.txt / memexp.txt, GATE_NRUNS = the
# farm's n_runs), with helper benchfall's bench monitor:
#   MODE base       = no monitor (the generator, exactly the farm's run: its kwin must equal the farm's kwin_CORNER_ps)
#   MODE probe      = gen_bf_mon.py BF_MODE=probe (vvp: the generator refuses mon_gen.v by name; no forcing)
#   MODE ideal      = BF_MODE=ideal (req forced low at the ack's rise)
#   MODE hold50     = BF_MODE=hold=50000 (NEG: req held 50 ns after the ack's rise)
# NAME = K_sS_F (bfspec/NAME.spec); the route's hw dir is found under /tmp/bot/tmp/bf/bq_*/hw/bq_K_S (sdf checked = spec's).
set -uo pipefail
N=$1; MODE=$2; C=$3; CPU=$4
B=/tmp/bot/tmp/bf; WT=$B/wt; SP=$WT/bfspec/$N.spec; KS=$B/keep_src
K=$(sed -n 's/^K=//p' "$SP"); S=${N#${K}_s}; S=${S%%_*}; WS=$(sed -n 's/^SDF=//p' "$SP")
HW=""; for h in $B/bq_*/hw/bq_${K}_*; do [ -s "$h/${K}_bench_gen.bit" ] && [ "$(md5sum < "$h/${K}_bench_gen.sdf" | cut -c1-8)" = "$WS" ] && HW=$h; done
[ -n "$HW" ] || { echo "run_gls: no rebuilt hw dir for $N with sdf $WS"; exit 1; }
CM=$(head -1 "$SP" | sed -n 's/.*results\/\([^ ]*\) (it.*/\1/p')   # REQ/TASK
RD=$B/res/$N; mkdir -p "$RD"
for f in exp.txt memexp.txt kwin_$C.tsv kwin_$C.txt result.txt; do [ -s "$RD/$f" ] || git -C "$WT" show "origin/claude/cluster:results/$CM/$f" > "$RD/$f" 2>/dev/null || rm -f "$RD/$f"; done
NR=$(awk -F'\t' '!/^#/ && NF > 2 {print $2; exit}' "$RD/kwin_$C.tsv")
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$WT/research/tools/suite/suite_one.sh")
V=""; read -r V _ <<< "$(R=$WT; cd "$WT"; eval "$CASE"; echo "$V x")"
# BF_VEC / BF_EXP / BF_TAG (optional): another vector file (absolute path) with its expected values, and a suffix for the
# output dir (quadrec: the vectors with n <= 5 only; vvp does not get through the n = 256 call)
EXP=$RD/exp.txt; [ -n "${BF_VEC:-}" ] && { V=$BF_VEC; EXP=$BF_EXP; }
export TMPDIR=$B/t COLUMNS=1000
case $MODE in base) unset PS_MON_GEN BF_MODE;; probe) export PS_MON_GEN=$KS/gen_bf_mon.py BF_MODE=probe;;
  ideal) export PS_MON_GEN=$KS/gen_bf_mon.py BF_MODE=ideal;; idealflush) export PS_MON_GEN=$KS/gen_bf_mon_flush.py BF_MODE=ideal;; idealhb) export PS_MON_GEN=$KS/gen_bf_mon_hb.py BF_MODE=ideal;; probehb) export PS_MON_GEN=$KS/gen_bf_mon_hb.py BF_MODE=probe;; probeflush) export PS_MON_GEN=$KS/gen_bf_mon_flush.py BF_MODE=probe;; hold50) export PS_MON_GEN=$KS/gen_bf_mon.py BF_MODE=hold=50000;;
  file=*) export PS_MON_GEN=$KS/copy_mon.py BF_MONFILE=${MODE#file=}; MODE=$(basename "${MODE#file=}" .v);;
  *) echo "mode $MODE"; exit 2;; esac
O=$B/gls/$N/${C}_$MODE${BF_TAG:-}; rm -rf "$O"; mkdir -p "$O"
T0=$(date +%s)
{ echo "run_gls $N $MODE $C hw $HW sdf $WS V $V NR $NR mon ${PS_MON_GEN:-none} ${BF_MODE:-} cpus $CPU start $(date -u +%FT%TZ)"
  cd "$WT" && ( [ -s "$RD/memexp.txt" ] && export GATE_MEMEXP=$RD/memexp.txt
    GATE_NRUNS=$NR GATE_STOP_FIRST=1 GATE_TBATCH=1200000 taskset -c "$CPU" research/tools/margin/margin_gate.sh "$HW" "$K" "$V" "$EXP" "$O/w" "$C" < /dev/null 2>&1 | tail -1 )
  echo "kwin: $(cat "$O/w/env/kwin.txt" 2>/dev/null)"
  echo "farm: $(cat "$RD/kwin_$C.txt")"
  echo "end $(date -u +%FT%TZ) wall $(( $(date +%s) - T0 )) s"; } > "$O/log.txt" 2>&1
cp "$O/w/env/run.log" "$O/run.log" 2>/dev/null; cp "$O/w/env/kwin.tsv" "$O/kwin.tsv" 2>/dev/null; cp "$O/w/env/mon_gen.v" "$O/" 2>/dev/null
cp "$O/w/env/netlist_split.v.split.txt" "$O/" 2>/dev/null
cat "$O/log.txt"
