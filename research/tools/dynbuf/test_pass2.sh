#!/bin/bash
# test_pass2.sh [MODE] -- constructed case for the Dynamatic pass-2 collect + pick (research/tools/dynbuf/pass2.py,
# pick.py; README_all.md "Pass 2"): the alt wave's rows are candidates like every other routed placement (PROGRAM 4.2
# "each side takes its best per kernel by its own static time"; main's decision 2026-12-24, config C), a rerun replaces
# its row, an old tool set never joins, port-B waves go to --portb-cols.
#   placements: kA on-merges (1000 cycles), rep front__fpga20_8 (600), ALT front__fpga20_32 (500);
#               kB on-merges (1000), rep front__fpl22_8 (700), ALT front__fpl22_16 (650, its alt row died at launch)
#   results (dynsta set = md5 of the fixture's one patch): dynrj341b_1oma (om rows: kA, kB, P 10000), dynrj341b_2f20a
#   (kA rep row: no result.txt), dynrj341b_2f20_r1 (its rerun, header "RERUN": P 10000), dynrj341b_3f22b1 (kB rep, P 10000),
#   dynrj341b_5alta (alt rows: kA P 10000 = the best figure 5000 ns; kB no result.txt), dynrj341b_4ompb (kA om port B,
#   P 9000), dynbuf_oma (the om rows again with ANOTHER patches= md5 and P 1000: an old tool set that would win if mixed in)
#   PORT-B PICK (pass2.py "wrapper"): kC on-merges (1000, P 12000), rep front__fpga20_4 (600: default P 10000 in
#   dynrj341b_2f20a, port-B twin P 8000 in dynbuf_pballa1 -> kC's pick is 'front__fpga20_4 portb'); kD on-merges (1000),
#   rep front__fpl22_8 (500) routed with WRAP38_PORTB=1 by its own wave (an RTL-scan port B: its DEFAULT candidate);
#   dynbuf_pickb (routes_pick.tsv): seeds 2-5 of kA's alt (env -), of kC's pick (env WRAP38_PORTB=1: P 8100 / 8200 / 8000,
#   seed 5 CONTROL-FAILED) and of kD's pick (env WRAP38_PORTB=1 as its p1 row: P 10000).
# Required: kA's alt row is in cols_p1 and is kA's pick; kB's unrouted alt is listed as missing; the rerun's row is
# there once; the old set's P 1000 is not; the port-B row is in cols_pb only; pass2.txt says why dynbuf_oma is out;
# README_all's table command: kC's pick row is '+portb' with n_pick 3, held-out 4860.0 ns, refused seed pick:s5 (its
# rows in cols_p2_pb / refused_p2_pb, none in cols_p2), kD's and kA's picks have n_pick 4 (default wrapper).
# PACKED P2 WAVE (mkreq.py --pack; helper dynpack): kE on-merges (1000, P 12000), rep front__fpga20_6 (400, P 10000);
#   dynbuf_pickpk (routes_pickpk.tsv, PACK=4): kE's seeds 2-5 in ONE task, rows in dynbuf_pickpk/1/r1 .. r4 (P 9000 .. 9300)
#   -> table: kE n_pick 4, held-out 3660.0 ns; NEG: r2 / r3 swapped -> pass2.py exit 1 (supersede.py's identity check).
# NEGs (pass2.py exit 1): a results dir with this tool set AND another; two _r1 reruns with a result for one row; an
# undeclared rerun (no RERUN header) of a row that has a result; a tree whose dynsta set no result carries; a pick-wave
# row whose env is neither its placement's p1 env nor that with WRAP38_PORTB=1; a pick-wave row with no p1 row.
# MODE old     : c512a2063bf's pass 2 -- collect_cols.py on dynwave README sec. 6's globs (1om* 2f2?? 3*, the rerun named,
#                4ompb, pick?) and c512a2063bf's pick.py (unrouted alts not missing) -> FAILS
#      before  : 117a00ff655's pass2.py (+ its supersede.py) and its README_all table command (cols_p2 / refused_p2 only:
#                the port-B pick's held-out rows land on its default candidate) -> FAILS
#      head    : HEAD's pass2.py + supersede.py (git show HEAD:...) -> FAILS the packed-swap NEG until the packed mapping lands
#      patched : this checkout's pass2.py and pick.py, README_all's table command -> must PASS
set -uo pipefail
MODE=${1:-patched}
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/test_p2.XXXXXX"); trap 'rm -rf "$T"' EXIT
CC=$R/research/tools/static/collect_cols.py P2=$R/research/tools/dynbuf/pass2.py PK=$R/research/tools/dynbuf/pick.py
if [ "$MODE" = old ]; then
  git -C "$R" show c512a2063bf:research/tools/dynbuf/pick.py > "$T/pick_old.py" || exit 1; PK=$T/pick_old.py
