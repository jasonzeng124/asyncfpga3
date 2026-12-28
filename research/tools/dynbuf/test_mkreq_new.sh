#!/bin/bash
# test_mkreq_new.sh [MODE] -- mkreq.py WAVE new (helper dynedge, 2026-12-24): seed 1 of every MILP placement, rep or alt,
# that no default-wrapper routes file of OUTDIR routes at seed 1; store kernels' new placements need a scan row first.
#   fixture (rolled-like scope fill@front, ipow@front; fill is a store kernel: it has rtl_scan.tsv rows):
#     fill: om; front__fpga20_2 rep (routes_f20x s1); front__fpga20_4 alt (routes_altx s1); front__fpl22_3 rep (routes_f22x
#           s1); front__fpl22_12 rep, NEW (only a seed-2 row in routes_pickx: not a seed 1)
#     ipow: om; front__fpga20_2 rep (routes_f20x s1); front__fpga20_12 alt, NEW (only a port-B seed-1 row in routes_pbx)
#   N1  NEG: fill front__fpl22_12 has no rtl_scan.tsv row -> exit 1, no routes file written
#   W1  with its scan row ('portb'): exactly 2 rows -- fill front_milp/front__fpl22_12 env WRAP38_PORTB=1 tables
#       dynbuf_f22:fpl22:12, ipow front_milp/front__fpga20_12 env - tables dynbuf_alt:fpga20:12; request dynbuf_<NAME>a.sh
#       reads OUTDIR's routes file; no header placeholder left
#   N2  NEG: without --wave-name -> exit 1
# MODE old: 2e2b3997a94's mkreq.py ("unknown wave new") -> FAILS; patched: this checkout's -> must PASS
set -uo pipefail
MODE=${1:-patched}
T=$(cd "$(dirname "$0")/../../.." && pwd)
W=$(mktemp -d "${TMPDIR:-/tmp}/tmn.XXXXXX"); O=$T/research/data/dynbuf/zz_test_new_$$; trap 'rm -rf "$W" "$O"' EXIT
MQ=research/tools/dynbuf/mkreq.py
if [ "$MODE" = old ]; then git -C "$T" show 2e2b3997a94:$MQ > "$T/research/tools/dynbuf/zz_mkreq_old_$$.py" || exit 1
  MQ=research/tools/dynbuf/zz_mkreq_old_$$.py; trap 'rm -rf "$W" "$O" "$T/research/tools/dynbuf/zz_mkreq_old_$$.py"' EXIT; fi
