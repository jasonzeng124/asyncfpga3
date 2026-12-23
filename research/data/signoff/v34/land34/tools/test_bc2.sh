#!/bin/bash
# test_bc2.sh PATCHED_WT BASE_WT HW OUT -- test + negative controls for benchclk_v2.patch (helper benchclk, 2026-12-23)
#   PATCHED_WT  claude/research with benchclk.patch AND benchclk_v2.patch applied;  BASE_WT  with benchclk.patch only
#   HW          twoloops s1 x8's hw dir (audit T272 A1's route tl1): research/tools/suite/board_rebuild.sh
#               research/data/suite/board/u8s1/twoloops_s1.spec (sdf 74c3cb5c, trimmed fasm 1cde5295, npnr_a18 8eb763d9512916cd)
#   OUT         scratch (wiped)
# Steps and what each must show (one line per step, LAST: TEST PASS | TEST FAIL <why>):
#   1. e2e: margin_gate.sh smax on PATCHED_WT (the patched bench_gate.sh end to end): verdict PASS 11/11 at bench_sta's
#      period BP (> 12000 on this route); the split checked at BP (interior timing, half-period read = BP / 2, edge read
#      limit BP - TSU, half drive, fixed point lines) and its model's first half wait = BP / 2; all 11 BENCHRES at
#      fclk_ps=BP.  Then the whole netlist (netlist_baked.v) under gensim at BP with bench_gate's plusargs: its result
#      lines (BENCHRES, KWIN, KWTAIL) = the gate's run.log's, byte for byte.
#   2. e2e NEG: the same gate with gsplit run at 12000 (a python3 shim first on PATH sets GSPLIT_PERIOD=12000 for
#      gsplit.py only): bench_gate.sh must refuse, "GENSIM-FAILED gsplit.py: the split was not checked at the bench period".
#   3. pert2 = audit T272 A1's planted case (ICBUF ic_002679 D 2656 -> 6364: n671 settles at 12300 ps), gsplit at 12000:
#      BASE silent (no edge read line, n671 not named); PATCHED names "EDGEREAD c_000504 pin D reads n671: latest arrival
#      12300 ps" and keeps c_000504 at gate level (class edgeread); NEG (PATCHED, GSPLIT_NEG=noedge): split = BASE's byte
#      for byte, "NOT CHECKED".  GLS (gensim, 12000): whole netlist, PATCHED split, and the NEG split made by a COPY of the
#      patched gsplit.py with one test-side line that drives n672 (c_000504's Q, a model register there) out: n672's edges
#      in the PATCHED split = the whole's; in the NEG split n672's first rise is one period (12000 ps) later than the
#      whole's (the planted failure, as the audit found it).  Result lines: PATCHED = whole.
#   4. pert5 = a half drive case (ICBUF ic_085355 D 107 -> 7500: c_014857's D reads n17019, which the model drives at
#      PERIOD / 2, so it arrives at 13500 ps in the split, past the 12865 setup limit, and by 12223 in the whole netlist;
#      c_014857's Q, n17020, changes 45 times in the run), gsplit at 12000: BASE silent; PATCHED names "HALFDRIVE
#      c_014857 pin D (via n17019)"; NEG GSPLIT_NEG=noedge,nodrive: split = BASE's byte for byte.  GLS (12000): n17020
#      (gate level in every split) in the PATCHED split = the whole's; in the NEG split it differs.  Result lines:
#      PATCHED = whole.
#   5. GSPLIT_NEG=nohalf,noedge,nodrive is the pre-check split (equal to BASE with GSPLIT_NEG=nohalf), and an unknown
#      GSPLIT_NEG name refuses.
# The NEG arms are judged on the planted flop's edges, which is where the failure is: pert2's does not reach BENCHRES /
# KWIN on this route (the audit's did not either).
set -uo pipefail
P=$(cd "$1" && pwd); B=$(cd "$2" && pwd); HW=$(cd "$3" && pwd); O=$4
rm -rf "$O"; mkdir -p "$O"; O=$(cd "$O" && pwd)
K=twoloops; D=${K}_bench_gen; EXP=$P/kernels/$K/vec.exp; VEC=$P/kernels/$K/vec.hex; J=$HW/${D}_routed.json
export TMPDIR=${TMPDIR:-/tmp}
fail() { echo "TEST FAIL $*"; exit 1; }
rl() { grep '^BENCHRES\|^KWIN\|^KWTAIL' "$1"; }
L() { grep -h "$1" "$2" | head -1 | cut -c1-200; }
gate() {   # gate NAME [ENV=VAL...]: margin_gate.sh smax (PATCHED) -> O/NAME/verdict.txt, O/NAME/env
  local n=$1; shift; mkdir -p "$O/$n"
  ( cd "$P" && env "$@" GENSIM_CACHE="$O/bin" GATE_STOP_FIRST=1 GATE_TBATCH=1200000 \
      research/tools/margin/margin_gate.sh "$HW" "$K" "$VEC" "$EXP" "$O/$n" smax < /dev/null > "$O/$n/verdict.txt" 2>&1 )
}
gs() {   # gs DIR NETLIST PERIOD [TRACE_NETS FROM END]: gensim build + run with bench_gate's plusargs -> DIR/run.log, DIR/trace.txt
  local d=$1 n=$2 p=$3 tn=${4:-} tf=${5:-0} te=${6:-0} ve=
  [ "$n" = netlist_baked.v ] && ve=1
  local pa=(+FCLK_PS="$p" +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000)
  ( cd "$d" && GENSIM_VCD=$ve "$P/research/tools/eventgraph/gensim.sh" build . "$n" "$O/gcache" > build.log 2>&1 ) \
    || fail "gensim build $d: $(tail -1 "$d/build.log")"
  ( cd "$d" && GENSIM_BENCH_SRC=$P/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$P/cells/gls/ps/tb_ps.v \
      "$P/research/tools/eventgraph/gensim.sh" run . "${pa[@]}" > run.log 2> run.err ) || fail "gensim run $d: $(tail -1 "$d/run.err")"
  [ "$(grep -c '^BENCHRES' "$d/run.log")" = 11 ] || fail "$d: $(grep -c '^BENCHRES' "$d/run.log") BENCHRES lines, expected 11"
  if [ -n "$tn" ]; then
    rm -f "$d/trfifo"; mkfifo "$d/trfifo"
    awk -v L="$tn" 'BEGIN{n=split(L,a,","); for(i=1;i<=n;i++) k[a[i]]=1} ($2 in k)' < "$d/trfifo" > "$d/trace.txt" &
    local aw=$!
    ( cd "$d" && $(cat gensim.bin) -d delays.bin "${pa[@]}" -trace trfifo -trace-from "$tf" -trace-end "$te" > trace_run.log 2> trace_run.err )
    wait $aw; rm -f "$d/trfifo"
  fi
}
split() {   # split DIR GSPLIT_PY PERIOD [GSPLIT_NEG]: gsplit of DIR's env -> DIR/netlist_split.v (+ .split.txt, .class.tsv)
  ( cd "$1" && GSPLIT_PERIOD=$3 GSPLIT_NEG=${4:-} python3 "$2" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1 )
}
envcopy() {   # envcopy DIR SED: DIR = e2e's env with netlist_baked.v edited by SED (which must change exactly one line)
  mkdir -p "$1"; for f in names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$O/e2e/env/$f" "$1/$f"; done
  sed "$2" "$O/e2e/env/netlist_baked.v" > "$1/netlist_baked.v"
  [ "$(diff "$O/e2e/env/netlist_baked.v" "$1/netlist_baked.v" | grep -c '^>')" = 1 ] || fail "$1: the planted edit did not change exactly one line"
}
md5() { md5sum < "$1" | cut -c1-12; }
edge() { awk -v n="$2" -v v="$3" '$2 == n && $3 == v {print $1; exit}' "$1"; }   # edge TRACE NET VALUE: first time NET goes to VALUE

