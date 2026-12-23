#!/usr/bin/env bash
# suite_one.sh KERNEL SEED [NDRAWS] [MAXIT] -- one kernel of the compiler suite through the automatic path, one placer
# seed (PROGRAM "A benchmark suite for the compiler", owner 2026-11-17).  Nothing here is set for a kernel by name except
# where its verification data lives (vectors, oracle), which is per kernel by nature.
#   1. research/tools/auto/auto_size.sh: BDC_AUTO=1, sizes from the one rule (corner_audit CA_SIZERULE=1) on the route
#      as built, re-route and ratchet until the rule is clean on its own route or MAXIT routes were built.  The static
#      rule is a tool here, not a gate (PROGRAM "The board decides"): a NOT CLEAN loop still goes to the draws.
#   2. the bits: fasm_equiv EQUIVALENT and ffmux_scan clean, else the route is not a board route (reported, not judged).
#   3. NDRAWS draws of the delay model (bench_gate.sh draw:K, K = 10000 + 100 * SEED + j: a different model point on
#      every route), the kernel's vectors, expected values compiled from the C at run time (never recorded from a run).
#   3b. on a PASS, the two controls of research/tools/ctl/route_ctl.sh (every line at 1 element must FAIL; one flipped
#      expected word must fail exactly its call): either BAD = status CONTROL-FAILED (PROGRAM 4.3, 23:16 item 4).
#   4. metrics: P (timed event graph on the period vector), latency per call (BENCHRES, host cycles of 12 ns), kernel
#      LUTs (SLICE_LUTX cells under the DUT in the routed JSON).
# Writes $RUNS/suite/KERNEL_SEED/{result.txt, draws.txt, exp.txt}; prints the result line.
set -uo pipefail
K=$1; S=$2; ND=${3:-4}; MAXIT=${4:-4}
export PNR_TIMEOUT=${PNR_TIMEOUT:-3600}   # build_bench.sh's per-seed limit (default 420 s): a loaded machine passed it
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=${RUNS:-/home/user/runs}; export RUNS
# SUITE_TAG=T (opt-in; unset, the names below are the ones they were): the loop's routes are T_K_S_<it> instead of
# su_K_S_<it> and the results go to $RUNS/suite/K_S_T, so a variant of the flow (e.g. BDC_MEM_FASTFALL=1 in the
# environment, which every bdc call here and in the builds reads) is judged beside the default on the same draws.
O=$RUNS/suite/${K}_$S${SUITE_TAG:+_$SUITE_TAG}; mkdir -p "$O"; : > "$O/draws.txt"; rm -f "$O/ctl.txt" "$O/ctl_stamps.tsv"; CTL=""
D=${K}_bench_gen
# verification data: the six original kernels use their gate vectors and oracles (with the bench's input masks);
# every other kernel reads kernels/K/vec.hex (Dynamatic's tests, which have no kernels/ directory -- one would shadow
# the test in bdc/frontend.sh: research/data/suite/vec/K.hex) and the generic oracle research/tools/suite/oracle.sh
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex; PV=research/data/fifteen/vec_xorshift.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  collatz) V=research/data/eventgraph/gate/col18.hex; PV=research/data/fifteen/vec_collatz.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; PV=research/data/fifteen/vec_c64_871.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; PV=research/data/fifteen/vec_ipow.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  # gcd / isprime: one long vector for P (their cost vectors run for hours in the decoded-netlist simulation); gcd's
  # draws on gcd8 (gcd18's edges and its longest pair; farm gcddraw1 timed out on 42 of 64 tasks with gcd18)
  isprime) V=research/data/alltable/isp17.hex; PV=research/data/suite/vec/isprime_period.hex; OR="research/tools/fifteen/kernel_oracle.sh isprime";;
  gcd) V=research/data/suite/vec/gcd8.hex; PV=research/data/suite/vec/gcd_period.hex; OR="research/data/gcd_draws/gcd_oracle.sh";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex
     PV=kernels/$K/period.hex; [ -f "$R/$PV" ] || PV=research/data/suite/vec/${K}_period.hex; [ -f "$R/$PV" ] || PV=$V
     OR="research/tools/suite/oracle.sh $K";;
esac
# a v2 vector file (arrays; research/data/suite/bench/README.md) takes the memory oracle and the arrays' read-back
MEMV=0; head -1 "$R/$V" 2>/dev/null | grep -q '^// benchvec' && MEMV=1
# Every result line ends with the simulator stamp "sim=... shadow=..." (owner 2026-12-22 22:12 UTC: "Stamp every result
# with the simulator that made it"; research/tools/eventgraph/simagg.sh over the draws' stamps, "sim=none shadow=-" before
# any draw ran). Each draw line in draws.txt / draw_K.txt ends " || sim=<SIM> shadow=<SHADOW>" (bench_gate.sh's
# WORK/COL.simstamp.txt; a memo draw keeps the stamp of the run it was made by); a draw whose standing shadow check
# differed has its evidence copied to $O/shadow_draw_K/.
fin() { echo "$K $S $*${KWT:+ $KWT}${CTL:+ $CTL} $(simsum)" | tee "$O/result.txt"; exit 0; }   # KWT: the kernel window's kwin= kwtail=; CTL: the controls (set below)
# the controls' runs (research/tools/ctl/route_ctl.sh's ctl_stamps.tsv) are stamped like the draws
simsum() { { awk '{n = index($0, " || sim="); if (n) print "draw_" $2 "\t" substr($0, n + 4)}' "$O/draws.txt" 2>/dev/null
  cat "$O/ctl_stamps.tsv" 2>/dev/null; } | "$R/research/tools/eventgraph/simagg.sh"; }
