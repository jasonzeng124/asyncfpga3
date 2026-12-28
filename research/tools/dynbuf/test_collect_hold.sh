#!/bin/bash
# test_collect_hold.sh -- collect_hold.py (the hold3 re-route of the 4.2 picks' held-out routes, research/data/dynhold/
# README.md; helper dynpack 2026-12-24) on a fixture: a packed hold request (PACK=2, 4 rows in 2 tasks, its rows in
# ANOTHER order than the a21 source routes file) beside the a21 source request's results.
#   H1  one row per route, each beside ITS a21 row (found through <wave>_src.tsv's src_routes / src_row and the request
#       whose RT= is that file): ka/2 FAIL->PASS so_slow_ratio 1.0000 same_fasm no; ka/3 PASS->PASS 1.0000 yes;
#       kb/2 FAIL->PASS 1.0100 no; kb/3: its only a21 result carries another dynsta set -> a21 pending, hold_ab '-'
#   H2  stderr counts: FAIL->PASS 2, PASS->PASS 1, status OK 4
#   N1  NEG hold rows r1 / r2 swapped: exit 1 (supersede.py's identity check)
#   N2  NEG r3 inside task 1's dir: exit 1 (not one of task 1's rows)
#   N3  NEG a second a21 result of the same dynsta set for ka/2 (a rerun request on the same routes file): exit 1;
#   A3  the same with --a21-from <the rerun>: exit 0, ka/2 beside the rerun's row
#   N4  NEG a hold row with no row in <wave>_src.tsv: exit 1
#   N5  NEG the a21 result at the source row names another route: exit 1
#   R   the fixture put back: H1's table again, byte for byte
set -uo pipefail
T=$(cd "$(dirname "$0")/../../.." && pwd); cd "$T" || exit 1
W=$(mktemp -d "${TMPDIR:-/tmp}/tch.XXXXXX"); RD=research/data/dynhold/zz_test_ch_$$; trap 'rm -rf "$W" "$T/$RD"' EXIT
CH=research/tools/dynbuf/collect_hold.py
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
mkdir -p "$RD" "$W/pat" "$W/srq" "$W/hrq" "$W/a21" "$W/res/dynbuf_zh/1" "$W/res/dynbuf_zh/2"
echo x > "$W/pat/a.patch"; PM=$(printf 'x\n' | md5sum | cut -c1-12)
RS=$RD/routes_src.tsv RH=$RD/routes_hold.tsv
printf '# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables\n' | tee "$RS" > "$RH"
printf '1\tka\t2\tx2\tfa\tm\t-\t-\t-\tt\n2\tka\t3\tx2\tfa\tm\t-\t-\t-\tt\n3\tkb\t2\tx2\tfb\tm\t-\t-\t-\tt\n4\tkb\t3\tx2\tfb\tm\t-\t-\t-\tt\n' >> "$RS"
printf '1\tkb\t2\tx2\tfb\tm\t-\t-\t-\tt\n2\tka\t2\tx2\tfa\tm\t-\t-\t-\tt\n3\tka\t3\tx2\tfa\tm\t-\t-\t-\tt\n4\tkb\t3\tx2\tfb\tm\t-\t-\t-\tt\n' >> "$RH"
printf 'NAME=dynbuf_zs\nRT=%s; export DYNSTA_ROUTES=$PWD/$RT\n' "$RS" > "$W/srq/dynbuf_zs.sh"
printf 'NAME=dynbuf_zo\nRT=%s/routes_other.tsv; export DYNSTA_ROUTES=$PWD/$RT\n' "$RD" > "$W/srq/dynbuf_zo.sh"
printf 'NAME=dynbuf_zh\nRT=%s; export DYNSTA_ROUTES=$PWD/$RT\nPACK=2\n' "$RH" > "$W/hrq/dynbuf_zh.sh"
res() {  # res DIR kernel seed front hold hold_ps so_slow crpr_u fasm patches [extra]
  mkdir -p "$1"; echo "status=OK kernel=$2 seed=$3 form=x2 front=$4 nextpnr=n hold=$5 hold_exact_ps=$6 sta_so_slow=$7 sta_so_crpr_u=$8 fasm_md5=$9 npsdf_md5=s${9} sample=0 patches=${10}${11:+ ${11}}" > "$1/result.txt"; }
res "$W/a21/dynbuf_zs/1" ka 2 fa FAIL -30.0 10000.0 10200.0 a1 "$PM"
res "$W/a21/dynbuf_zs/2" ka 3 fa PASS 5.0 11000.0 11100.0 a2 "$PM"
res "$W/a21/dynbuf_zs/3" kb 2 fb FAIL -50.0 12000.0 12100.0 a3 "$PM"
res "$W/a21/dynbuf_zs/4" kb 3 fb PASS 7.0 13000.0 13100.0 a4 0123456789ab
res "$W/a21/dynbuf_zo/1" ka 2 fa FAIL -30.0 9.0 9.0 zz "$PM"      # another routes file: never ka/2's a21 row
HF="hfix_before=1 hfix_after=0 hfix_detours=1"
res "$W/res/dynbuf_zh/1/r1" kb 2 fb PASS 3.0 12120.0 12221.0 c3 "$PM" "$HF"
res "$W/res/dynbuf_zh/1/r2" ka 2 fa PASS 1.0 10000.0 10200.0 c1 "$PM" "$HF"
res "$W/res/dynbuf_zh/2/r3" ka 3 fa PASS 5.0 11000.0 11100.0 a2 "$PM" "hfix_before=0 hfix_after=0 hfix_detours=0"
res "$W/res/dynbuf_zh/2/r4" kb 3 fb PASS 7.0 13000.0 13100.0 a4 "$PM" "hfix_before=0 hfix_after=0 hfix_detours=0"
S=$W/src.tsv
printf 'kernel\tseed\tform\tfront\tenv\tpick\tportb\tsrc_routes\tsrc_row\tsrc_requests\n' > "$S"
for r in "ka 2 fa 1" "ka 3 fa 2" "kb 2 fb 3" "kb 3 fb 4"; do set -- $r
  printf '%s\t%s\tx2\t%s\t-\t%s\t0\t%s\t%s\tdynbuf_zs\n' "$1" "$2" "$3" "$3" "$RS" "$4" >> "$S"; done
