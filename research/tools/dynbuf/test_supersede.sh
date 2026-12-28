#!/bin/bash
# test_supersede.sh [MODE] -- constructed case for Dynamatic pass 2's rerun step (research/data/dynbuf/README_all.md):
# a DECLARED rerun request's row must REPLACE the original wave's row of the same routes file and row before pick.py, and
# any other duplicate must stop the step (audit T274 C1-11: replace only by a stated rule; identical or conflicting
# duplicates are rc != 0).
#   wave dynbuf_tw (routes_t.tsv rows 1-4): 1 OK (P 1000), 2 NO-CHECK GLS-FAILED, 3 OK (P 3000), 4 NO-CHECK GLS-FAILED
#   rerun dynbuf_twr (same routes file): 2 OK (P 2100), 3 OK (P 3100: a re-STA rerun), 4 not finished (no result.txt)
#   other wave dynbuf_tx (routes_x.tsv): 1 died at launch (no result.txt), 2 OK (kx2) -- another routes file
#   rerun dynbuf_txr (routes_x.tsv): 1 OK (kx1, P 800) -- fills the launch death (as dynbuf_f20cr for f20c 457 / 458)
#   rerun dynbuf_twr2 (routes_t.tsv): 3 OK (P 3200) -- a second rerun of row 3 (as f20clk after f20arc)
# Required of the cols / refused tables pass 2 hands to pick.py: exactly one cols row per route (k3: 3100 only, never
# also 3000), k2's figure 2100 and k2 NOT also a refusal, k4's original NO-CHECK kept as the refusal (the rerun is
# pending), kx untouched; the REQDIR order does not matter, the --rerun order does (row 3 = the later declared rerun).
# NEGs (exit 1, nothing on stdout): the same reruns NOT declared; two originals holding one row with identical results;
# the same with conflicting results; --rerun naming no REQDIR; a rerun whose result names another route than its routes
# row; a request file without RT=.
# MODE direct  : collect_cols.py straight on every results dir (README_all.md before table3 v1) -> FAILS
#      head    : HEAD's research/tools/dynbuf/supersede.py (git show HEAD:...; v1 had no --rerun) -> FAILS before v2 lands
#      patched : this checkout's supersede.py first, then collect_cols.py (default) -> must PASS
set -uo pipefail
MODE=${1:-patched}
R=$(cd "$(dirname "$0")/../../.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/test_sup.XXXXXX"); trap 'rm -rf "$T"' EXIT
CC=$R/research/tools/static/collect_cols.py SUP=$R/research/tools/dynbuf/supersede.py
[ "$MODE" = head ] && { git -C "$R" show HEAD:research/tools/dynbuf/supersede.py > "$T/supersede_head.py" || exit 1; SUP=$T/supersede_head.py; }
cd "$T" || exit 1
mkdir -p req res
for n in tw twr twr2 twbad twcopy twconf; do printf 'RT=routes_t.tsv\n' > req/dynbuf_$n.sh; done
printf 'RT=routes_x.tsv\n' > req/dynbuf_tx.sh; printf 'RT=routes_x.tsv; export X=1\n' > req/dynbuf_txr.sh; printf 'echo no routes\n' > req/dynbuf_nort.sh
{ echo "# n	kernel	seed	form	front	manifest	env"; for n in 1 2 3 4; do echo "$n	k$n	1	x2	front	-	-"; done; } > routes_t.tsv
{ echo "# n	kernel	seed	form	front	manifest	env"; for n in 1 2; do echo "$n	kx$n	1	x2	front	-	-"; done; } > routes_x.tsv
ok() {  # ok DIR KERNEL P
  mkdir -p "$1"; echo "status=OK kernel=$2 seed=1 form=x2 front=front nextpnr=e5015ac1c00ecc25 arm=a hold=PASS ctl_neg=ok ctl_flip=ok" > "$1/result.txt"
  printf 'kernel\tseed\tsta_so_crpr_u\n%s\t1\t%s\n' "$2" "$3" > "$1/cols.tsv"; }
nochk() { mkdir -p "$1"; echo "status=NO-CHECK kernel=$2 seed=1 form=x2 front=front nextpnr=e5015ac1c00ecc25 arm=a reason=GLS-FAILED" > "$1/result.txt"; }
ok res/dynbuf_tw/1 k1 1000; nochk res/dynbuf_tw/2 k2; ok res/dynbuf_tw/3 k3 3000; nochk res/dynbuf_tw/4 k4
ok res/dynbuf_twr/2 k2 2100; ok res/dynbuf_twr/3 k3 3100; mkdir -p res/dynbuf_twr/4
ok res/dynbuf_tx/2 kx2 900; mkdir -p res/dynbuf_tx/1; ok res/dynbuf_txr/1 kx1 800
ok res/dynbuf_twr2/3 k3 3200
ok res/dynbuf_twbad/2 kZZ 5
cp -r res/dynbuf_tw res/dynbuf_twcopy; ok res/dynbuf_twconf/1 k1 1500
RR=(--rerun dynbuf_twr --rerun dynbuf_txr)
if [ "$MODE" = direct ]; then
  python3 "$CC" res/dynbuf_tw res/dynbuf_twr res/dynbuf_tx res/dynbuf_txr --refused refused.tsv > cols.tsv 2> cc.err