simline() { local f d; f=$(ls -t "$1"/*.simstamp.txt 2>/dev/null | head -1); [ -n "$f" ] || { echo " || sim=none shadow=-"; return 0; }
  echo " || $(head -1 "$f")"; d=${f%.simstamp.txt}.shadow; [ -d "$d" ] && { rm -rf "$O/shadow_draw_$2"; cp -r "$d" "$O/shadow_draw_$2"; }; return 0; }
# compiles at all? (the frontend fixture, then bdc with BDC_AUTO=1, as cells/hw/build_bench.sh runs them; a kernel the
# compiler refuses stays in the suite with the reason)
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
[ -f "$FX" ] || fin "status=DOES-NOT-COMPILE (frontend: no handshake fixture)"
# AUTO_PROVED_RW=1 (opt-in, 2026-11-20; research/data/autorw/): formal's proved loop-test passes on this kernel's
# handshake MLIR (FORMAL_DIR/formal/tools-A/rewrite/auto_rewrites.sh: plain_pass, then eq2_pass), matched by structure
# (no kernel names, no hashes), each kept only when Lean proves the rewritten graph equal to its input (token level,
# every schedule).  FORMAL_DIR = a claude/formal checkout whose modules Formal.Rewrite.PlainPass, .Steps.ScriptSound and
# .Rename are built (lake build), Lean on PATH (default $HOME/.elan/bin).  The import runs with BDC_RING_FUSE=0: the
# proof is about the graph before ring fusion, which bdc applies to the emitted graph afterwards (formal's passes
# refuse the fused import: "0 matches of the pattern").  Where a pass proves, every build of the loop reads the
# rewritten MLIR (lane2.sh MLIR_OVERRIDE) and the result line says rw=<passes>; elsewhere rw=none and the build is as
# before.  Unset: nothing here runs and the line is unchanged.
RW=""
if [ "${AUTO_PROVED_RW:-0}" = 1 ]; then
  FD=${FORMAL_DIR:?AUTO_PROVED_RW=1 needs FORMAL_DIR}
  mkdir -p "$R/build/autorw"; RWF=build/autorw/$K.mlir; rm -f "$R/$RWF"
  ( PATH=${LEAN_BIN:-$HOME/.elan/bin}:$PATH BDC_AUTO=1 BDC_RING_FUSE=0 \
      bash "$FD/formal/tools-A/rewrite/auto_rewrites.sh" "$FX" "$R/$RWF" --bdc "$R/bdc" ) > "$O/autorw.log" 2>&1
  pv=$(grep -oE '^(plain_pass|eq2_pass): PROVED' "$O/autorw.log" | cut -d: -f1 | paste -sd+)
  if [ -n "$pv" ] && [ -s "$R/$RWF" ] && ! cmp -s "$FX" "$R/$RWF"; then
    export MLIR_OVERRIDE=$RWF; FX=$R/$RWF; RW=" rw=$pv"
  else
    RW=" rw=none"
  fi
fi
# AUTO_PROVED_RW=cache (opt-in): the same passes, memoized -- research/data/autorw/cache.tsv holds what
# auto_rewrites.sh produced on EVERY default fixture at one formal commit (the census: its Lean proofs, or "none"),
# keyed by the input MLIR's md5.  For hosts without formal's Lean build (the farm's tasks).  A fixture the memo does not
# know stops the flow (run the pass, AUTO_PROVED_RW=1); a memo file whose md5 differs from the table stops it too.
# AUTO_PROVED_RW_CACHE=FILE (opt-in, 2026-11-20; unset: research/data/autorw/cache.tsv, as before): another memo of the
# same kind, e.g. cache_v11.tsv (the same rows plus formal A34's translation-validated plain move where the passes
# matched nothing).
if [ "${AUTO_PROVED_RW:-0}" = cache ]; then
  im=$(md5sum < "$FX" | cut -c1-32)
  row=$(awk -F'\t' -v m="$im" '$1 == m' "$R/${AUTO_PROVED_RW_CACHE:-research/data/autorw/cache.tsv}" | head -1)
  [ -n "$row" ] || fin "status=FLOW-FAILED (AUTO_PROVED_RW=cache: no memo for fixture md5 $im; run the pass, AUTO_PROVED_RW=1)"
  IFS=$'\t' read -r _ _ pv of om fc <<< "$row"
  if [ "$pv" != none ]; then
    [ "$(md5sum < "$R/$of" | cut -c1-32)" = "$om" ] || fin "status=FLOW-FAILED (AUTO_PROVED_RW=cache: $of is not the memo's $om)"
    export MLIR_OVERRIDE=$of; FX=$R/$of; RW=" rw=$pv(memo@$fc)"
  else
    RW=" rw=none(memo@$fc)"
  fi
fi
CE=$O/compile; mkdir -p "$CE"
python3 "$R/bdc/auto.py" "$FX" "$CE/auto.mlir" > "$CE/log" 2>&1 && BDC_AUTO=1 python3 "$R/bdc/emit.py" "$CE/auto.mlir" --no-top \
  -o "$CE/kernel.v" >> "$CE/log" 2>&1 || fin "status=DOES-NOT-COMPILE (bdc: $(grep -E 'Error' "$CE/log" | tail -1 | cut -c1-140))"
[ -f "$R/$V" ] || fin "status=NO-VECTORS ($V)"
# SUITE_NRUNS_NONDEGEN=1 (opt-in, 2026-11-30; audit T243): a memory kernel whose arrays, after GATE_NRUNS transactions
# per call, are the host's fill again although one transaction changes them (an involution: image_resize's
# a = c - a) cannot show a lost store at that count. The memory oracle is run at 0 (the fill), 1 and GATE_NRUNS
# transactions; while some call is degenerate that way, the count goes up by one (to at most 5), for the oracle and
# the gate alike (GATE_NRUNS is exported). Nothing names a kernel. Unset: the count is GATE_NRUNS (default 2) as before.
if [ "$MEMV" = 1 ] && [ "${SUITE_NRUNS_NONDEGEN:-0}" = 1 ]; then
  NR=${GATE_NRUNS:-2}
  for r in 0 1; do ( cd "$R" && ORACLE_RUNS=$r ORACLE_MEMOUT="$O/memexp_r$r.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > /dev/null 2> "$O/oracle.err" || fin "status=NO-ORACLE ($(head -1 "$O/oracle.err"))"; done
  while :; do
    ( cd "$R" && ORACLE_RUNS=$NR ORACLE_MEMOUT="$O/memexp_r$NR.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
      > /dev/null 2> "$O/oracle.err" || fin "status=NO-ORACLE ($(head -1 "$O/oracle.err"))"
    python3 - "$O/memexp_r0.txt" "$O/memexp_r1.txt" "$O/memexp_r$NR.txt" <<'PYD' && break
import sys
def calls(p):
    c = {}
    for l in open(p):
        w = l.split()
        if w: c.setdefault(w[0], []).append(l.strip())
    return c
f, a, b = (calls(p) for p in sys.argv[1:4])
sys.exit(1 if any(a.get(k) != f[k] and b.get(k) == f[k] for k in f) else 0)
PYD
    [ "$NR" -ge 5 ] && fin "status=NO-ORACLE (every count up to 5 returns some call's fill)"
    NR=$((NR + 1))
  done
  [ "$NR" != "${GATE_NRUNS:-2}" ] && echo "nondegen: GATE_NRUNS ${GATE_NRUNS:-2} -> $NR (some call's arrays at ${GATE_NRUNS:-2} are its fill)" >> "$O/oracle.note"
  export GATE_NRUNS=$NR
fi
if [ "$MEMV" = 1 ]; then
  ( cd "$R" && ORACLE_RUNS=${GATE_NRUNS:-2} ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" \
    || fin "status=NO-ORACLE ($(head -1 "$O/oracle.err"))"
  export GATE_MEMEXP="$O/memexp.txt"   # bench_gate.sh: every array read back after each call must equal the C's
  # 2026-12-08 (farm xblock_neg, au_it): a call whose return differs between the bench's runs (it reads a word an
  # earlier run of the same call wrote) fails bench_gate.sh's repeatability latch on a RIGHT route. Refused before the
  # route is built (research/tools/suite/runstable.sh). Unchanged: every suite memory file at 2..5 runs, and bicg at
  # memorder_cov's GATE_NRUNS=1 (research/data/memorder/xblock/runstable.txt).
  "$R/research/tools/suite/runstable.sh" "$K" "$V" "${GATE_NRUNS:-2}" > "$O/runstable.txt" 2>&1 \
    || fin "status=NO-ORACLE ($(head -1 "$O/runstable.txt" | cut -c1-160))"
else
  ( cd "$R" && $OR < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" || fin "status=NO-ORACLE ($(head -1 "$O/oracle.err"))"
  [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ] || fin "status=NO-ORACLE (line count)"
fi
N=${SUITE_TAG:-su}_${K}_$S
# SUITE_SKIP_AUTO=1 (opt-in): the sizing loop already ran elsewhere -- a farm task's auto/ files copied to $RUNS/auto/N
# (result.txt names the route it kept) and that route rebuilt here from its own sizes with lane2.sh under the same
# name (N_<it>, the same seed: nextpnr reproduces it byte for byte), its lane2 line in $RUNS/auto/N/it_<it>.txt.
# Everything below (the bits, the draws, the metrics) then runs as after a loop of its own.  For a farm task that ran
# out of time after its loop (farm suite8: gather s2, if_loop_2 s2, sumi3_mem, fir), or one resumed elsewhere.
[ "${SUITE_SKIP_AUTO:-0}" = 1 ] || \
"$R/research/tools/auto/auto_size.sh" "sl_${K}_$S" "$N" "$K" "$S" "$R/$PV" "$MAXIT" > "$O/auto.log" 2>&1
AR=$(tail -1 "$RUNS/auto/$N/result.txt" 2>/dev/null)
case $AR in
  CLEAN*) IT=$(echo "$AR" | grep -o 'it=[0-9]*' | cut -d= -f2); RULE=clean;;
  "NOT CLEAN after"*) IT=$(echo "$AR" | sed -n "s/^NOT CLEAN after \([0-9]*\).*/\1/p"); RULE=not-clean;;
  "NOT CLEAN it="*) IT=$(echo "$AR" | grep -o 'it=[0-9]*' | cut -d= -f2); RULE=not-clean-unfixable;;
  "BUILD FAILED it="*) BI=$(echo "$AR" | grep -o 'it=[0-9]*' | cut -d= -f2); BL=$RUNS/hw/${N}_$BI/build.log
    # a place-and-route that ran out of time is the machine, not the compiler (PNR_TIMEOUT, build_bench.sh)
    if grep -q "per-seed timeout" "$BL" 2>/dev/null; then fin "status=PNR-TIMEOUT (it=$BI; raise PNR_TIMEOUT or load less)"; fi
    # bdc already compiled it (the check at the top), so a failed build is synthesis / place and route / the harness
    fin "status=BUILD-FAILED (it=$BI: $( { grep -m1 -iE 'error|failed' "$BL" 2>/dev/null || tail -1 "$RUNS/auto/$N/it_$BI.log" 2>/dev/null; } | cut -c1-140))";;
  *) fin "status=FLOW-FAILED ($AR)";;