mkdir -p "$O" "$W/req" "$W/plc"
printf '# kf\tkernel\tform\tfront\tfixroot\tmanifest\tenv\tset\n' > "$O/scope.tsv"
for k in fill ipow; do printf '%s@front\t%s\trolled\tfront\tfx\tresearch/data/dynsil/k38/front_manifest.sha256\t-\theadline\n' $k $k >> "$O/scope.tsv"; done
printf '# kernel\tfront\tform\treason\n' > "$W/plc/refused.tsv"
P() { printf '%s\tfront\trolled\t-\tmf\t%s\t%s\t%s\t%s\t%s\t100\t2\tONE_SLOT_BREAK_DV:2\t%s:100:x\t%s\th\n' "$@"; }
{ printf '# kernel\tfront\tform\tenv\tmanifest_of_front\tstaged\tname\talgo\tCP\tarms\tcycles_sum\tbuffers\tcensus\tkind_group\tkind_rep\thw_md5\n'
  printf 'fill\tfront\trolled\t-\tmf\tfront\tom\ton-merges\t-\tom\t200\t1\t-\t-\tom\th\n'
  P fill front__fpga20_2 fpga20_2 fpga20 2 fpga20_2 fpga20 rep; P fill front__fpga20_4 fpga20_4 fpga20 4 fpga20_4 fpga20 alt
  P fill front__fpl22_3 fpl22_3 fpl22 3 fpl22_3 fpl22 rep; P fill front__fpl22_12 fpl22_12 fpl22 12 fpl22_12 fpl22 rep
  printf 'ipow\tfront\trolled\t-\tmf\tfront\tom\ton-merges\t-\tom\t200\t1\t-\t-\tom\th\n'
  P ipow front__fpga20_2 fpga20_2 fpga20 2 fpga20_2 fpga20 rep; P ipow front__fpga20_12 fpga20_12 fpga20 12 fpga20_12 fpga20 alt
} > "$W/plc/placements.tsv"
H=$'# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables'
r() { printf '%s\t%s\t%s\trolled\tfront_milp/%s\tm\t%s\t-\t-\tt\n' "$@"; }
{ echo "$H"; r 1 fill 1 front__fpga20_2 -; r 2 ipow 1 front__fpga20_2 -; } > "$O/routes_f20x.tsv"
{ echo "$H"; r 1 fill 1 front__fpga20_4 -; } > "$O/routes_altx.tsv"
{ echo "$H"; r 1 fill 1 front__fpl22_3 -; } > "$O/routes_f22x.tsv"
{ echo "$H"; r 1 fill 2 front__fpl22_12 -; } > "$O/routes_pickx.tsv"
{ echo "$H"; r 1 ipow 1 front__fpga20_12 WRAP38_PORTB=1; } > "$O/routes_pbx.tsv"
S=$'\tVERDICT PASS\t-\t-\t-'
{ echo "# rtl_scan (fixture)"; for f in front__fpga20_2 front__fpga20_4 front__fpl22_3; do printf 'fill\trolled\tfront_milp/%s\t-%s\tdefault\t-\n' $f "$S"; done; } > "$O/rtl_scan.tsv"
: > "$O/front_milp_manifest.sha256"; : > "$O/fronts_manifest.sha256"
printf 'STHEAD\tx\nSTRESULT\tx\nSTTIME\tx\nSTRSS\tx\nMANDATE\tx\nSTWHO\tx\n' > "$O/header_vars.txt"
run() { ( cd "$T" && R=$T python3 $MQ new "$O/scope.tsv" "$W/plc/placements.tsv" "$O" "$W/req" "$@" ) > "$W/mq.log" 2>&1; }
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
run --wave-name nx; rc=$?
[ $rc = 1 ] && [ ! -e "$O/routes_nx.tsv" ] && grep -q "no rtl_scan.tsv row" "$W/mq.log" && ok "N1 NEG: store kernel's new placement without a scan row: exit 1, nothing written" \
  || no "N1 rc=$rc ($(tail -1 "$W/mq.log"))"
printf 'fill\trolled\tfront_milp/front__fpl22_12\t-\tRTL check FAILED\tcollision=2\tVERDICT PASS\t-\tportb\tportb: default COLLISION 4 elements\n' >> "$O/rtl_scan.tsv"
run --wave-name nx; rc=$?
got=$(grep -v '^#' "$O/routes_nx.tsv" 2>/dev/null | cut -f2,3,5,7,10 | tr '\t' ' ' | paste -sd'|')
want="fill 1 front_milp/front__fpl22_12 WRAP38_PORTB=1 dynbuf_f22:fpl22:12|ipow 1 front_milp/front__fpga20_12 - dynbuf_alt:fpga20:12"
[ $rc = 0 ] && [ "$got" = "$want" ] && ok "W1 exactly the 2 unrouted placements (rep and alt), port B from the scan" || no "W1 rc=$rc got '$got' ($(tail -1 "$W/mq.log"))"
grep -q "^RT=research/data/dynbuf/zz_test_new_$$/routes_nx.tsv" "$W/req/dynbuf_nxa.sh" 2>/dev/null && ! grep -q '@[A-Z]*@' "$W/req/dynbuf_nxa.sh" \
  && ok "W1 request dynbuf_nxa.sh reads OUTDIR's routes file; no placeholder left" || no "W1 request ($(ls "$W/req"))"
rm -f "$O/routes_nx.tsv"; run; rc=$?
[ $rc = 1 ] && [ ! -e "$O/routes_new.tsv" ] && ok "N2 NEG: no --wave-name: exit 1" || no "N2 rc=$rc"
[ $bad = 0 ] && echo "PASS test_mkreq_new.sh ($MODE)" || echo "FAIL test_mkreq_new.sh ($MODE)"
exit $bad
