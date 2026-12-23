#!/usr/bin/env bash
# t_unread.sh BIN OUT [tm_r4|tm_r1] -- review2: an xray SDF arc line the rule cannot read (a negative delay) in the C++ round (M5b
# rulec_round) on test_memory_10 round 4 (runs/m5b/in/tm_r4, a clean round), without the race step.  Cases:
#   ok      the route as it is
#   unread  the two arcs stage[1].pair[B] O5 -> stage[2].pair[B] P of ulink_n_trueResult_10 written as (-1:-1:-1)
# Prints rc, status.txt and the G gap lines of each band's report.txt.  Env as review_m5b.sh.
set -u
BIN=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(readlink -f "$2")
D=$HOME/dev2/proj/afpga-npnr; RES=$D/runs/m5b/resR1; IN=${3:-tm_r4}; R=${TEST_IN:-$D/runs/m5b/in}/$IN; RN=${IN#tm_r}   # TEST_IN: runs/review2/in (a copy of tm_r1)
# tm_r4: pair[24] O5 -> stage[2] pair[24] A4 (no row moves); tm_r1: pair[4] O5 -> stage[2] pair[4] A3, the latest bit of
# rule I's worst row (I ulink_n_trueResult_10.many.stage[2], -31.96 at band 0.20)
B=24; P=A4; [ "$IN" = tm_r1 ] && { B=4; P=A3; }
SPEC=$RES/research/data/suite/board/tree/test_memory_10_s2.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
for kv in $(get ENV); do export "$kv"; done
export SZ_R=$RES SZ_START=$RES/$(get SIZES)
unset AUTO_RACE_Z AUTO_RACE_KAPPA
. ~/.venvs/afpga/bin/activate
X0=$R/seed1/pnr/soak_xray.sdf
awk -v B=$B -v P=$P 'index($0, "(INTERCONNECT bridge_i.udut.ulink_n_trueResult_10.many.stage\\[1\\].u.lat.pair\\[" B "\\].u\\$LUT5/O5 bridge_i.udut.ulink_n_trueResult_10.many.stage\\[2\\].u.lat.pair\\[" B "\\].u\\$LUT") && index($0, "/" P " (") {gsub(/\([0-9]+:[0-9]+:[0-9]+\)/, "(-1:-1:-1)"); n++} {print} END {print n " line(s) changed" > "/dev/stderr"}' "$X0" > "$OUT/xray_unread.sdf"
for c in ok unread; do
  W=$OUT/$c; rm -rf "$W"; mkdir -p "$W/r$RN"
  ln -s "$R/seed1/pnr/soak_routed.json" "$W/r$RN/routed.json"; cp "$R/arcs.tsv" "$W/r$RN/arcs.tsv"
  X=$X0; [ $c = unread ] && X=$OUT/xray_unread.sdf
  /usr/bin/time -f "%e s" -o "$W/time.txt" nice -n 10 "$BIN" --dir "$W/r$RN" --round $RN --json "$W/r$RN/routed.json" --xray "$X" --threads 1 > "$W/out.txt" 2> "$W/err.txt"
  rc=$?
  echo "== $c: rc $rc, status '$(cat "$W/r$RN/status.txt" 2>/dev/null)', $(cat "$W/time.txt")"
  grep -h 'G? \|no readable delay' "$W"/r$RN/ca/rule_*/report.txt 2>/dev/null | sort -u | cut -c1-220
  grep -h '^# verdict' "$W"/r$RN/ca/rule_*/verdict.tsv 2>/dev/null
  grep -h '^  I  .*trueResult_10.many.stage\[2\]' "$W"/r$RN/ca/rule_*/report.txt 2>/dev/null | sort -u | cut -c1-200
  cat "$W"/r$RN/ca/rule/negative_sized.tsv 2>/dev/null
done