esac
# auto_size.sh AUTO_SHIP_LEAST=1: a NOT CLEAN loop may ship an earlier route than its last ("shipped it=X"); judge that one
SHIP=$(echo "$AR" | grep -o 'shipped it=[0-9]*' | head -1 | cut -d= -f2); [ -n "$SHIP" ] && IT=$SHIP
RT=${N}_$IT; HW=$RUNS/hw/$RT; RD=$RUNS/r/$RT
LINE=$(cat "$RUNS/auto/$N/it_$IT.txt" 2>/dev/null)
md5=$(echo "$LINE" | awk '{print $2}'); P=$(echo "$LINE" | grep -o 'P=[0-9A-Z]*' | cut -d= -f2)
eq=$(echo "$LINE" | grep -q 'NOT EQUIVALENT' && echo NOT-EQUIVALENT || (echo "$LINE" | grep -q 'EQUIVALENT' && echo EQUIVALENT || echo EQUIV?))
ff=$(echo "$LINE" | grep -q 'FFMUX-FLAG' && echo FFMUX-FLAG || echo ffmux-clean)
luts=$(python3 - "$HW/${D}_routed.json" <<'PY'
import json, sys
m = json.load(open(sys.argv[1]))["modules"]
n = sum(1 for t in m.values() for c, v in t.get("cells", {}).items() if v["type"] == "SLICE_LUTX" and "udut" in c)
print(n)
PY
)
lat=$(grep BENCHRES "$RD/run.log" 2>/dev/null | grep -o 'latmax=[0-9]*' | cut -d= -f2 | sort -n | tail -1)
# AUTO_TRIM=1 (auto_size.sh): the route judged below is the trimmed one; its untrimmed P and the trim count are added
# to the line (absent otherwise, so the default line is unchanged)
P0=$(grep -o 'P=[0-9A-Z]*' "$RUNS/auto/$N/it_${IT}_untrimmed.txt" 2>/dev/null | head -1 | cut -d= -f2)
TR=""; [ -n "$P0" ] && TR=" P_untrimmed=$P0 trims=$(cat "$RUNS/auto/$N/trim_$IT.txt" 2>/dev/null | grep -c .)"
# The C-element return audit on the judged route (research/tools/ce_return.py; 2026-12-08,
# research/data/ceret/srcfork/README.md): REPORT ONLY. ceret_int_ps=FAST/SLOW is the worst INTERNAL margin (the shortest
# return from a C-element's output back to one of its other inputs, minus its own feedback loop) at FAST_MIN / SLOW_MAX;
# negative = an input can change before the cell's own feedback has held its new state. The GLS's runt model accepts
# that (sl_raw s1: -28 ps, a 12 ps dip, PASS); whether silicon does is H_RUNT's question. The per-cell tables are
# ceret_{fast_min,slow_max}.tsv beside this result; ceret_low.txt holds their rows under 500 ps.
CR=""
if [ -f "$RD/xray.sdf" ]; then
  for c in fast_min slow_max; do
    python3 "$R/research/tools/ce_return.py" "$HW/${D}_routed.json" "$RD/xray.sdf" --corner $c --dut-prefix bridge_i.udut. \
      --tsv "$O/ceret_$c.tsv" > "$O/ceret_$c.log" 2>&1 || :
  done
  # the rows under 500 ps at either corner, the one file a request copies out (its *.txt)
  for c in fast_min slow_max; do awk -F'\t' -v c=$c 'NR > 1 && $9 != "-" && $9 + 0 < 500 {print c "\t" $0}' "$O/ceret_$c.tsv" 2>/dev/null
  done > "$O/ceret_low.txt"
  cwi() { sed -n 's/^CE_RETURN .*worst_internal=\([-0-9]*\).*/\1/p' "$O/ceret_$1.log" 2>/dev/null | tail -1; }
  CR=" ceret_int_ps=$(cwi fast_min | grep . || echo NA)/$(cwi slow_max | grep . || echo NA)"
