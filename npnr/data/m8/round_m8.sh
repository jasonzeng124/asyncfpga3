#!/usr/bin/env bash
# round_m8.sh BIN TAG SRC ROUND SPEC THREADS [VAR=VALUE...] (round_m7b.sh with out in runs/m8/rd, pinned to CPUS (6,7) and BIN_ARGS passed to BIN) -- one offline in-process round (rulec_round[_compat] of
# M5b or M7b) on a kept round dir SRC (its routed.json, xray SDF, arcs.tsv; read-only), with the lane's environment from
# SPEC (its ENV line, SZ_R = runs/m5b/resR1, SZ_START = its SIZES), THREADS sensitivity threads per band (two bands at
# once), nice 10.  Out: runs/m7b/rd/TAG/rROUND (+ time.txt, out.txt with the round's stage lines).
set -u
BIN=$(readlink -f "$1"); TAG=$2; SRC=$(readlink -f "$3"); RN=$4; SPEC=$(readlink -f "$5"); TH=$6; shift 6
D=$HOME/dev2/proj/afpga-npnr; RES=$D/runs/m5b/resR1; O=$D/runs/m8/rd/$TAG
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
rm -rf "$O"; mkdir -p "$O/r$RN"
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$RES SZ_START=$RES/$(get SIZES)
for kv in "$@"; do export "$kv"; done
. ~/.venvs/afpga/bin/activate
X=$SRC/xray.inproc.sdf; [ -f "$X" ] || X=$SRC/xray.sdf; [ -f "$X" ] || X=$SRC/seed1/pnr/soak_xray.sdf
J=$SRC/routed.json; [ -f "$J" ] || J=$SRC/seed1/pnr/soak_routed.json
ln -s "$J" "$O/r$RN/routed.json"; cp "$SRC/arcs.tsv" "$O/r$RN/arcs.tsv"
echo "bin $BIN $(sha256sum < "$BIN" | cut -c1-16); src $SRC r$RN; threads $TH; env $*; load $(cut -d' ' -f1-3 /proc/loadavg)" > "$O/info.txt"
/usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/time.txt" nice -n 10 taskset -c ${CPUS:-6,7} "$BIN" ${BIN_ARGS:-} --dir "$O/r$RN" --round $RN \
  --json "$O/r$RN/routed.json" --xray "$X" --threads $TH > "$O/out.txt" 2> "$O/err.txt"
rc=$?
echo "$TAG rc $rc: $(cat "$O/time.txt" | tail -1); $(head -1 "$O/out.txt" | cut -c1-100)"
exit $rc