# ---- 1. e2e
gate e2e
E=$O/e2e/env; V=$(head -1 "$O/e2e/verdict.txt")
case $V in "PASS 11/11 "*) ;; *) fail "e2e verdict: $V";; esac
BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\).*/\1/p' "$E/bench_sta.txt")
[ -n "$BP" ] && [ "$BP" -gt 12000 ] || fail "e2e: bench period ${BP:-none}, expected > 12000 on this route"
S=$E/netlist_split.v.split.txt
grep -q "^interior timing (GSPLIT_PERIOD $BP)" "$S" || fail "e2e: $(L '^interior timing' "$S")"
grep -q "^half-period read (PERIOD / 2 = $((BP / 2)) ps)" "$S" || fail "e2e: $(L '^half-period read' "$S")"
grep -q "^edge read (PERIOD - TSU, PERIOD $BP)" "$S" || fail "e2e: no edge read line at $BP: $(L '^edge read' "$S")"
grep -q "^half drive " "$S" && grep -q "^fixed point: " "$S" || fail "e2e: no half drive / fixed point line"
grep -q "time gs_tprev = 0, gs_half = $((BP / 2));" "$E/netlist_split.v" || fail "e2e: the model's first half wait is not $((BP / 2))"
[ "$(grep '^BENCHRES' "$E/run.log" | grep -c " fclk_ps=$BP ")" = 11 ] || fail "e2e: not all 11 BENCHRES at fclk_ps=$BP"
mkdir -p "$O/e2e_whole"; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$E/$f" "$O/e2e_whole/$f"; done
gs "$O/e2e_whole" netlist_baked.v "$BP"
cmp -s <(rl "$E/run.log") <(rl "$O/e2e_whole/run.log") || fail "e2e: the gate's split run differs from the whole netlist at $BP"
echo "1 e2e: $V | $(L '^edge read' "$S" | cut -c1-120) | $(L '^fixed point' "$S") | whole netlist at $BP: result lines IDENTICAL ($(rl "$E/run.log" | md5sum | cut -c1-12))"