fi
base="P=${P:-NA}$TR lat_max_cyc=${lat:-NA} luts=$luts sdf=$md5 rule=$RULE it=$IT bits=$eq $ff$RW$CR"
if [ "$eq" != EQUIVALENT ] || [ "$ff" != ffmux-clean ]; then fin "status=NOT-A-BOARD-ROUTE $base"; fi
# DRAW_JOBS draws at a time (default 1); each draw has its own work directory and draw file
# GATE_RUNTS=1 by default (report only: the verdict line gains a "runts" field, a pass stays a pass; subagent steerrunt,
# research/data/suite/steerrunt/README.md): every draw counts pulses under 150 / 500 / 1000 ps on the kernel's handshake
# outputs, at no measurable cost; GATE_RUNTS=fail makes such a pulse fail the draw, GATE_RUNTS= (empty) turns it off.
# AUTO_CKPT=1 (opt-in, 2026-11-22; research/tools/auto/auto_size.sh's AUTO_CKPT; unset, draw() runs what it ran): a draw
# that ran (PASS, or FAIL with the monitor's cycles) is kept by content in the loop's own directory ($RUNS/auto/N/
# dck_KEY_{draw,bench}.txt, which a farm task's save loop copies to $SHARED), so a resumed task judges the same route on
# the same draw points without running them again. KEY: md5 of the route's FASM, routed JSON and SDF, the vectors, the
# expected values (and arrays), the draw point, the runt setting, every GATE_ / GLS_ variable, the gate's committed
# git ids and the text of draw() (not this whole file's id: a commit elsewhere in it must not make a resume miss). A draw with no cycles or no monitor output (an out-of-memory kill: research/JOURNAL.md 2026-11-21 12:17) is
# never kept.
dck_key() { { cat "$HW/$D.fasm" "$HW/${D}_routed.json" "$RD/xray.sdf" "$R/$V" "$O/exp.txt" "${GATE_MEMEXP:-/dev/null}" 2>/dev/null
  echo "draw:$1 runts=${GATE_RUNTS-1}"; env | grep -E '^(GATE_|GLS_)' | grep -v '^GATE_MEMEXP=' | sort   # its content is above; its path is not
  # the compiled simulator's code (gensim.sh is in research/tools/eventgraph): its source files only, not the directory, so
  # an evidence commit under research/data/speed/gen does not make a resume miss
  for p in research/tools/eventgraph cells/gls research/tools/band_inst_list.py research/tools/compile_slot.sh \
      research/data/speed/gen/{gen_sim.py,netparse.py,ext.py,rt.c,rt_ext.c,bench.c,bench_dyn.c}; do
    git -C "$R" rev-parse "HEAD:$p" 2>/dev/null || echo "?"; done; declare -f draw; } \
  | md5sum | cut -c1-16; }
