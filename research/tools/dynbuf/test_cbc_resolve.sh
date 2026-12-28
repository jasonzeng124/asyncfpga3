#!/bin/bash
# test_cbc_resolve.sh [TREE] -- audit T272 A4-6d (12-23): cbc_resolve.py picks the arms of a CBC re-solve at a longer
# limit. Synthetic arms_all.tsv + MILP arm tarballs with CBC logs (no farm data):
#   kf1@f: fpga20_2 ok, one MILP time-limited (O1T1); fpga20_3 FAILED with every MILP optimal (O2)
#   kf2@f: fpl22_4 ok O2; fpl22_5 ok O1T1 gap 0.9; fpl22_6 ok O1T1 gap 0.1; fpl22_8 ok O3
#   kf3@f: fpga20_2 ok O1T2 gap 0.5; fpga20_4 ok O2
#   C1  kf1 fpga20 CP 2 is a task: kf1 has no OK arm solved to optimality (its failed arm's optimal MILPs do not count)
#   C2  --top 2: the two largest gaps outside kf1 (kf2 fpl22 5, kf3 fpga20 2) are tasks, kf2 fpl22 6 (gap 0.1) is not
#   C3  one CP per task, the longest worst case first (kf3 fpga20 2: two time-limited MILPs)
#   C4  --picks (kf2 picked at fpl22 4): kf2's time-limited arms (fpl22 5, 6) and nothing else
#   N1  an arm whose MILPs were all optimal is never a task (kf2 fpl22 4 / 8, kf3 fpga20 4)
#   N2  NEG of the checker: --top 3 makes kf2 fpl22 6 a task, so C2's check fails on that table
# TREE defaults to this checkout; HEAD (990f17e0a7) has no cbc_resolve.py, so every check fails there.
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../.." && pwd)}")
CR=$T/research/tools/dynbuf/cbc_resolve.py
W=$(mktemp -d "${TMPDIR:-/tmp}/tcr.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
printf '# kf\tkernel\tform\tfront\tfixroot\tmanifest\tenv\tset\n' > "$W/scope.tsv"
for k in kf1 kf2 kf3; do printf '%s@f\t%s\tx2\tf\tcloud/fixtures/frontend\tm\t-\theadline\n' $k $k >> "$W/scope.tsv"; done
printf '# kernel\tfront\tform\tarm\talgo\tCP\tstatus\tbuffers\tcensus\tcycles_sum\tmilp_wall_s\tcbc\tvsim\twall_s\thw_md5\tplacement\treason\n' > "$W/arms.tsv"
arm() {  # arm KERNEL ARM STATUS CBC MILP_WALL GAPS... (one CBC log per gap; '-' = optimal)
  local k=$1 a=$2 st=$3 cbc=$4 mw=$5; shift 5
  printf '%s\tf\tx2\t%s\t%s\t%s\t%s\t1\tA:1\t100\t%s\t%s\tplain\t%s\th\t%s\t-\n' "$k" "$a" "${a%_*}" "${a#*_}" "$st" "$mw" "$cbc" "$(( ${mw%.*} + 5 ))" "$a" >> "$W/arms.tsv"
  mkdir -p "$W/mo/$k@f/$a/milp"; local i=0
  for g in "$@"; do
    if [ "$g" = - ]; then echo "Result - Optimal solution found" > "$W/mo/$k@f/$a/milp/cbc_output_1_$i.log"
    else printf 'Result - Stopped on time limit\n\nObjective value: 10\nLower bound: 5\nGap: %s\n' "$g" > "$W/mo/$k@f/$a/milp/cbc_output_1_$i.log"; fi
    i=$((i+1))
  done
  tar -C "$W/mo/$k@f" -czf "$W/mo/$k@f/$a.tar.gz" "$a"
}
arm kf1 fpga20_2 ok O1T1 310 - 0.05
arm kf1 fpga20_3 fail O2 20 - -
arm kf2 fpl22_4 ok O2 10 - -
arm kf2 fpl22_5 ok O1T1 305 - 0.9
arm kf2 fpl22_6 ok O1T1 305 - 0.1
arm kf2 fpl22_8 ok O3 10 - - -
arm kf3 fpga20_2 ok O1T2 610 - 0.5 0.2
arm kf3 fpga20_4 ok O2 10 - -
printf '# kernel\tpick\trow\nkf2\tfront_milp/f__fpl22_4\tpick\nkf2\tfront_milp/f__fpl22_5\trefused\n' > "$W/picks.tsv"
python3 "$CR" "$W/arms.tsv" "$W/mo" "$W/scope.tsv" "$W/t2.tsv" --top 2 > "$W/t2.log" 2>&1
python3 "$CR" "$W/arms.tsv" "$W/mo" "$W/scope.tsv" "$W/t3.tsv" --top 3 > /dev/null 2>&1
python3 "$CR" "$W/arms.tsv" "$W/mo" "$W/scope.tsv" "$W/tp.tsv" --picks "$W/picks.tsv" > /dev/null 2>&1
has() { awk -F'\t' -v k="$2" -v a="$3" -v c="$4" '!/^#/ && $2 == k && $7 == a && $8 == c {f=1} END {exit !f}' "$1" 2>/dev/null; }
set_of() { grep -v '^#' "$1" 2>/dev/null | awk -F'\t' '{print $2 "/" $7 "_" $8}' | sort | tr '\n' ' '; }
has "$W/t2.tsv" kf1@f fpga20 2 && ! has "$W/t2.tsv" kf1@f fpga20 3 && ok "C1 kf1 (no OK arm optimal) fpga20 2 is a task; the failed arm is not" \
  || no "C1 kf1: $(set_of "$W/t2.tsv") ($(tail -1 "$W/t2.log"))"
c2() { has "$1" kf2@f fpl22 5 && has "$1" kf3@f fpga20 2 && ! has "$1" kf2@f fpl22 6; }
c2 "$W/t2.tsv" && ok "C2 --top 2: the two largest gaps are tasks, gap 0.1 is not" || no "C2 top-2 set: $(set_of "$W/t2.tsv")"
[ "$(grep -v '^#' "$W/t2.tsv" 2>/dev/null | awk -F'\t' '$1 == 1 {print $2 "/" $7 "_" $8}')" = kf3@f/fpga20_2 ] \
  && [ -z "$(grep -v '^#' "$W/t2.tsv" 2>/dev/null | awk -F'\t' '$8 ~ /,/')" ] && ok "C3 one CP per task, the two-limit arm first" || no "C3 order / one CP per task"
[ "$(set_of "$W/tp.tsv")" = "kf2@f/fpl22_5 kf2@f/fpl22_6 " ] && ok "C4 --picks: kf2's time-limited arms only" || no "C4 --picks set: '$(set_of "$W/tp.tsv")'"
n1=0; for f in t2 t3 tp; do for x in "kf2@f fpl22 4" "kf2@f fpl22 8" "kf3@f fpga20 4"; do has "$W/$f.tsv" $x && n1=1; done; done
[ $n1 = 0 ] && [ -s "$W/t2.tsv" ] && ok "N1 no all-optimal arm is a task" || no "N1 an all-optimal arm is a task (or no table)"
has "$W/t3.tsv" kf2@f fpl22 6 && ! c2 "$W/t3.tsv" && ok "N2 --top 3 adds gap 0.1: C2's check fails on it" || no "N2 C2's check cannot fail"
exit $bad
