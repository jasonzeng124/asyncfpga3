#!/usr/bin/env bash
# ab.sh K S "KNOB ENV" "EDITS" -- helper h13d's check that a search edit predicts a build (as storage_pass.sh, on the flow's
# own build path): two arms of the shipped route, both UNTRIMMED and built exactly as the flow builds (board_rebuild.sh:
# lane2.sh at the route's BUILD commit, nextpnr m13, its in-place sizer from the iteration's start sizes):
#   base  the spec with TRIMS=- (its SDF must still be the farm's: the same route; the trimmed-fasm check then refuses,
#         which is expected: the bits are the untrimmed ones, kept in the arm's hw dir)
#   knob  the same plus KNOB ENV (the knobs s13d_storage.py's pair_b1000 row chose on the shipped graph, fixed before)
# Order: base build -> base stack + graph -> PREDICTION of the knob arm's P from the base arm's graph with EDITS (written,
# date-stamped, to keep/PREDICTION_AB.txt BEFORE the knob arm is built) -> knob build -> knob stack -> measured P.
set -uo pipefail
K=$1; S=$2; KN=$3; ED=$4
B=/tmp/bot/tmp/s13d/ab; W=/tmp/bot/tmp/wt_s13d; SP=$W/research/data/s13d/${K}_s$S.spec; KEEP=$SHARED/helpers/h13d/keep
mkdir -p $B/spec $B/eg $B/rcache
SEED=$(sed -n 's/^SEED=//p' $SP); N=bq_${K}_$SEED; D=${K}_bench_gen
VEC=$W/kernels/$K/vec.hex; [ -f $VEC ] || VEC=$W/research/data/suite/vec/$K.hex
sed 's/^TRIMS=.*/TRIMS=-/' $SP > $W/research/data/s13d/ab_base_${K}_s$S.spec
sed 's/^TRIMS=.*/TRIMS=-/; s/^ENV=\(.*\)$/ENV=\1 '"$KN"'/' $SP > $W/research/data/s13d/ab_knob_${K}_s$S.spec
log() { echo "$(date -u +%FT%TZ) ab $K s$S $*" >> /tmp/bot/tmp/s13d/ab.log; }
arm() {   # arm NAME -> builds, restores the untrimmed bit, runs the flow column stack; graph to $B/eg/NAME_K_sS
  local a=$1 R=$B/$1
  (cd $W && env RCACHE_DIR=$B/rcache TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_RUNS=$R BQ_LANE=ab TMPDIR=/tmp/bot/tmp/s13d/t COLUMNS=1000 JOBS=2 \
     taskset -c 18-20 research/tools/suite/board_rebuild.sh --fresh research/data/s13d/ab_${a}_${K}_s$S.spec > $B/${a}_${K}_s$S.build.log 2>&1)
  log "$a build rc=$? $(tail -1 $B/${a}_${K}_s$S.build.log | cut -c1-200)"
  [ -f $R/hw/$N/$D.bit ] || { [ -f $R/hw/$N/$D.untrimmed.bit ] && cp $R/hw/$N/$D.untrimmed.bit $R/hw/$N/$D.bit; }
  [ -f $R/hw/$N/$D.untrimmed.fasm ] && [ ! -f $R/hw/$N/$D.fasm.orig ] && cp $R/hw/$N/$D.untrimmed.fasm $R/hw/$N/$D.fasm
  [ -f $R/hw/$N/${D}_routed.untrimmed.json ] && cp $R/hw/$N/${D}_routed.untrimmed.json $R/hw/$N/${D}_routed.json
  local SRC=$R/src/ab
  git -C $SRC sparse-checkout add /research/data/speed/ > /dev/null 2>&1
  (cd $SRC && env DUMP_FIELD= RUNS=$R TMPDIR=/tmp/bot/tmp/s13d/t COLUMNS=1000 JOBS=1 taskset -c 18-20 \
     research/tools/fifteen/lane2_run.sh $N $K $VEC > $B/${a}_${K}_s$S.stack.log 2>&1)
  local G=$B/eg/${a}_${K}_s$S; rm -rf $G; mkdir -p $G; cp $SRC/research/data/eventgraph/graphs/$N/* $G/ 2>/dev/null
  log "$a stack: $(tail -1 $B/${a}_${K}_s$S.stack.log | cut -c1-200)"
}
arm base
G=$B/eg/base_${K}_s$S
if [ -s $G/check.txt ]; then
  P=$(EG=$W/research/tools/eventgraph taskset -c 18-20 python3 - "$G" "$ED" <<'PY'
import sys, os
sys.path.insert(0, os.environ["EG"]); sys.argv = [sys.argv[0], sys.argv[1], sys.argv[2]]
from whatif import G
g = G(sys.argv[1]); g.use_aliases = True; base = g.period()[0]
out = []
for wire in (1000, 0):
    g2 = g.copy(); g2.stage_wire = wire
    for e in sys.argv[2].split(): g2.apply(e)
    out.append(g2.period()[0])
print("base %.0f predicted(wire 1000) %.0f predicted(wire 0) %.0f" % (base, out[0], out[1]))
PY
)
  echo "# $(date -u +%FT%TZ) h13d A/B $K s$S (written before the knob arm is built): base arm (untrimmed rebuild) graph $P ps; knob arm env: $KN; edits: $ED; rule: the measured knob-arm P must fall inside predicted(wire 0) - 1.5 ns .. predicted(wire 1000) + 1.5 ns (the graph under-charges a new stage 1-3 ns; seed scatter ~1 ns), and below the base arm's P" >> $KEEP/PREDICTION_AB.txt
  log "prediction: $P"
else
  log "base arm has no graph: no prediction, knob arm not built"; exit 1
fi
arm knob
log "measured knob arm: $(grep -o 'period P = [0-9]*' $B/eg/knob_${K}_s$S/check.txt 2>/dev/null)"