draw() { local k=$1 g key="" A=$RUNS/auto/$N
  if [ "${AUTO_CKPT:-0}" = 1 ]; then
    key=$(dck_key "$k")
    if [ -s "$A/dck_${key}_draw.txt" ]; then
      cp "$A/dck_${key}_draw.txt" "$O/draw_$k.txt"; cp "$A/dck_${key}_bench.txt" "$O/benchres_$k.txt" 2>/dev/null || : > "$O/benchres_$k.txt"; cp "$A/dck_${key}_kwin.txt" "$O/kwinlog_$k.txt" 2>/dev/null || : > "$O/kwinlog_$k.txt"
      echo "ckpt: draw $k from memo $key" >> "$A/log.txt"; return 0
    fi
  fi
  g=$(GATE_RUNTS=${GATE_RUNTS-1} "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$RUNS/g/$RT/d$k" "$R/$V" "$O/exp.txt" "draw:$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) :: ${g:-none}$(simline "$RUNS/g/$RT/d$k" "$k")" > "$O/draw_$k.txt"
  grep '^BENCHRES' "$RUNS/g/$RT/d$k/draw_$k/run.log" 2>/dev/null | sed 's/sig=[0-9a-f]* //' > "$O/benchres_$k.txt"
  grep -E '^(BENCHRES|KWIN|KWTAIL) ' "$RUNS/g/$RT/d$k/draw_$k/run.log" 2>/dev/null > "$O/kwinlog_$k.txt"   # kernel window (research/data/kwin)
  rm -rf "$RUNS/g/$RT/d$k/draw_$k" 2>/dev/null
  if [ -n "$key" ] && grep -qE ' cycles [1-9]' "$O/draw_$k.txt" && ! grep -q 'NO MONITOR OUTPUT' "$O/draw_$k.txt"; then
    cp "$O/benchres_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_bench.txt"
    cp "$O/kwinlog_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_kwin.txt"
    cp "$O/draw_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_draw.txt"
  fi; }
# DRAW_MODEL=m36 (opt-in, 2026-11-29; unset: the draw() above, whose text -- and so every draw memo key of the flows in
# flight -- is unchanged): each draw through research/tools/corner/bench_gate_m36.sh: the same draw point K, with CARRY4
# and MUXF7 / F8 from board item 36 (claude/board results/2026-11-29-item36-carry) carried to the draw's operating point
# (+- 0.025: CARRY4 0.305-0.482, F7 0.262-0.431 over the draws' range) where draw:K takes them uniform over [0.20, 1.0];
# chains, the rest, FF / RAMB and the scatter exactly as draw:K. For a flow whose sizing rule prices CARRY4 / F7 at that
# band (CA_CELL_BAND=m36): the judge has to test the band the rule assumed. The memo key adds bench_gate_m36.sh's git id.
if [ "${DRAW_MODEL:-}" = m36 ]; then
draw() { local k=$1 g key="" A=$RUNS/auto/$N
  if [ "${AUTO_CKPT:-0}" = 1 ]; then
    key=$( { dck_key "$k"; git -C "$R" rev-parse "HEAD:research/tools/corner/bench_gate_m36.sh" 2>/dev/null || echo "?"; } | md5sum | cut -c1-16)
    if [ -s "$A/dck_${key}_draw.txt" ]; then
      cp "$A/dck_${key}_draw.txt" "$O/draw_$k.txt"; cp "$A/dck_${key}_bench.txt" "$O/benchres_$k.txt" 2>/dev/null || : > "$O/benchres_$k.txt"; cp "$A/dck_${key}_kwin.txt" "$O/kwinlog_$k.txt" 2>/dev/null || : > "$O/kwinlog_$k.txt"
      echo "ckpt: draw $k from memo $key" >> "$A/log.txt"; return 0
    fi
  fi
  g=$(GATE_RUNTS=${GATE_RUNTS-1} "$R/research/tools/corner/bench_gate_m36.sh" "$HW" "$D" "$RUNS/g/$RT/d$k" "$R/$V" "$O/exp.txt" "$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) $(grep -o 'model m36 .*' "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) :: ${g:-none}$(simline "$RUNS/g/$RT/d$k" "$k")" > "$O/draw_$k.txt"
  grep '^BENCHRES' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null | sed 's/sig=[0-9a-f]* //' > "$O/benchres_$k.txt"
  grep -E '^(BENCHRES|KWIN|KWTAIL) ' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null > "$O/kwinlog_$k.txt"   # kernel window (research/data/kwin)
  rm -rf "$RUNS/g/$RT/d$k/env" 2>/dev/null
  if [ -n "$key" ] && grep -qE ' cycles [1-9]' "$O/draw_$k.txt" && ! grep -q 'NO MONITOR OUTPUT' "$O/draw_$k.txt"; then
    cp "$O/benchres_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_bench.txt"
    cp "$O/kwinlog_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_kwin.txt"
    cp "$O/draw_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_draw.txt"
  fi; }
# DRAW_MODEL=m36s (opt-in, 2026-11-29; for a flow whose rule sets CA_CHAIN_BAND_REL, and only once BOARD-QUEUE item 48
# says chains and logic share one band within a session): research/tools/corner/bench_gate_m36s.sh -- m36's draw K with
# the chains at the rest's band +- 0.02. Its own draw() below, so m36's text (and every m36 memo key) is unchanged.
elif [ "${DRAW_MODEL:-}" = m36s ]; then
draw() { local k=$1 g key="" A=$RUNS/auto/$N
  if [ "${AUTO_CKPT:-0}" = 1 ]; then
    key=$( { dck_key "$k"; git -C "$R" rev-parse "HEAD:research/tools/corner/bench_gate_m36s.sh" 2>/dev/null || echo "?"; } | md5sum | cut -c1-16)
    if [ -s "$A/dck_${key}_draw.txt" ]; then
      cp "$A/dck_${key}_draw.txt" "$O/draw_$k.txt"; cp "$A/dck_${key}_bench.txt" "$O/benchres_$k.txt" 2>/dev/null || : > "$O/benchres_$k.txt"; cp "$A/dck_${key}_kwin.txt" "$O/kwinlog_$k.txt" 2>/dev/null || : > "$O/kwinlog_$k.txt"
      echo "ckpt: draw $k from memo $key" >> "$A/log.txt"; return 0
    fi
  fi
  g=$(GATE_RUNTS=${GATE_RUNTS-1} "$R/research/tools/corner/bench_gate_m36s.sh" "$HW" "$D" "$RUNS/g/$RT/d$k" "$R/$V" "$O/exp.txt" "$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) $(grep -o 'model m36s .*' "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) :: ${g:-none}$(simline "$RUNS/g/$RT/d$k" "$k")" > "$O/draw_$k.txt"
  grep '^BENCHRES' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null | sed 's/sig=[0-9a-f]* //' > "$O/benchres_$k.txt"
  grep -E '^(BENCHRES|KWIN|KWTAIL) ' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null > "$O/kwinlog_$k.txt"   # kernel window (research/data/kwin)
  rm -rf "$RUNS/g/$RT/d$k/env" 2>/dev/null
  if [ -n "$key" ] && grep -qE ' cycles [1-9]' "$O/draw_$k.txt" && ! grep -q 'NO MONITOR OUTPUT' "$O/draw_$k.txt"; then
    cp "$O/benchres_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_bench.txt"
    cp "$O/kwinlog_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_kwin.txt"
    cp "$O/draw_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_draw.txt"
  fi; }
# DRAW_MODEL=m50 (opt-in, 2026-11-29 evening): research/tools/corner/bench_gate_m50.sh -- every cell class the board has
# measured at its measured band (item 36's CARRY4 / F7, item 48's one band for chains and logic, item 50's RAMB18 and
# slice FF), and a route's draws spread over each band by strata with a kernel term (claude/audit T206). Its own draw()
# below, so m36's / m36s's texts (and their memo keys) are unchanged.
elif [ "${DRAW_MODEL:-}" = m50 ]; then
draw() { local k=$1 g key="" A=$RUNS/auto/$N
  if [ "${AUTO_CKPT:-0}" = 1 ]; then
    key=$( { dck_key "$k"; git -C "$R" rev-parse "HEAD:research/tools/corner/bench_gate_m50.sh" 2>/dev/null || echo "?"; } | md5sum | cut -c1-16)
    if [ -s "$A/dck_${key}_draw.txt" ]; then
      cp "$A/dck_${key}_draw.txt" "$O/draw_$k.txt"; cp "$A/dck_${key}_bench.txt" "$O/benchres_$k.txt" 2>/dev/null || : > "$O/benchres_$k.txt"; cp "$A/dck_${key}_kwin.txt" "$O/kwinlog_$k.txt" 2>/dev/null || : > "$O/kwinlog_$k.txt"
      echo "ckpt: draw $k from memo $key" >> "$A/log.txt"; return 0
    fi
  fi
  g=$(GATE_RUNTS=${GATE_RUNTS-1} "$R/research/tools/corner/bench_gate_m50.sh" "$HW" "$D" "$RUNS/g/$RT/d$k" "$R/$V" "$O/exp.txt" "$k" 2>&1 | tail -1)
  echo "draw $k $(cut -d' ' -f3-8 "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) $(grep -o 'model m50 .*' "$RUNS/g/$RT/d$k/draw_$k.txt" 2>/dev/null) :: ${g:-none}$(simline "$RUNS/g/$RT/d$k" "$k")" > "$O/draw_$k.txt"
  grep '^BENCHRES' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null | sed 's/sig=[0-9a-f]* //' > "$O/benchres_$k.txt"
  grep -E '^(BENCHRES|KWIN|KWTAIL) ' "$RUNS/g/$RT/d$k/env/run.log" 2>/dev/null > "$O/kwinlog_$k.txt"   # kernel window (research/data/kwin)
  rm -rf "$RUNS/g/$RT/d$k/env" 2>/dev/null
  if [ -n "$key" ] && grep -qE ' cycles [1-9]' "$O/draw_$k.txt" && ! grep -q 'NO MONITOR OUTPUT' "$O/draw_$k.txt"; then
    cp "$O/benchres_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_bench.txt"
    cp "$O/kwinlog_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_kwin.txt"
    cp "$O/draw_$k.txt" "$A/.dck.$k" && mv -f "$A/.dck.$k" "$A/dck_${key}_draw.txt"
  fi; }
