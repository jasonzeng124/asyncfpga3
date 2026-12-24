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
# Required: kA's alt row is in cols_p1 and is kA's pick; kB's unrouted alt is listed as missing; the rerun's row is
# there once; the old set's P 1000 is not; the port-B row is in cols_pb only; pass2.txt says why dynbuf_oma is out.
# NEGs (pass2.py exit 1): a results dir with this tool set AND another; two _r1 reruns with a result for one row; an
# undeclared rerun (no RERUN header) of a row that has a result; a tree whose dynsta set no result carries.
# MODE old     : c512a2063bf's pass 2 -- collect_cols.py on dynwave README sec. 6's globs (1om* 2f2?? 3*, the rerun named,
#                4ompb) and c512a2063bf's pick.py (unrouted alts not missing) -> FAILS
#      patched : this checkout's pass2.py and pick.py -> must PASS
set -uo pipefail
MODE=${1:-patched}
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/test_p2.XXXXXX"); trap 'rm -rf "$T"' EXIT
CC=$R/research/tools/static/collect_cols.py P2=$R/research/tools/dynbuf/pass2.py PK=$R/research/tools/dynbuf/pick.py
if [ "$MODE" = old ]; then
  git -C "$R" show c512a2063bf:research/tools/dynbuf/pick.py > "$T/pick_old.py" || exit 1; PK=$T/pick_old.py