else
  python3 "$SUP" --requests req --log sup.log res/dynbuf_tw res/dynbuf_twr res/dynbuf_tx res/dynbuf_txr "${RR[@]}" > dirs.txt 2> sup.err || echo "supersede.py exited $? ($(tail -1 sup.err))"
  python3 "$CC" $(cat dirs.txt) --refused refused.tsv > cols.tsv 2> cc.err
fi
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
n_k() { awk -F'\t' -v k="$1" 'NR > 1 && $1 == k' cols.tsv | wc -l; }
chk "one cols row per route (k3 has $(n_k k3))" '[ "$(n_k k1)" = 1 ] && [ "$(n_k k2)" = 1 ] && [ "$(n_k k3)" = 1 ] && [ "$(n_k kx2)" = 1 ] && [ "$(n_k kx1)" = 1 ]'
chk "k3 = the rerun's 3100" '[ "$(awk -F"\t" "NR > 1 && \$1 == \"k3\" {print \$3}" cols.tsv)" = 3100 ]'
chk "k2 = the rerun's 2100" '[ "$(awk -F"\t" "NR > 1 && \$1 == \"k2\" {print \$3}" cols.tsv)" = 2100 ]'
chk "k2's original NO-CHECK is no longer a refusal" '! awk -F"\t" "NR > 1 && \$1 == \"k2\"" refused.tsv | grep -q .'
chk "k4's NO-CHECK stays a refusal (rerun pending)" 'awk -F"\t" "NR > 1 && \$1 == \"k4\" && \$7 == \"NO-CHECK\"" refused.tsv | grep -q .'
if [ "$MODE" != direct ]; then
  chk "log names the 2 replacements, the fill and the pending rerun" '[ "$(grep -c " replaced by " sup.log 2>/dev/null)" = 2 ] && grep -q "row 1: .* filled by " sup.log && grep -q "row 4: rerun pending" sup.log'
  python3 "$SUP" --requests req res/dynbuf_txr res/dynbuf_twr res/dynbuf_tx res/dynbuf_tw "${RR[@]}" > dirs2.txt 2> /dev/null
  chk "REQDIR order does not matter (same dirs)" 'cmp -s dirs.txt dirs2.txt'
  python3 "$SUP" --requests req res/dynbuf_tw res/dynbuf_twr res/dynbuf_twr2 --rerun dynbuf_twr --rerun dynbuf_twr2 > ch1.txt 2> /dev/null
  python3 "$SUP" --requests req res/dynbuf_tw res/dynbuf_twr res/dynbuf_twr2 --rerun dynbuf_twr2 --rerun dynbuf_twr > ch2.txt 2> /dev/null
  chk "two reruns of row 3: the later DECLARED wins (twr2 then twr: $(grep -c . ch1.txt 2>/dev/null) / $(grep -c . ch2.txt 2>/dev/null) rows)" \
      'grep -qx "res/dynbuf_twr2/3" ch1.txt && ! grep -q "res/dynbuf_twr/3" ch1.txt && grep -qx "res/dynbuf_twr/3" ch2.txt && ! grep -q "res/dynbuf_twr2/3" ch2.txt'
  neg() {  # neg NAME PATTERN ARGS...
    local nm=$1 pat=$2; shift 2
    python3 "$SUP" --requests req "$@" > neg.out 2> neg.err; local rc=$?
    chk "NEG $nm (rc $rc, $(wc -l < neg.out) lines out: $(tail -1 neg.err | cut -c1-80))" '[ $rc = 1 ] && [ ! -s neg.out ] && grep -q "$pat" neg.err'; }
  neg "reruns not declared stop the step" "not declared reruns" res/dynbuf_tw res/dynbuf_twr res/dynbuf_tx res/dynbuf_txr
  neg "two originals, identical row 1" "identical results" res/dynbuf_tw res/dynbuf_twcopy
  neg "two originals, conflicting row 1" "results differ" res/dynbuf_tw res/dynbuf_twconf
  neg "--rerun naming no REQDIR" "names no REQDIR" res/dynbuf_tw res/dynbuf_twr --rerun dynbuf_twrr
  neg "identity: a rerun naming another route" "kZZ" res/dynbuf_tw res/dynbuf_twbad --rerun dynbuf_twbad
  mkdir -p res/dynbuf_nort/1; ok res/dynbuf_nort/1 k1 1
  neg "no RT= line refused" "no RT= line" res/dynbuf_tw res/dynbuf_nort --rerun dynbuf_nort
fi
exit $bad