elif [ -n "${DRAW_MODEL:-}" ]; then fin "status=BAD-ENV (DRAW_MODEL=$DRAW_MODEL: m36, m36s, m50 or unset)"; fi
mkdir -p "$RUNS/g/$RT"; [ -f "$RD/xray.sdf" ] && for j in $(seq 1 "$ND"); do k=$((10000 + 100 * S + j)); mkdir -p "$RUNS/g/$RT/d$k"; cp "$RD/xray.sdf" "$RUNS/g/$RT/d$k/xray.sdf"; done
for j in $(seq 1 "$ND"); do
  draw $((10000 + 100 * S + j)) &
  while [ "$(jobs -rp | wc -l)" -ge "${DRAW_JOBS:-1}" ]; do sleep 5; done
done; wait
pass=0
for j in $(seq 1 "$ND"); do k=$((10000 + 100 * S + j)); cat "$O/draw_$k.txt" >> "$O/draws.txt"; grep -q ":: PASS " "$O/draw_$k.txt" && pass=$((pass + 1)); done
# a draw the compiled simulator fails (bench_gate.sh's "GENSIM-REFUSED ..." / "GENSIM-FAILED ..."; a refusal it names runs
# vvp instead, stamped vvp/fallback) is no verdict:
# the route is not judged, and the task says why instead of counting it as a failing draw
gr=$(grep -h ':: GENSIM-' "$O"/draw_*.txt 2>/dev/null | head -1)
[ -z "$gr" ] || fin "status=GENSIM-REFUSED ($(echo "$gr" | sed 's/.*:: //' | cut -c1-200); draw $(echo "$gr" | awk '{print $2}'))"
st=PASS; [ "$pass" = "$ND" ] || st=FAIL
# PROGRAM 2026-12-22 23:16 item 4: a route the rule did not find CLEAN (auto_size.sh shipped it NOT CLEAN: the least
# short route, or one kept with a C-element return below 0) is never a PASS; its draws stay in the line as a diagnostic
[ "$RULE" = clean ] || st=NOT-CLEAN
# PROGRAM 2026-12-22 23:16 item 4 (PROGRAM 4.3, "every judged route proves its judge can fail"; research/data/speed/held/
# switch_land/MUSTFAIL.md): a PASS stands only when research/tools/ctl/route_ctl.sh's two controls, run once here after the
# verdict on the judged route, say ok -- the route with every delay line its bits can shorten at 1 element must FAIL, and
# the route judged with one expected word (from the C) flipped must fail exactly that call -- both at the FIRST draw's point
# (the same gate, model and settings as the draws). Either BAD (a pass at all-1, a failure at another call, a control that
# did not run) makes the status CONTROL-FAILED: the route is not judged. A route whose status is not PASS gets no control
# (ctl_fail=- ctl_flip=-): its verdict is no pass. Fields ctl_fail= ctl_flip= go beside kwin= / sim= (fin); the controls'
# runs join the simulator stamp (simsum), their evidence is ctl.txt. route_ctl.sh is a new file, outside draw() (memo keys).
CTL="ctl_fail=- ctl_flip=-"
if [ "$st" = PASS ]; then
  PT=draw:$((10000 + 100 * S + 1)); [ -n "${DRAW_MODEL:-}" ] && PT=$DRAW_MODEL:$((10000 + 100 * S + 1))
  CTL=$(GATE_RUNTS=${GATE_RUNTS-1} "$R/research/tools/ctl/route_ctl.sh" "$HW" "$D" "$RUNS/g/$RT/ctl" "$R/$V" "$O/exp.txt" "$PT" \
        "$RD/xray.sdf" 2> "$O/ctl.err" < /dev/null | tail -1)
  case $CTL in "ctl_fail="*" ctl_flip="*) ;; *) CTL="ctl_fail=BAD(tool:route_ctl.sh_printed_no_line) ctl_flip=BAD(tool:route_ctl.sh_printed_no_line)";; esac
  cp "$RUNS/g/$RT/ctl/ctl.txt" "$RUNS/g/$RT/ctl/ctl_stamps.tsv" "$O/" 2>/dev/null
  [ "$CTL" = "ctl_fail=ok ctl_flip=ok" ] || st=CONTROL-FAILED
