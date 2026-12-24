#!/bin/bash
# test_halfread.sh WT ENV ROUTED_JSON OUT VEC EXP [EXPECT]
# Test + negative control for gsplit_halfread.patch (helper tlfail 2026-12-23).
#   WT           a checkout with the patch applied (cells/gls/ps/gsplit.py, research/tools/eventgraph/gensim.sh)
#   ENV          a route's GLS env at one corner as kw_task.sh / bench_gate.sh leave it: netlist_baked.v, names.map,
#                nets.map, kwin_mon.v, ps_vec.hex, and netlist_split.v = the UNPATCHED gsplit's split of that env
#   ROUTED_JSON  nextpnr's routed json of the route (K_bench_gen_routed.json, NOT env/routed.json = fasm2net's)
#   OUT          scratch dir (wiped)
#   VEC / EXP    the kernel's vec.hex and the expected odata per batch (kernels/K/vec.exp, derived from the C)
#   EXPECT       fires | quiet: whether the check must find late half-period reads on this env
# Steps and what each must show:
#   1. patched gsplit: "half-period read" line present; fires => N > 0 late inputs and M > 0 cells moved;
#      quiet => N = 0 and netlist_split.v + class.tsv byte-identical to ENV's (a route where nothing is late is split
#      exactly as before)
#   2. NEG (GSPLIT_NEG=nohalf): the split is ENV's byte for byte, and split.txt says NOT CHECKED
#   3. GLS (gensim, the draws' simulator) of both splits; the patched split must give every batch's odata = EXP with
#      mism_st=2 (no mismatch, no hold_fallback).  fires => the NEG split must FAIL at least one batch (mism_st != 2 or
#      odata != EXP): if it does not, this env cannot show the check's effect and the test says NO-CHECK.
# Prints one line: TEST PASS | TEST FAIL <why> | TEST NO-CHECK <why>.
# benchclk v2 (2026-12-23) added gsplit's edge read and half drive checks, which run in one fixed point with this one and
# move cells on routes where nothing reads late at the half period (an interior flop reading an asynchronous source):
# ENV's split predates them, so both arms here turn them off (GSPLIT_NEG takes a comma list) and this test still tests
# the half-period read alone; the checks together are benchclk v2's test_bc2.sh.
set -uo pipefail
WT=$(cd "$1" && pwd); E=$(cd "$2" && pwd); J=$(readlink -f "$3"); O=$4; VEC=$(readlink -f "$5"); EXP=$(readlink -f "$6")
X=${7:-fires}
G=$WT/cells/gls
rm -rf "$O"; mkdir -p "$O/p" "$O/n"; O=$(cd "$O" && pwd)
fail() { echo "TEST FAIL $*"; exit 1; }
for d in p n; do for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$E/$f" "$O/$d/"; done; done
(cd "$O/p" && GSPLIT_NEG=noedge,nodrive python3 "$G/ps/gsplit.py" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1) || fail "patched gsplit raised"
(cd "$O/n" && GSPLIT_NEG=nohalf,noedge,nodrive python3 "$G/ps/gsplit.py" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1) || fail "NEG gsplit raised"
L=$(grep '^half-period read' "$O/p/netlist_split.v.split.txt") || fail "no half-period read line"
NL=$(echo "$L" | sed -n 's/.*ps): \([0-9]*\) interior.*/\1/p'); NC=$(echo "$L" | sed -n 's/.*-> \([0-9]*\) cells.*/\1/p')
echo "patched: $L"
grep -q 'NOT CHECKED' "$O/n/netlist_split.v.split.txt" || fail "NEG split.txt lacks NOT CHECKED"
cmp -s "$O/n/netlist_split.v" "$E/netlist_split.v" || fail "NEG split differs from the unpatched split"
if [ "$X" = quiet ]; then
  [ "$NL" = 0 ] && [ "$NC" = 0 ] || fail "expected quiet, got $NL late / $NC cells"
  cmp -s "$O/p/netlist_split.v" "$E/netlist_split.v" || fail "quiet env but the patched split differs"
  cmp -s "$O/p/netlist_split.v.class.tsv" "$E/netlist_split.v.class.tsv" || fail "quiet env but class.tsv differs"
else
  [ "${NL:-0}" -gt 0 ] && [ "${NC:-0}" -gt 0 ] || fail "expected the check to fire, got ${NL:-?} late / ${NC:-?} cells"
fi
run() {   # run DIR -> DIR/run.log
  (cd "$1" && TMPDIR=${TMPDIR:-/tmp} "$WT/research/tools/eventgraph/gensim.sh" build . netlist_split.v "$O/gcache" > build.log 2>&1 &&
   GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$WT/research/tools/eventgraph/gensim.sh" run . \
     +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 > run.log 2> run.err) }
verdict() {   # verdict DIR -> "PASS n/n" | "FAIL k/n"
  python3 - "$1/run.log" "$EXP" <<'PY'
import re, sys
exp = [l.split()[0].lower() for l in open(sys.argv[2]) if l.strip()]
rows = [dict(re.findall(r"(\w+)=(\S+)", l)) for l in open(sys.argv[1]) if l.startswith("BENCHRES")]
bad = [r["batch"] for r in rows if r.get("mism_st") != "2" or int(r["batch"]) >= len(exp)
       or r.get("odata", "").lower() != exp[int(r["batch"])]]
ok = len(rows) == len(exp) and not bad
print("%s %d/%d%s" % ("PASS" if ok else "FAIL", len(rows) - len(bad), len(exp), (" bad=" + ",".join(bad)) if bad else ""))
PY
}
run "$O/p" || fail "patched split: gensim did not run ($(tail -1 "$O/p/run.err" 2>/dev/null))"
VP=$(verdict "$O/p"); echo "patched GLS: $VP"
case $VP in PASS*) ;; *) fail "patched split GLS $VP";; esac
if [ "$X" = fires ]; then
  run "$O/n" || fail "NEG split: gensim did not run"
  VN=$(verdict "$O/n"); echo "NEG GLS: $VN"
  case $VN in PASS*) echo "TEST NO-CHECK the NEG split passes too: this env cannot show the check's effect"; exit 2;; esac
fi
echo "TEST PASS"