# ---- 2. e2e NEG: gsplit at another period than the bench's
PY=$(command -v python3); mkdir -p "$O/shim"
printf '#!/bin/bash\ncase "$1" in */gsplit.py) GSPLIT_PERIOD=12000 exec %s "$@";; *) exec %s "$@";; esac\n' "$PY" "$PY" > "$O/shim/python3"
chmod +x "$O/shim/python3"
gate e2eneg PATH="$O/shim:$PATH"
grep -q "^GENSIM-FAILED gsplit.py: the split was not checked at the bench period $BP ps" "$O/e2eneg/verdict.txt" \
  || fail "e2e NEG: bench_gate.sh did not refuse a split checked at 12000: $(head -1 "$O/e2eneg/verdict.txt")"
grep -q "^interior timing (GSPLIT_PERIOD 12000)" "$O/e2eneg/env/netlist_split.v.split.txt" || fail "e2e NEG: the shim did not reach gsplit.py"
echo "2 e2e NEG (gsplit at 12000, bench at $BP): $(head -1 "$O/e2eneg/verdict.txt" | cut -c1-120)"

# ---- 3. pert2: the edge read
envcopy "$O/p2/env" 's/^  ICBUF #(.D(2656)) ic_002679 (.I(n662), .O(w2679));$/  ICBUF #(.D(6364)) ic_002679 (.I(n662), .O(w2679));/'
for a in base patched neg nobs w; do mkdir -p "$O/p2/$a"; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$O/p2/env/$f" "$O/p2/$a/$f"; done; done
mkdir -p "$O/p2/obs/ps"; cp "$P/cells/gls/prims.v" "$O/p2/obs/"; cp "$P/cells/gls/ps/gsplit_lib.py" "$O/p2/obs/ps/"
sed '/^qdel = {}$/i need.add("n672")   # TEST INSTRUMENTATION (test_bc2.sh): drive the model register n672 out' \
  "$P/cells/gls/ps/gsplit.py" > "$O/p2/obs/ps/gsplit.py"
