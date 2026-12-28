#!/bin/bash
# test_stage2_names.sh [MODE] -- constructed case for stage2.py's names (helper dynedge, 2026-12-24): a placement already
# staged keeps its name when a later arm at a SMALLER CP reproduces it (the edge rule's next steps: milp_next1's CP 24 of
# test_memory_12@front_val gave the hw of its routed and picked fpl22_32 placement, start-test task 35).
#   run 1: arms om (hw H0), fpl22_8 (H1, 20 cycles), fpl22_16 and fpl22_32 (both H2, 18 cycles) -> placements
#          front__fpl22_8, front__fpl22_16 (arms fpl22_16,fpl22_32)
#   run 2: + fpl22_12 (H2 again) and fpl22_24 (H3, a new placement of H2's kind)
# Required after run 2: H2 is still front__fpl22_16 with CP 16 and arms fpl22_12,fpl22_16,fpl22_32; no dir
# front__fpl22_12 was staged; H3 is staged as front__fpl22_24 ('alt': H2 is its kind's smallest-CP member); the rows of
# run 1's other placements are unchanged; a re-run with no new arm writes the same placements.tsv.
# MODE old    : 2e2b3997a94's stage2.py (names a placement by its first arm) -> FAILS
#      patched: this checkout's stage2.py -> must PASS
set -uo pipefail
MODE=${1:-patched}
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/test_s2n.XXXXXX"); trap 'rm -rf "$T"' EXIT
S2=$R/research/tools/dynbuf/stage2.py
if [ "$MODE" = old ]; then git -C "$R" show 2e2b3997a94:research/tools/dynbuf/stage2.py > "$T/stage2_old.py" || exit 1; S2=$T/stage2_old.py; fi
cd "$T" || exit 1
mkdir -p runs/kX@front dest out
printf '# scope (fixture)\nkX@front\tkX\tx2\tfront\tfix\tmf\t-\theadline\n' > scope.tsv
echo "1,1" > runs/kX@front/freq_vec.csv
arm() {  # arm NAME ALGO CP HW CYCLES NBUF
  local A=$1; mkdir -p "a/$A/v"
  for f in export.mlir est.txt vsim.txt vec.src vec.hex shape.txt; do echo "$A $f" > "a/$A/$f"; done
  echo "module m_$4; endmodule" > "a/$A/v/kX.v"; echo "hw $4" > "a/$A/hw.mlir"
  local L=on-merges; [ "$2" = om ] || L="$2 CP $3"
  echo "kX | $L | ok | buffers $6 [ONE_SLOT_BREAK_DV:$6 ] | cycles_sum $5 | 3 calls, 0 differ | milp_wall_s 0.5 cbc O4 | hw $4 | vsim plain | wall_s 1" > "a/$A/line.txt"
  tar -C a -czf "runs/kX@front/$A.tar.gz" "$A"; }
arm om om - H0 30 1; arm fpl22_8 fpl22 8 H1 20 3; arm fpl22_16 fpl22 16 H2 18 2; arm fpl22_32 fpl22 32 H2 18 2
python3 "$S2" scope.tsv runs dest out > s2_1.log 2>&1 || { echo "FAIL run 1: $(tail -1 s2_1.log)"; exit 1; }
cp out/placements.tsv plc_1.tsv
arm fpl22_12 fpl22 12 H2 18 2; arm fpl22_24 fpl22 24 H3 18 2
python3 "$S2" scope.tsv runs dest out > s2_2.log 2>&1 || { echo "FAIL run 2: $(tail -1 s2_2.log)"; exit 1; }
cp out/placements.tsv plc_2.tsv
python3 "$S2" scope.tsv runs dest out > s2_3.log 2>&1
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
col() { awk -F'\t' -v h="$1" -v c="$2" '!/^#/ && $16 == h {print $c}' "${3:-plc_2.tsv}" | sort -u | paste -sd' '; }
H2=$(md5sum < a/fpl22_16/hw.mlir | cut -c1-32); H3=$(md5sum < a/fpl22_24/hw.mlir | cut -c1-32)
chk "run 1 names H2 front__fpl22_16 (control: the fixture stages as the real sweep did)" '[ "$(col $H2 6 plc_1.tsv)" = front__fpl22_16 ]'
chk "run 2: H2 keeps its name front__fpl22_16 and CP 16" '[ "$(col $H2 6)" = front__fpl22_16 ] && [ "$(col $H2 9)" = 16 ]'
chk "run 2: H2's arms column lists the new arm (fpl22_12,fpl22_16,fpl22_32)" '[ "$(col $H2 10)" = fpl22_12,fpl22_16,fpl22_32 ]'
chk "run 2: no dir front__fpl22_12 staged (H2 is not staged twice)" '[ ! -e dest/front__fpl22_12 ]'
chk "run 2: H3 staged as front__fpl22_24, alt of H2's kind" '[ -d dest/front__fpl22_24/kX ] && [ "$(col $H3 6) $(col $H3 15)" = "front__fpl22_24 alt" ]'
chk "run 2: run 1's other rows unchanged" 'diff <(grep -v "$H2" plc_1.tsv) <(grep -v -e "$H2" -e "$H3" plc_2.tsv) > /dev/null'
chk "run 3 (no new arm): same placements.tsv" 'cmp -s plc_2.tsv out/placements.tsv'
[ $bad = 0 ] && echo "PASS test_stage2_names.sh ($MODE)" || echo "FAIL test_stage2_names.sh ($MODE)"
exit $bad