elif [ "$MODE" = head ]; then   # HEAD's pass2.py + supersede.py (before the packed mapping lands, it FAILS the packed NEG)
  mkdir -p "$T/head"; for f in pass2.py supersede.py; do
    git -C "$R" show HEAD:research/tools/dynbuf/$f > "$T/head/$f" || exit 1; done; P2=$T/head/pass2.py
elif [ "$MODE" = before ]; then
  mkdir -p "$T/before"; for f in pass2.py supersede.py; do
    git -C "$R" show 117a00ff655:research/tools/dynbuf/$f > "$T/before/$f" || exit 1; done; P2=$T/before/pass2.py
fi
cd "$T" || exit 1
D=research/data/dynbuf Q=research/cluster/requests PS=research/data/static/patches/dynsta
mkdir -p $D $Q $PS results out
echo "--- a/x"$'\n'"+++ b/x" > $PS/a.patch
PM=$(cat $PS/*.patch | md5sum | cut -c1-12)
H=$'# n\tkernel\tseed\tform\tfront\tmanifest\tenv'
printf '%s\n1\tkA\t1\tx2\tfront\t-\t-\n2\tkB\t1\tx2\tfront\t-\t-\n3\tkC\t1\tx2\tfront\t-\t-\n4\tkD\t1\tx2\tfront\t-\t-\n5\tkE\t1\tx2\tfront\t-\t-\n' "$H" > $D/routes_om.tsv
printf '%s\n1\tkA\t1\tx2\tfront_milp/front__fpga20_8\t-\t-\n2\tkC\t1\tx2\tfront_milp/front__fpga20_4\t-\t-\n3\tkE\t1\tx2\tfront_milp/front__fpga20_6\t-\t-\n' "$H" > $D/routes_f20.tsv
{ echo "$H"; for s in 2 3 4 5; do printf '%s\tkE\t%s\tx2\tfront_milp/front__fpga20_6\t-\t-\n' $((s - 1)) $s; done; } > $D/routes_pickpk.tsv
printf '%s\n1\tkB\t1\tx2\tfront_milp/front__fpl22_8\t-\t-\n2\tkD\t1\tx2\tfront_milp/front__fpl22_8\t-\tWRAP38_PORTB=1\n' "$H" > $D/routes_f22.tsv
printf '%s\n1\tkC\t1\tx2\tfront_milp/front__fpga20_4\t-\tWRAP38_PORTB=1\n' "$H" > $D/routes_pball.tsv
{ echo "$H"; n=0; for kfe in "kA front_milp/front__fpga20_32 -" "kC front_milp/front__fpga20_4 WRAP38_PORTB=1" \
    "kD front_milp/front__fpl22_8 WRAP38_PORTB=1"; do set -- $kfe; for s in 2 3 4 5; do n=$((n + 1));
    printf '%s\t%s\t%s\tx2\t%s\t-\t%s\n' $n $1 $s $2 $3; done; done; } > $D/routes_pick.tsv
printf '%s\n1\tkA\t1\tx2\tfront_milp/front__fpga20_32\t-\t-\n2\tkB\t1\tx2\tfront_milp/front__fpl22_16\t-\t-\n' "$H" > $D/routes_alt.tsv
printf '%s\n1\tkA\t1\tx2\tfront\t-\tWRAP38_PORTB=1\n' "$H" > $D/routes_ompb.tsv
req() {  # req NAME ROUTES [RERUN]
  { echo '#!/bin/bash'; [ -n "${3:-}" ] && echo "# $1: RERUN of rows of $2"; echo "NAME=$1"; echo "RT=$D/routes_$2.tsv; export DYNSTA_ROUTES=\$PWD/\$RT"; } > $Q/$1.sh; }
req dynrj341b_1oma om; req dynrj341b_2f20a f20; req dynrj341b_2f20_r1 f20 rerun; req dynrj341b_3f22b1 f22
req dynrj341b_5alta alt; req dynrj341b_4ompb ompb; req dynbuf_oma om; req dynbuf_pballa1 pball; req dynbuf_pickb pick
req dynbuf_pickpk pickpk; echo "PACK=4" >> $Q/dynbuf_pickpk.sh
echo 'echo no routes' > $Q/dynbuf_milp.sh; mkdir -p results/dynbuf_milp/1
ok() {  # ok DIR KERNEL FRONT P [PATCHES [SEED]]
  mkdir -p "$1"
  echo "status=OK kernel=$2 seed=${6:-1} form=x2 front=$3 nextpnr=e5015ac1c00ecc25 arm=a hold=PASS ctl_neg=ok ctl_flip=ok sample=0 patches=${5:-$PM} rows=t" > "$1/result.txt"
  printf 'kernel\tseed\tsta_meas\tsta_so_slow\tsta_so_crpr_u\n%s\t%s\t%s\t%s\t%s\n' "$2" "${6:-1}" "$4" "$4" "$4" > "$1/cols.tsv"; }
ok results/dynrj341b_1oma/1 kA front 10000; ok results/dynrj341b_1oma/2 kB front 10000
mkdir -p results/dynrj341b_2f20a/1; ok results/dynrj341b_2f20_r1/1 kA front_milp/front__fpga20_8 10000
ok results/dynrj341b_3f22b1/1 kB front_milp/front__fpl22_8 10000
ok results/dynrj341b_5alta/1 kA front_milp/front__fpga20_32 10000; mkdir -p results/dynrj341b_5alta/2
ok results/dynrj341b_4ompb/1 kA front 9000
ok results/dynbuf_oma/1 kA front 1000 0123456789ab; ok results/dynbuf_oma/2 kB front 1000 0123456789ab
ok results/dynrj341b_1oma/3 kC front 12000; ok results/dynrj341b_1oma/4 kD front 10000
ok results/dynrj341b_2f20a/2 kC front_milp/front__fpga20_4 10000; ok results/dynrj341b_3f22b1/2 kD front_milp/front__fpl22_8 10000
ok results/dynbuf_pballa1/1 kC front_milp/front__fpga20_4 8000
ok results/dynrj341b_1oma/5 kE front 12000; ok results/dynrj341b_2f20a/3 kE front_milp/front__fpga20_6 10000
for s in 2 3 4 5; do ok results/dynbuf_pickpk/1/r$((s - 1)) kE front_milp/front__fpga20_6 $((8800 + 100 * s)) "" $s; done
for s in 2 3 4 5; do ok results/dynbuf_pickb/$((s - 1)) kA front_milp/front__fpga20_32 10000 "" $s
  ok results/dynbuf_pickb/$((s + 7)) kD front_milp/front__fpl22_8 10000 "" $s; done
ok results/dynbuf_pickb/5 kC front_milp/front__fpga20_4 8100 "" 2; ok results/dynbuf_pickb/6 kC front_milp/front__fpga20_4 8200 "" 3
ok results/dynbuf_pickb/7 kC front_milp/front__fpga20_4 8000 "" 4; mkdir -p results/dynbuf_pickb/8
echo "status=CONTROL-FAILED kernel=kC seed=5 form=x2 front=front_milp/front__fpga20_4 nextpnr=e5015ac1c00ecc25 arm=a ctl_neg=BAD(passed_at_P/2) ctl_flip=ok sample=0 patches=$PM rows=t" > results/dynbuf_pickb/8/result.txt
P=$'kA\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th1
kA\tfront\tx2\t-\t-\tfront__fpga20_8\tfpga20_8\tfpga20\t8\tfpga20_8\t600\t1\t-\tg\trep\th2
kA\tfront\tx2\t-\t-\tfront__fpga20_32\tfpga20_32\tfpga20\t32\tfpga20_32\t500\t1\t-\tg\talt\th3
kB\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th4
kB\tfront\tx2\t-\t-\tfront__fpl22_8\tfpl22_8\tfpl22\t8\tfpl22_8\t700\t1\t-\tg\trep\th5
kB\tfront\tx2\t-\t-\tfront__fpl22_16\tfpl22_16\tfpl22\t16\tfpl22_16\t650\t1\t-\tg\talt\th6
kC\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th7
kC\tfront\tx2\t-\t-\tfront__fpga20_4\tfpga20_4\tfpga20\t4\tfpga20_4\t600\t1\t-\tg\trep\th8
kD\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th9
kD\tfront\tx2\t-\t-\tfront__fpl22_8\tfpl22_8\tfpl22\t8\tfpl22_8\t500\t1\t-\tg\trep\th10
kE\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th11
kE\tfront\tx2\t-\t-\tfront__fpga20_6\tfpga20_6\tfpga20\t6\tfpga20_6\t400\t1\t-\tg\trep\th12'
{ echo "# placements (fixture)"; echo "$P"; } > placements.tsv
{ echo "# arms (fixture)"; for a in kA$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'8 kA$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'32 \
    kB$'\t'front$'\t'x2$'\t'a$'\t'fpl22$'\t'8 kB$'\t'front$'\t'x2$'\t'a$'\t'fpl22$'\t'16 kC$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'4 \
    kD$'\t'front$'\t'x2$'\t'a$'\t'fpl22$'\t'8 kE$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'6; do echo "$a"$'\tok'; done; } > arms.tsv
if [ "$MODE" = old ]; then
  python3 "$CC" results/dynrj341b_1om* results/dynrj341b_2f2?? results/dynrj341b_3* results/dynrj341b_2f20_r1 \
      --refused out/refused_p1.tsv > out/cols_p1.tsv 2> out/cc.err
  python3 "$CC" results/dynrj341b_4ompb --refused out/refused_pb.tsv > out/cols_pb.tsv 2>> out/cc.err
  python3 "$CC" results/dynbuf_pick? --refused out/refused_p2.tsv > out/cols_p2.tsv 2>> out/cc.err
else
  python3 "$P2" --collect "$CC" out 2> out/p2.err || echo "pass2.py exited $? ($(tail -1 out/p2.err))"
fi
python3 "$PK" pick placements.tsv out/cols_p1.tsv --refused out/refused_p1.tsv --arms arms.tsv \
    --portb-cols out/cols_pb.tsv --portb-refused out/refused_pb.tsv > out/picks.txt 2> out/decision.txt || echo "pick.py exited $?"
# README_all's table command (patched: + cols_p2_pb / refused_p2_pb; old / before: their README's, cols_p2 / refused_p2 only)
TPB=(); { [ "$MODE" = patched ] || [ "$MODE" = head ]; } && TPB=(--portb-cols out/cols_p2_pb.tsv --portb-refused out/refused_p2_pb.tsv)
python3 "$PK" table placements.tsv out/cols_p1.tsv out/cols_p2.tsv --refused out/refused_p1.tsv --refused out/refused_p2.tsv \
    --arms arms.tsv --portb-cols out/cols_pb.tsv --portb-refused out/refused_pb.tsv "${TPB[@]}" > out/table.tsv 2> out/table.err \
    || echo "pick.py table exited $?"
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
row() { awk -F'\t' -v k="$2" -v f="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i; next} $1 == k && $h["front"] == f {print $h["sta_so_slow"]}' "out/$1"; }
chk "kA's alt row (front__fpga20_32) is a cols_p1 row" '[ "$(row cols_p1.tsv kA front_milp/front__fpga20_32)" = 10000 ]'
chk "kA's pick is its alt placement (5000 ns < rep 6000 < om port B 9000)" 'grep -qx "kA front__fpga20_32" out/picks.txt'
chk "kB's unrouted alt is listed as missing" 'grep "^kB: " out/decision.txt | grep -q "missing 1 (front_milp/front__fpl22_16)"'
chk "kB's pick is its rep" 'grep -qx "kB front__fpl22_8" out/picks.txt'
chk "the rerun's kA rep row is there once" '[ "$(row cols_p1.tsv kA front_milp/front__fpga20_8)" = 10000 ]'
chk "the old tool set's rows (P 1000) are not" '! awk -F"\t" "NR > 1" out/cols_p1.tsv | grep -q "	1000	"'
chk "the port-B row is in cols_pb, not in cols_p1" '[ "$(row cols_pb.tsv kA front)" = 9000 ] && [ "$(row cols_p1.tsv kA front)" = 10000 ]'
tbl() { awk -F'\t' -v k="$1" '$1 == k && $16 == "pick" {print $2, $8, $10, $19}' out/table.tsv; }
chk "kC's pick is its port-B twin (picks.txt: kC front__fpga20_4 portb)" 'grep -qx "kC front__fpga20_4 portb" out/picks.txt'
chk "table: kC's port-B pick has its held-out seeds: n_pick 3, 4860.0 ns, refused pick:s5" \
    '[ "$(tbl kC)" = "front_milp/front__fpga20_4+portb 3 4860.0 pick:s5" ]'
chk "kC's held-out rows are port-B rows: none in cols_p2, 3 in cols_p2_pb, seed 5 in refused_p2_pb" \
    '! grep -q "^kC	" out/cols_p2.tsv && [ "$(grep -c "^kC	" out/cols_p2_pb.tsv 2> /dev/null)" = 3 ] && grep -q "^kC	5	.*CONTROL-FAILED" out/refused_p2_pb.tsv'
chk "table: kD (port B forced on its own wave: the default candidate) n_pick 4, 5000.0 ns" '[ "$(tbl kD)" = "front_milp/front__fpl22_8 4 5000.0 -" ]'
chk "table: kA's alt pick n_pick 4, 5000.0 ns" '[ "$(tbl kA)" = "front_milp/front__fpga20_32 4 5000.0 -" ]'
chk "table: kE's held-out seeds from a PACKED p2 request (dynbuf_pickpk/1/r1 .. r4): n_pick 4, 3660.0 ns" \
    '[ "$(tbl kE)" = "front_milp/front__fpga20_6 4 3660.0 -" ] && [ "$(grep -c "^kE	" out/cols_p2.tsv 2> /dev/null)" = 4 ]'
if [ "$MODE" != old ]; then
  chk "pass2.txt: dynbuf_oma left out by its tool set; dynbuf_milp (no RT=) not looked at" \
      'grep -q "^dynbuf_oma	p1	original	0123456789ab:2	left out: tool set" out/pass2.txt && ! grep -q "^dynbuf_milp" out/pass2.txt'
  neg() {  # neg NAME : pass2.py must exit 1 on the tree as changed
    if python3 "$P2" --collect "$CC" out_neg > /dev/null 2> neg.err; then echo "FAIL NEG $1: exit 0"; bad=1
    else echo "ok   NEG $1: exit 1 ($(tail -1 neg.err | cut -c1-110))"; fi; rm -rf out_neg; }
  ok results/dynrj341b_3f22b1/9 kB front 10000 0123456789ab; neg "one dir holds this tool set and another"; rm -rf results/dynrj341b_3f22b1/9
  req dynrj341b_2f20b_r1 f20 rerun; ok results/dynrj341b_2f20b_r1/1 kA front_milp/front__fpga20_8 10100
  neg "two _r1 reruns with a result for one row"; rm -rf results/dynrj341b_2f20b_r1 $Q/dynrj341b_2f20b_r1.sh
  req dynrj341b_2f20_r1 f20; neg "an undeclared rerun (no RERUN header) of a row with a result"; req dynrj341b_2f20_r1 f20 rerun
  echo "+" >> $PS/a.patch; neg "another dynsta set in the tree (no result of it: nothing to collect)"; sed -i '$d' $PS/a.patch
  cp $D/routes_pick.tsv rp.keep; sed -i '2s/\t-$/\tVAL/' $D/routes_pick.tsv
  neg "a pick-wave row whose env is neither its p1 env nor that with WRAP38_PORTB=1"; cp rp.keep $D/routes_pick.tsv
  printf '13\tkA\t2\tx2\tfront_milp/front__fpga20_64\t-\t-\n' >> $D/routes_pick.tsv; ok results/dynbuf_pickb/13 kA front_milp/front__fpga20_64 9000 "" 2
  neg "a pick-wave row of a placement with no p1 row"; cp rp.keep $D/routes_pick.tsv; rm -rf results/dynbuf_pickb/13
  PK1=results/dynbuf_pickpk/1; mv $PK1/r2 $PK1/rx; mv $PK1/r3 $PK1/r2; mv $PK1/rx $PK1/r3
  neg "a packed task's rows r2 / r3 swapped (the mapping is checked, not assumed)"; mv $PK1/r2 $PK1/rx; mv $PK1/r3 $PK1/r2; mv $PK1/rx $PK1/r3
  python3 "$P2" --collect "$CC" out_again > /dev/null 2>&1; chk "fixture restored (same cols_p1, cols_p2)" 'cmp -s out/cols_p1.tsv out_again/cols_p1.tsv && cmp -s out/cols_p2.tsv out_again/cols_p2.tsv'
fi
[ $bad = 0 ] && echo "PASS test_pass2.sh ($MODE)" || echo "FAIL test_pass2.sh ($MODE)"
exit $bad