fi
cd "$T" || exit 1
D=research/data/dynbuf Q=research/cluster/requests PS=research/data/static/patches/dynsta
mkdir -p $D $Q $PS results out
echo "--- a/x"$'\n'"+++ b/x" > $PS/a.patch
PM=$(cat $PS/*.patch | md5sum | cut -c1-12)
H=$'# n\tkernel\tseed\tform\tfront\tmanifest\tenv'
printf '%s\n1\tkA\t1\tx2\tfront\t-\t-\n2\tkB\t1\tx2\tfront\t-\t-\n' "$H" > $D/routes_om.tsv
printf '%s\n1\tkA\t1\tx2\tfront_milp/front__fpga20_8\t-\t-\n' "$H" > $D/routes_f20.tsv
printf '%s\n1\tkB\t1\tx2\tfront_milp/front__fpl22_8\t-\t-\n' "$H" > $D/routes_f22.tsv
printf '%s\n1\tkA\t1\tx2\tfront_milp/front__fpga20_32\t-\t-\n2\tkB\t1\tx2\tfront_milp/front__fpl22_16\t-\t-\n' "$H" > $D/routes_alt.tsv
printf '%s\n1\tkA\t1\tx2\tfront\t-\tWRAP38_PORTB=1\n' "$H" > $D/routes_ompb.tsv
req() {  # req NAME ROUTES [RERUN]
  { echo '#!/bin/bash'; [ -n "${3:-}" ] && echo "# $1: RERUN of rows of $2"; echo "NAME=$1"; echo "RT=$D/routes_$2.tsv; export DYNSTA_ROUTES=\$PWD/\$RT"; } > $Q/$1.sh; }
req dynrj341b_1oma om; req dynrj341b_2f20a f20; req dynrj341b_2f20_r1 f20 rerun; req dynrj341b_3f22b1 f22
req dynrj341b_5alta alt; req dynrj341b_4ompb ompb; req dynbuf_oma om
echo 'echo no routes' > $Q/dynbuf_milp.sh; mkdir -p results/dynbuf_milp/1
ok() {  # ok DIR KERNEL FRONT P [PATCHES]
  mkdir -p "$1"
  echo "status=OK kernel=$2 seed=1 form=x2 front=$3 nextpnr=e5015ac1c00ecc25 arm=a hold=PASS ctl_neg=ok ctl_flip=ok sample=0 patches=${5:-$PM} rows=t" > "$1/result.txt"
  printf 'kernel\tseed\tsta_meas\tsta_so_slow\n%s\t1\t%s\t%s\n' "$2" "$4" "$4" > "$1/cols.tsv"; }
ok results/dynrj341b_1oma/1 kA front 10000; ok results/dynrj341b_1oma/2 kB front 10000
mkdir -p results/dynrj341b_2f20a/1; ok results/dynrj341b_2f20_r1/1 kA front_milp/front__fpga20_8 10000
ok results/dynrj341b_3f22b1/1 kB front_milp/front__fpl22_8 10000
ok results/dynrj341b_5alta/1 kA front_milp/front__fpga20_32 10000; mkdir -p results/dynrj341b_5alta/2
ok results/dynrj341b_4ompb/1 kA front 9000
ok results/dynbuf_oma/1 kA front 1000 0123456789ab; ok results/dynbuf_oma/2 kB front 1000 0123456789ab
P=$'kA\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th1
kA\tfront\tx2\t-\t-\tfront__fpga20_8\tfpga20_8\tfpga20\t8\tfpga20_8\t600\t1\t-\tg\trep\th2
kA\tfront\tx2\t-\t-\tfront__fpga20_32\tfpga20_32\tfpga20\t32\tfpga20_32\t500\t1\t-\tg\talt\th3
kB\tfront\tx2\t-\t-\tfront\tom\ton-merges\t-\tom\t1000\t1\t-\t-\tom\th4
kB\tfront\tx2\t-\t-\tfront__fpl22_8\tfpl22_8\tfpl22\t8\tfpl22_8\t700\t1\t-\tg\trep\th5
kB\tfront\tx2\t-\t-\tfront__fpl22_16\tfpl22_16\tfpl22\t16\tfpl22_16\t650\t1\t-\tg\talt\th6'
{ echo "# placements (fixture)"; echo "$P"; } > placements.tsv
{ echo "# arms (fixture)"; for a in kA$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'8 kA$'\t'front$'\t'x2$'\t'a$'\t'fpga20$'\t'32 \
    kB$'\t'front$'\t'x2$'\t'a$'\t'fpl22$'\t'8 kB$'\t'front$'\t'x2$'\t'a$'\t'fpl22$'\t'16; do echo "$a"$'\tok'; done; } > arms.tsv
if [ "$MODE" = old ]; then
  python3 "$CC" results/dynrj341b_1om* results/dynrj341b_2f2?? results/dynrj341b_3* results/dynrj341b_2f20_r1 \
      --refused out/refused_p1.tsv > out/cols_p1.tsv 2> out/cc.err
  python3 "$CC" results/dynrj341b_4ompb --refused out/refused_pb.tsv > out/cols_pb.tsv 2>> out/cc.err
else
  python3 "$P2" --collect "$CC" out 2> out/p2.err || echo "pass2.py exited $? ($(tail -1 out/p2.err))"
fi
python3 "$PK" pick placements.tsv out/cols_p1.tsv --refused out/refused_p1.tsv --arms arms.tsv \
    --portb-cols out/cols_pb.tsv --portb-refused out/refused_pb.tsv > out/picks.txt 2> out/decision.txt || echo "pick.py exited $?"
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
if [ "$MODE" != old ]; then
  chk "pass2.txt: dynbuf_oma left out by its tool set; dynbuf_milp (no RT=) not looked at" \
      'grep -q "^dynbuf_oma	p1	original	0123456789ab:2	left out: tool set" out/pass2.txt && ! grep -q "^dynbuf_milp" out/pass2.txt'
  neg() {  # neg NAME : pass2.py must exit 1 on the tree as changed
    if python3 "$P2" --collect "$CC" out_neg > /dev/null 2> neg.err; then echo "FAIL NEG $1: exit 0"; bad=1
    else echo "ok   NEG $1: exit 1 ($(tail -1 neg.err | cut -c1-110))"; fi; rm -rf out_neg; }
  ok results/dynrj341b_3f22b1/2 kB front 10000 0123456789ab; neg "one dir holds this tool set and another"; rm -rf results/dynrj341b_3f22b1/2
  req dynrj341b_2f20b_r1 f20 rerun; ok results/dynrj341b_2f20b_r1/1 kA front_milp/front__fpga20_8 10100
  neg "two _r1 reruns with a result for one row"; rm -rf results/dynrj341b_2f20b_r1 $Q/dynrj341b_2f20b_r1.sh
  req dynrj341b_2f20_r1 f20; neg "an undeclared rerun (no RERUN header) of a row with a result"; req dynrj341b_2f20_r1 f20 rerun
  echo "+" >> $PS/a.patch; neg "another dynsta set in the tree (no result of it: nothing to collect)"; sed -i '$d' $PS/a.patch
  python3 "$P2" --collect "$CC" out_again > /dev/null 2>&1; chk "fixture restored (same cols_p1)" 'cmp -s out/cols_p1.tsv out_again/cols_p1.tsv'
fi
[ $bad = 0 ] && echo "PASS test_pass2.sh ($MODE)" || echo "FAIL test_pass2.sh ($MODE)"
exit $bad