fi
# latency per call under the draws: per vector the median over draws of latmin (host cycles of 12 ns), then the median
# and the sum over the vectors
lat=$(python3 - "$O" <<'PY'
import glob, re, statistics as st, sys
per = {}
for f in glob.glob(sys.argv[1] + "/benchres_*.txt"):
    for l in open(f):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if "batch" in d and "latmin" in d:
            per.setdefault(int(d["batch"]), []).append(int(d["latmin"]) * 12)
v = [st.median(x) for _, x in sorted(per.items())]
# the kernel window (owner 2026-12-22 22:34 UTC, research/data/kwin/README.md): per draw, per batch RUN 1's window (owner
# 23:16 item 4; cells/gls/ps/kwin_sum.py's rule) and run 1's tail / rtz (KWTAIL); per vector the median over draws; summed.
# NA unless EVERY draw's log has a whole call set of windows (kwin_status says why not; the tail has its own status).
# lat_call_* stays (the bench-inclusive figure, one table).
kw, tl, rz, bad, tbad = {}, {}, {}, [], []
for f in sorted(glob.glob(sys.argv[1] + "/kwinlog_*.txt")):
    pend, nk, tails, dr = [], 0, {}, f.rsplit("_", 1)[-1][:-4]
    for l in open(f):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if l.startswith("KWIN "):
            nk += 1; pend.append((int(d["call"]), int(d["win"]) if "win" in d and d.get("req") != "none" else None))
        elif l.startswith("KWTAIL "):
            tails[int(d["call"])] = (int(d["tail"]), int(d["rtz"]) if "rtz" in d else None)
        elif l.startswith("BENCHRES "):
            w = [x for x in pend if x[1] is not None]
            if len(w) != len(pend) or len(w) != int(d.get("n", "-1")) or d.get("completed") != d.get("n"):
                bad.append("%s:batch%s" % (dr, d.get("batch")))
            elif w:
                kw.setdefault(int(d["batch"]), []).append(pend[0][1])
                t = tails.get(pend[0][0])
                if t is None or t[1] is None: tbad.append("%s:batch%s" % (dr, d.get("batch")))
                else: tl.setdefault(int(d["batch"]), []).append(t[0]); rz.setdefault(int(d["batch"]), []).append(t[1])
            pend = []
    if nk == 0: bad.append("%s:no-monitor" % dr)
nd = len(glob.glob(sys.argv[1] + "/kwinlog_*.txt"))
k = [st.median(x) for _, x in sorted(kw.items())]
wok = k and not bad and nd and all(len(x) == nd for x in kw.values()) and len(k) == len(v)
tok = wok and not tbad and len(tl) == len(kw) and all(len(x) == nd for x in tl.values())
# the result line's two tokens (blank-free, put beside sim= / shadow= by fin): kwin = the call set's kernel window, ps;
# kwtail = its tail / rtz, ps (cells/gls/ps/kwin_sum.py's kwin= / kwtail=, here the median over draws per vector)
kws = "kwin=%d" % sum(k) if wok else "kwin=NA(%s)" % (",".join(bad[:3]) or ("no-draw-log" if not nd else "partial"))
kts = ("kwtail=%d/%d" % (sum(st.median(x) for x in tl.values()), sum(st.median(x) for x in rz.values())) if tok
       else "kwtail=NA(%s)" % (",".join(tbad[:3]) or "window-not-ok"))
print(("lat_call_med_ns=%d lat_call_sum_ns=%d nvec=%d" % (st.median(v), sum(v), len(v)) if v else "lat_call_med_ns=NA") + "|" + kws + " " + kts)
PY
)
case $lat in *"|"*) KWT=${lat#*|}; lat=${lat%%|*};; *) KWT="kwin=NA(lat-block-failed) kwtail=NA(lat-block-failed)";; esac
# SUITE_CORNERS="slowmax meas" (opt-in, 2026-11-29; unset: nothing runs and the line is as before): P of the judged route
# at each named corner too (research/tools/corner/p_corner.sh: slowmax = every arc at SLOW_MAX, the corner of nextpnr's
# timing and so of Dynamatic's figures; meas = the board's measured band, BOARD-QUEUE item 36), on the kernel's period
# vector and the route's own prjxray SDF, all corners at once. Why: every Dynamatic ratio names both sides' corner
# (PROGRAM.md, owner 2026-11-29), and a flow's results should carry them instead of a separate local campaign
# (research/data/corner/: ~13 min per route per worker). Adds "P_<corner>=<ps>" (NA: no period) after the latency.
cpp=""; cpids=""; xin=""; [ -f "$RD/xray.sdf" ] && xin=$RD/xray.sdf
for c in ${SUITE_CORNERS:-}; do
  ( cd "$R" && XRAY_SDF_IN=$xin research/tools/corner/p_corner.sh "$HW" "$K" "$RUNS/pc/${RT}_$c" "$R/$PV" "$c" ) \
    > "$O/pc_$c.txt" 2>&1 < /dev/null &
  cpids="$cpids $!"
done
for p in $cpids; do wait "$p"; done
for c in ${SUITE_CORNERS:-}; do p=$(grep -oP '^P=\K\S+' "$O/pc_$c.txt" | head -1); cpp="$cpp P_$c=${p:-NA}"; done
fin "status=$st draws=$pass/$ND $base $lat$cpp"