[ "$(grep -c '^need.add("n672")' "$O/p2/obs/ps/gsplit.py")" = 1 ] || fail "pert2: instrumentation not placed"
split "$O/p2/base" "$B/cells/gls/ps/gsplit.py" 12000 || fail "pert2 BASE gsplit: $(tail -1 "$O/p2/base/gsplit.log")"
split "$O/p2/patched" "$P/cells/gls/ps/gsplit.py" 12000 || fail "pert2 PATCHED gsplit: $(tail -1 "$O/p2/patched/gsplit.log")"
split "$O/p2/neg" "$P/cells/gls/ps/gsplit.py" 12000 noedge || fail "pert2 NEG gsplit: $(tail -1 "$O/p2/neg/gsplit.log")"
split "$O/p2/nobs" "$O/p2/obs/ps/gsplit.py" 12000 noedge || fail "pert2 NEG (observed) gsplit: $(tail -1 "$O/p2/nobs/gsplit.log")"
SB=$O/p2/base/netlist_split.v.split.txt; SP=$O/p2/patched/netlist_split.v.split.txt
! grep -q '^edge read\|n671' "$SB" || fail "pert2: BASE is not silent: $(L '^edge read\|n671' "$SB")"
grep -q '^  EDGEREAD c_000504 pin D reads n671: latest arrival 12300 ps (limit 11900)' "$SP" || fail "pert2: PATCHED does not name c_000504 / n671: $(L '^  EDGEREAD' "$SP")"
grep -q "^c_000504	edgeread" "$O/p2/patched/netlist_split.v.class.tsv" || fail "pert2: c_000504 not kept as edgeread"
cmp -s "$O/p2/neg/netlist_split.v" "$O/p2/base/netlist_split.v" || fail "pert2: NEG noedge split differs from BASE's"
grep -q 'GSPLIT_NEG=noedge: NOT CHECKED' "$O/p2/neg/netlist_split.v.split.txt" || fail "pert2: NEG split.txt lacks NOT CHECKED"
gs "$O/p2/w" netlist_baked.v 12000 n671,n672 1700000 2200000
gs "$O/p2/patched" netlist_split.v 12000 n671,n672 1700000 2200000
gs "$O/p2/nobs" netlist_split.v 12000 n671,n672 1700000 2200000
grep ' n672 ' "$O/p2/w/trace.txt" > "$O/p2/w672.txt"; grep ' n672 ' "$O/p2/patched/trace.txt" > "$O/p2/p672.txt"; grep ' n672 ' "$O/p2/nobs/trace.txt" > "$O/p2/n672.txt"
[ "$(wc -l < "$O/p2/w672.txt")" -ge 4 ] || fail "pert2: n672 does not toggle in the window (whole netlist)"
cmp -s "$O/p2/w672.txt" "$O/p2/p672.txt" || fail "pert2: PATCHED n672 edges differ from the whole netlist's"
W1=$(edge "$O/p2/w672.txt" n672 1); N1=$(edge "$O/p2/n672.txt" n672 1)
[ -n "$W1" ] && [ -n "$N1" ] && [ $((N1 - W1)) = 12000 ] || fail "pert2: NEG n672 first rise ${N1:-none} vs whole ${W1:-none}: not one period late"
cmp -s <(rl "$O/p2/w/run.log") <(rl "$O/p2/patched/run.log") || fail "pert2: PATCHED result lines differ from the whole netlist's"
echo "3 pert2: BASE silent; PATCHED: $(L '^  EDGEREAD c_000504' "$SP" | sed 's/^  //'); n672 rises at $W1 (whole) = PATCHED, $N1 (NEG noedge: one period late); result lines PATCHED = whole ($(rl "$O/p2/w/run.log" | md5sum | cut -c1-12)); NEG = BASE $(md5 "$O/p2/base/netlist_split.v")"