run() { python3 "$CH" ${A21F:+--a21-from "$A21F"} --requests "$W/hrq" --src "$S" --results "$W/a21" --src-requests "$W/srq" --patches "$W/pat" "$W/res/dynbuf_zh" > "$W/$1.tsv" 2> "$W/$1.err"; }
sel() { awk -F'\t' 'NR==1{for(i=1;i<=NF;i++)h[$i]=i; next} {print $h["kernel"]"/"$h["seed"], $h["a21_hold"]"->"$h["hold"], $h["hold_ab"], $h["so_slow_ratio"], $h["so_crpr_u_ratio"], $h["same_fasm"], $h["a21_status"], $h["hfix_before"], $h["a21_dir"]}' "$1" | sed "s|$W/||g" | tr '\n' ';'; }
run h1; r=$?
want="ka/2 FAIL->PASS FAIL->PASS 1.0000 1.0000 no OK 1 a21/dynbuf_zs/1;ka/3 PASS->PASS PASS->PASS 1.0000 1.0000 yes OK 0 a21/dynbuf_zs/2;kb/2 FAIL->PASS FAIL->PASS 1.0100 1.0100 no OK 1 a21/dynbuf_zs/3;kb/3 pending->PASS - - - - pending 0 -;"
got=$(sel "$W/h1.tsv")
[ $r = 0 ] && [ "$got" = "$want" ] && ok "H1 each row beside its a21 row: $got" || no "H1 rc=$r got '$got' want '$want' ($(cat "$W/h1.err"))"
grep -q "4 rows; FAIL->PASS 2, PASS->PASS 1, status OK 4;" "$W/h1.err" && ok "H2 counts: $(tail -1 "$W/h1.err" | cut -c1-120)" || no "H2 $(cat "$W/h1.err")"
neg() {  # neg NAME PATTERN
  run "$1"; r=$?
  [ $r = 1 ] && grep -q -- "$2" "$W/$1.err" && [ ! -s "$W/$1.tsv" ] && ok "$1 exit 1: $(grep -m1 -- "$2" "$W/$1.err" | sed "s|$W/||g" | cut -c1-150)" \
    || no "$1 rc=$r (want 1 with '$2'; $(sed "s|$W/||g" "$W/$1.err" | tr '\n' ' ' | cut -c1-200))"; }
D=$W/res/dynbuf_zh
mv "$D/1/r1" "$D/1/rx"; mv "$D/1/r2" "$D/1/r1"; mv "$D/1/rx" "$D/1/r2"
neg N1 "result names"; mv "$D/1/r1" "$D/1/rx"; mv "$D/1/r2" "$D/1/r1"; mv "$D/1/rx" "$D/1/r2"
mv "$D/2/r3" "$D/1/r3"; neg N2 "not one of packed task 1's rows"; mv "$D/1/r3" "$D/2/r3"
printf 'NAME=dynbuf_zsr\nRT=%s; export DYNSTA_ROUTES=$PWD/$RT\n' "$RS" > "$W/srq/dynbuf_zsr.sh"; res "$W/a21/dynbuf_zsr/1" ka 2 fa FAIL -29.0 10001.0 10201.0 a1r "$PM"
neg N3 "two a21 results"
A21F=dynbuf_zsr run a3; r=$?; got=$(sel "$W/a3.tsv" | cut -d';' -f1)
[ $r = 0 ] && [ "$got" = "ka/2 FAIL->PASS FAIL->PASS 0.9999 0.9999 no OK 1 a21/dynbuf_zsr/1" ] && ok "A3 --a21-from dynbuf_zsr: $got" || no "A3 rc=$r got '$got'"
rm -rf "$W/srq/dynbuf_zsr.sh" "$W/a21/dynbuf_zsr"
cp "$S" "$W/src.keep"; grep -v '^kb	2	' "$W/src.keep" > "$S"; neg N4 "is no row of"; cp "$W/src.keep" "$S"
cp "$W/a21/dynbuf_zs/2/result.txt" "$W/a2.keep"; sed -i 's/kernel=ka /kernel=kc /' "$W/a21/dynbuf_zs/2/result.txt"
neg N5 "names another route"; cp "$W/a2.keep" "$W/a21/dynbuf_zs/2/result.txt"
run r; cmp -s "$W/r.tsv" "$W/h1.tsv" && ok "R fixture put back: the table is H1's byte for byte" || no "R table differs after the NEGs"
[ $bad = 0 ] && echo "test_collect_hold.sh: PASS" || echo "test_collect_hold.sh: FAIL"
exit $bad
