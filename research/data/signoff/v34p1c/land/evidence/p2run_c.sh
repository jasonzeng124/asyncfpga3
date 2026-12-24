#!/bin/bash
# p2run.sh TREE RUNSDIR K OUT -- test_route_ctl.sh (TREE's) on a local v34 rebuild (RUNSDIR: its RUNS), env as suite_one.sh
# sets it for route_ctl.sh (v34_build.sh's exports, GATE_MEMEXP / GATE_NRUNS as the suite's oracle left them, v1's band)
set -uo pipefail
TREE=$1; RU=$2; K=$3; OUT=$4
cd "$TREE"
CACHE=; eval "$(grep -m1 '^export CA_JOBS=2' research/data/v34/v34_build.sh)"; export BDC_STORE_LOOPTOKEN_MC=1; unset AUTO_GUARD_E SUITE_CORNERS
export TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/c2 COLUMNS=1000
N=${PN:-su_${K}_1}; RT=$(basename $(ls -d $RU/g/${N}_* | head -1)); IT=${RT#${N}_}
SO=${PSO:-$RU/suite/${K}_1}; HW=$RU/hw/$RT; D=${K}_bench_gen
V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex
case $K in collatz) V=research/data/eventgraph/gate/col18.hex;; esac; [ -n "${PVEC:-}" ] && V=$PVEC
X4=$RU/r/$RT/xray.sdf; [ -s "$X4" ] || X4=$RU/g/$RT/xray.sdf
[ -s "$SO/memexp.txt" ] && export GATE_MEMEXP=$SO/memexp.txt; [ -n "${PMEMEXP:-}" ] && export GATE_MEMEXP=$PMEMEXP
NR=$(sed -n 's/^nondegen: GATE_NRUNS [0-9]* -> \([0-9]*\).*/\1/p' "$SO/oracle.note" 2>/dev/null | tail -1); [ -n "$NR" ] && export GATE_NRUNS=$NR
echo "p2run $(date -u +%FT%TZ) tree=$TREE route=$RT hw=$HW V=$V X4=$X4 memexp=${GATE_MEMEXP:-} nruns=${GATE_NRUNS:-} TC=$TC"
echo "fasm $(md5sum < $HW/$D.fasm | cut -c1-8) sdf $(md5sum < $HW/$D.sdf | cut -c1-8) npnr $(grep -m1 sha256 $HW/toolchain.txt 2>/dev/null || grep -m1 sha256 ${PTC:-/dev/null})"
GATE_RUNTS=1 GLS_SDF_FIELD=band GLS_SDF_BAND=1 GLS_SDF_BAND_INST=@$RU/g/$RT/v1/chains.band \
  bash research/tools/ctl/test_route_ctl.sh "$HW" "$D" "$V" "$SO/exp.txt" env "$RU/g/$RT/slow.sdf" "$OUT" "$X4"
echo "rc=$? $(date -u +%FT%TZ)"