# ---- 4. pert5: the half drive
envcopy "$O/p5/env" 's/^  ICBUF #(.D(107)) ic_085355 (.I(n17019), .O(w85355));$/  ICBUF #(.D(7500)) ic_085355 (.I(n17019), .O(w85355));/'
for a in base patched neg w; do mkdir -p "$O/p5/$a"; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$O/p5/env/$f" "$O/p5/$a/$f"; done; done
split "$O/p5/base" "$B/cells/gls/ps/gsplit.py" 12000 || fail "pert5 BASE gsplit: $(tail -1 "$O/p5/base/gsplit.log")"
split "$O/p5/patched" "$P/cells/gls/ps/gsplit.py" 12000 || fail "pert5 PATCHED gsplit: $(tail -1 "$O/p5/patched/gsplit.log")"
split "$O/p5/neg" "$P/cells/gls/ps/gsplit.py" 12000 noedge,nodrive || fail "pert5 NEG gsplit: $(tail -1 "$O/p5/neg/gsplit.log")"
SB=$O/p5/base/netlist_split.v.split.txt; SP=$O/p5/patched/netlist_split.v.split.txt
! grep -q '^half drive\|HALFDRIVE' "$SB" || fail "pert5: BASE is not silent"
grep -q '^  HALFDRIVE c_014857 pin D (via n17019): split 13500..13500' "$SP" || fail "pert5: PATCHED does not name c_014857: $(L '^  HALFDRIVE' "$SP")"
cmp -s "$O/p5/neg/netlist_split.v" "$O/p5/base/netlist_split.v" || fail "pert5: NEG noedge,nodrive split differs from BASE's"
gs "$O/p5/w" netlist_baked.v 12000 n17020 0 2000000000
gs "$O/p5/patched" netlist_split.v 12000 n17020 0 2000000000
gs "$O/p5/neg" netlist_split.v 12000 n17020 0 2000000000
[ "$(wc -l < "$O/p5/w/trace.txt")" -ge 10 ] || fail "pert5: n17020 hardly toggles (whole netlist)"
cmp -s "$O/p5/w/trace.txt" "$O/p5/patched/trace.txt" || fail "pert5: PATCHED n17020 edges differ from the whole netlist's"
! cmp -s "$O/p5/w/trace.txt" "$O/p5/neg/trace.txt" || fail "pert5: NEG n17020 edges equal the whole netlist's: this case cannot show the check"
cmp -s <(rl "$O/p5/w/run.log") <(rl "$O/p5/patched/run.log") || fail "pert5: PATCHED result lines differ from the whole netlist's"
NR=$(cmp -s <(rl "$O/p5/w/run.log") <(rl "$O/p5/neg/run.log") && echo "= whole" || echo "DIFFER from the whole")
echo "4 pert5: BASE silent; PATCHED: $(L '^  HALFDRIVE' "$SP" | sed 's/^  //'); n17020: $(wc -l < "$O/p5/w/trace.txt") changes, PATCHED = whole, NEG first differs at $(diff "$O/p5/w/trace.txt" "$O/p5/neg/trace.txt" | grep -m1 '^[<>]' | cut -d' ' -f2) ps; result lines PATCHED = whole, NEG $NR"

# ---- 5. NEG names
mkdir -p "$O/n5/all" "$O/n5/basenh" "$O/n5/bad"
for a in all basenh bad; do for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -s "$O/p2/env/$f" "$O/n5/$a/$f"; done; done
split "$O/n5/all" "$P/cells/gls/ps/gsplit.py" 12000 nohalf,noedge,nodrive || fail "NEG all: $(tail -1 "$O/n5/all/gsplit.log")"
split "$O/n5/basenh" "$B/cells/gls/ps/gsplit.py" 12000 nohalf || fail "BASE nohalf: $(tail -1 "$O/n5/basenh/gsplit.log")"
cmp -s "$O/n5/all/netlist_split.v" "$O/n5/basenh/netlist_split.v" || fail "GSPLIT_NEG=nohalf,noedge,nodrive differs from BASE's nohalf split"
! split "$O/n5/bad" "$P/cells/gls/ps/gsplit.py" 12000 noedgee || fail "an unknown GSPLIT_NEG name did not refuse"
echo "5 NEG names: nohalf,noedge,nodrive = BASE nohalf ($(md5 "$O/n5/all/netlist_split.v")); unknown name: $(tail -1 "$O/n5/bad/gsplit.log")"
echo "TEST PASS"
