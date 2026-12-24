#!/bin/bash
# gs_task.sh SPEC REF OUTDIR -- the generated simulator (research/data/speed/gen/, at THIS checkout) against vvp on one
# shipped route's edge search, our side (owner 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines and edges as
# vvp on every suite kernel before vvp leaves the path).  With a file reference vvp does not run again for the search: its
# outputs are the reference REF (mkref.py, from the edge task's farm results: every judged run's benchres / verdict md5 and per-line
# md5s, whether it is complete, the rungs' trims and md5s, the result line); GS_LADDER=1 runs a fresh vvp (below).  Steps:
#   1. the route rebuilt as edge_task.sh step 1 does it (board_rebuild.sh / rebuild_prefix.sh); the SDF md5 must be the
#      spec's, else NO-CHECK (REBUILD-FAILED);
#   2. vectors and expected values as edge_task.sh step 2 (their md5 must equal the reference's exp.txt);
#   3. each rung the reference judged: its bits by mkrung.sh from the reference's trims (fasm md5 = the reference's, else
#      that rung is NO-CHECK), the GLS environment as margin_gate.sh `meas` -> bench_gate.sh builds it (gls_cache, the
#      netlist decoded from the bits, gen.py, gsplit; build_ps.sh up to gsplit, no iverilog), then gen_sim.py code and
#      gcc, compiled once per code key: through gen_flow's research/tools/eventgraph/gensim.sh build when the checkout has it
#      (gen_path=gensim.sh in result.txt: the path that ships), else the same recipe here (gen_path=own); gcc GS_OPT,
#      default -O1 (the level decided for the switch; gen_flow's gcc_opt.txt: outputs identical at -O0 / -O1 / -O2);
#   4. every judged (rung, META) run with bench_gate.sh's plusargs (+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE [+MEMDUMP=1]
#      +TBATCH = edge_task.sh's (ship 1.2 ms, the rest from ship's batches) +TEND=2000000000 [+META_SEED]); its verdict
#      line by bench_gate.sh's own verdict code (cut from bench_gate.sh at run time) and its benchres in the requests'
#      form (BENCHRES / MEMPORT / RUNT lines + "RAMB18 lines: N"); both compared by md5 with the reference's;
#   5. the edge replayed from the generator's verdicts (edge_from.py: edge_task.sh's search) against the reference's;
#   6. net-trace windows on up to GS_TRACE rungs (default 2: ship and the reference's first failing rung, else its
#      edge): a FRESH vvp run of the window (iverilog with zz_dump2.v, depth-1 nets of tb_ps.dut) against the same
#      binary's -trace, compared by cmp_trace.py (end-of-step values).  The generator is the one in the checkout this
#      script runs from (no pinned copy); its default mode is read from rt.c (gen_mode= in result.txt).  Collapse
#      default (stages 3-4): the binary as the runs used it on the cell-output n nets (ONLY_N=1: its collapsed ICBUF
#      wire nets keep no values), and the same binary with -faithful on every scalar net; both must be IDENTICAL.
#      Faithful default (gen_prim's fix_collapse_default_off): one run, as the runs used it, on every scalar net.
#      Window: ship [0, GS_TRACE_PS],
#      the failing rung [start of its first failing batch, + GS_TRACE_PS]; GS_TRACE_PS default 3000000 (3 us).
# GS_LADDER=1 (references with rows.tsv only -- mkref.py of a local edge): the rungs are made again as edge_task.sh
#   steps 3-4 make them (ke_iter.sh, ladder.py; every rung's fasm md5 must equal rows.tsv's), and EVERY judged (rung, META)
#   run is ALSO run by a FRESH vvp, exactly as edge_task.sh's judge() runs it (margin_gate.sh meas, the same TBATCH /
#   META_SEED / GATE_MEMEXP): that run's whole log is the reference (level=full, ref=fresh-vvp in result.txt).  The
#   generator's run.log must equal vvp's run.log byte for byte (every per-call line: BENCHRES, BENCHMEM, RAMB18 text,
#   BENCHSUMMARY, $finish), and its verdict / benchres equal vvp's.  The edge is replayed on both engines' verdicts
#   (edge_from.py) and must agree; rows.tsv's stored verdicts and result line are compared with the fresh vvp's only as
#   a record (stored=, stored_edge=: a stored row differing from today's vvp is a reference artefact, e.g. a killed run;
#   suite/cut_short.tsv lists the known ones, whose stored verdict mkref.py writes as 'STOPPED (cut-short ...').  GS_DEADLINE=EPOCH_S: no vvp run may go past it (timeout); a vvp run cut
#   by it is REF-CUT-SHORT, and no trace window starts more than 20 min after it (not run: NO-CHECK).  GS_RUNSEL="R_mK ..." restricts the task to those runs (a route split over several farm tasks;
#   edge_same=split, gs_merge.py replays the edge over the parts); GS_TB=NS forces TBATCH below ship (split tasks).
#   GS_NOREF="R_mK ...": runs whose fresh vvp cannot finish inside one farm task (priced in suite/x2/cost_c.tsv): the generator
#   runs them, the reference is REF-CUT-SHORT by name without starting vvp.  A reference verdict 'STOPPED (cut-short'
#   (suite/cut_short.tsv): with GS_LADDER=1 the run is done against a fresh vvp like any other; with a file reference it is
#   REF-CUT-SHORT (a batch-stop STOPPED*, never judged by the search, stays skipped=).
# v2 statuses (audit T268 Q4 4a-4c): per run SAME / DIFFERS / REFUSED (the generator's named refusal: rc 4 or 5 with its
#   "not covered" / "overflows" line; the lines it printed before refusing ARE compared with the reference's first lines,
#   a difference there is DIFFERS) / FAILED (any other rc, or no "$finish called" line: never SAME) / REF-CUT-SHORT
#   (a reference run that is cut short -- an empty stored verdict, fewer BENCHRES lines than calls, a STOPPED / killed
#   run, a fresh vvp log without "$finish called" or with fewer BENCHRES lines than its BENCHSUMMARY says, a fresh vvp
#   past GS_DEADLINE: refused as a reference, never compared).  Rungs: a GENSIM-REFUSED generate line without a python
#   traceback = REFUSED (NO-CHECK); gcc failing, a traceback, any other exit = FAILED.  TOOL-FAILED (the harness, not
#   the generator): a fresh vvp reference that fails without being cut, a trace whose vvp side or comparator does not
#   finish (no IDENTICAL / DIFFERENT line: gensuite_c/6's cmp_trace.py OOM kill), edge_from.py failing -- never SAME,
#   never DIFFERS, never skipped.  Trace windows end at the last whole time step before GS_TRACE_MAXCH vvp-side changes
#   (default 40000000: cmp_trace.py holds ~0.23 kB per change per side, ~9 GB at the default; noted when it cuts).  Route
#   status, first match: DIFFERS (anything compared differs) > FAILED (the generator or its build) > TOOL-FAILED >
#   REF-CUT-SHORT > NO-CHECK (a refusal, a rung whose bits differ, an incomplete edge, nothing compared) > SAME.
# THE ROUTED-FILE CACHE (owner 2026-12-22 22:05 UTC; research/tools/rcache/README.md): step 1 is board_rebuild.sh, whose
#   route comes from the route's packed entry when one exists (checked by the spec's SDF / trimmed-fasm md5 as a build is;
#   rebuild.txt's "board_rebuild: rcache ..." line says hit / filled / refused).  The compiled simulators (gensim.sh's
#   cache, one per rung structure) are kept in the same entry: restored into $O/bin before the rungs (gensim.sh then
#   reuses a binary only when its key -- net_gen.c, the runtime, gcc, the options -- is the same) and added after them.
#   result.txt: rcache= (hit / filled / ...), bins_reused= (cost.tsv: rcache_getbin / rcache_addbin).
# GS_NEG=1 (negative control): the first trace rung's delay table gets +1 ps on the ICBUF driving the net with the most
#   changes in its window (perturb.py) BEFORE any of its runs; the task must then come out DIFFERS.
# result.txt: status=SAME|DIFFERS|FAILED|TOOL-FAILED|REF-CUT-SHORT|NO-CHECK kernel seed level=full ref=file|fresh-vvp
#   runs=same/all differ= refused= failed= toolfail= refcut= skipped= traces= edge_same= ... reason=...; rows.tsv: one line per run (rung META
#   status gen_verdict ref_verdict gen_cpu_s ref_cpu_s detail); cost.tsv: wall / user / sys seconds per phase item.
#   Reference runs whose stored verdict is STOPPED* (stopped below a failure by edge_task.sh's batch stop) or
#   MKRUNG-FAILED* were never judged: they are counted as skipped=, not compared.
set -uo pipefail
SPEC=$(readlink -f "$1"); REF=$(readlink -f "$2"); O=$3
R=$(cd "$(dirname "$0")/../../../../.." && pwd); GEN=$R/research/data/speed/gen; SU=$GEN/suite
T=$R/research/tools/ouredge; G=$R/cells/gls; PS=$G/ps
# the generator's default mode (the runs use it): faithful once gen_prim's fix_collapse_default_off is applied
GM=collapse; grep -q 'static int faithful = 1' "$GEN/rt.c" && GM=faithful
# how the generator is built: gen_flow's gensim.sh when the checkout has it (the request applies it from
# research/data/speed/gen/flow/gensim_flow_ours.patch into the task's tree), else the same recipe here (GS_GENSIM=0 forces it)
GSH=$R/research/tools/eventgraph/gensim.sh; GP=own; [ -f "$GSH" ] && [ "${GS_GENSIM:-1}" = 1 ] && GP=gensim.sh
GMD5=$(cat "$GEN/gen_sim.py" "$GEN/rt.c" "$GEN"/*.c 2>/dev/null | md5sum | cut -c1-8)
mkdir -p "$O"; O=$(cd "$O" && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1); D=${K}_bench_gen
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
export KE_D=$D KE_K=$K OE_TC=$TC TC
J=${GS_J:-${JOBS:-2}}; OPT=${GS_OPT:--O1}; NTR=${GS_TRACE:-2}; TRPS=${GS_TRACE_PS:-3000000}; TRMAX=${GS_TRACE_MAXCH:-40000000}
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
GC=$(gcc --version 2>/dev/null | head -1)
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
NOTE=$O/notes.txt; : > "$NOTE"
note() { echo "$*" >> "$NOTE"; log "NOTE $*"; }
TIMEFORMAT='%R %U %S'
tm() {   # tm ITEM CMD... : run CMD, append "ITEM wall user sys rc" (children included) to cost.tsv
  local it=$1 rc tf; shift; tf=$(mktemp "$O/.tm.XXXXXX")
  { time "$@" 2>&3 ; } 3>&2 2> "$tf"; rc=$?
  printf '%s\t%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" "$rc" >> "$O/cost.tsv"; rm -f "$tf"; return $rc
}
LAD=${GS_LADDER:-0}; RSRC=file; [ "$LAD" = 1 ] && RSRC=fresh-vvp
fin() {   # fin STATUS EXTRA: result.txt, clean the big files, exit 0
  echo "status=$1 kernel=$K seed=$S $2 gen=$(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode=$GM gen_md5=$GMD5 gen_path=$GP opt=$OPT gcc=\"$GC\" nextpnr=$NP gs_task=v2 rcache=${RCS:-none}" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"
  # a failed rebuild: keep why (gensuite_c/2's 6 h REBUILD-FAILED left nothing to read)
  case "$1 $2" in *REBUILD-FAILED*) tail -40 "$O"/bq/hw/*/build.log > "$O/build_tail.txt" 2>/dev/null;; esac
  [ "${GS_KEEP:-0}" = 1 ] && exit 0
  find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
  find "$O" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
  rm -rf "$O/bq" "$O/bin"; git -C "$R" worktree prune 2>/dev/null
  exit 0
}
log "gs_task v2 $K s$S spec $SPEC ref $REF TC $TC nextpnr $NP gen $(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode $GM gen_md5 $GMD5 gen_path $GP gcc $GC J $J opt $OPT ref $RSRC"
[ -s "$REF" ] || fin NO-CHECK "reason=no-reference($REF)"
# GS_LADDER=1's "fresh vvp" reference runs (v2: every judged run, and ship's TBATCH) are margin_gate.sh -> bench_gate.sh:
# after the switch commit that is the generator, and the comparison would be the generator against itself -- refused,
# never run silently
if [ "$LAD" = 1 ] && grep -q 'eventgraph/gensim.sh" run' "$R/research/tools/eventgraph/bench_gate.sh"; then
  fin NO-CHECK "reason=GS_LADDER=1-needs-a-vvp-bench_gate.sh(this-checkout's-runs-the-generator)"; fi
# ship's trims when the reference says NONE (mkref.py of a local edge: rows only): the spec's TRIMS= file ('-' = none), as
# the shipped route was trimmed (on the 185 kwin_ship routes whose reference has them, its "trim ship" lines = the spec's
# TRIMS file, 185/185); rung() checks the bits as for any rung: fasm md5 = the reference's rungmd5 ship, else NO-CHECK
STRIM=""
if [ "$LAD" != 1 ] && ! grep -q '^trims ship [0-9]' "$REF"; then
  STRIM=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1)
  case "$STRIM" in -) ;; /*) [ -f "$STRIM" ] || STRIM="";; ?*) if [ -f "$R/$STRIM" ]; then STRIM=$R/$STRIM; else STRIM=""; fi;; esac
  [ -n "$STRIM" ] || fin NO-CHECK "reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them)"
fi
# a rows-only reference (verdict_md5 NONE) is compared ONLY against a fresh vvp: its stored verdict lines cannot check
# per-call lines (audit T268 4a: v1's part c compared them as a tautology).  GS_LADDER=1's fresh vvp is refused after the
# switch (above), so here the rungs' bits are still made and checked (rungmd5), and the task ends NO-CHECK
# (reason=rows-only-reference...) before any run: a caller compares those bits' runs against a fresh vvp of the same
# image (research/data/kwin/kw_task.sh: bench_gate.sh with GENSIM_SHADOW=force)
RO=0; [ "$LAD" != 1 ] && grep -q '^run [^ ]* verdict_md5 NONE ' "$REF" && RO=1
command -v gcc > /dev/null || fin NO-CHECK "reason=no-gcc"
[ "${OE_CORNER:-meas}" = meas ] || fin NO-CHECK "reason=corner-${OE_CORNER}-not-in-this-check"
DL=${GS_DEADLINE:-0}

# 1. the route (edge_task.sh step 1); GS_BQ=DIR: a rebuild already made by edge_task.sh (its OUTDIR/bq, rebuild.txt
#    beside it) is used instead, after the same checks
BQ=${GS_BQ:-$O/bq}; HW=$BQ/hw/bq_${K}_$S
IP=0; grep -q '^INPLACE=1' "$SPEC" && IP=1
rebuild() {
  if [ -n "${GS_BQ:-}" ]; then cp "$GS_BQ/../rebuild.txt" "$O/rebuild.txt"
  elif [ "$IP" = 1 ]; then BQ_RUNS=$BQ BQ_LANE=gs "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$O/rebuild.txt" 2>&1 < /dev/null
  else "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$BQ" gs > "$O/rebuild.txt" 2>&1 < /dev/null; fi
}
tm rebuild rebuild
grep -q "board_rebuild: $K seed $S OK" "$O/rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" | cut -c1-8)" = "$WS" ] \
  || fin NO-CHECK "reason=REBUILD-FAILED($(tail -1 "$O/rebuild.txt" | tr ' ' '_' | cut -c1-120))"
log "rebuilt: $(tail -1 "$O/rebuild.txt" | cut -c1-150)"
# the route's cache entry (board_rebuild.sh's): its compiled simulators into gensim.sh's cache before the rungs
RC=$R/research/tools/rcache/rcache.py; RCN=$(python3 "$RC" key-ours "$SPEC" 2>/dev/null) || RCN=""
RL=$(grep '^board_rebuild: rcache ' "$O/rebuild.txt" | tail -1)
case "$RL" in *"rcache hit "*) RCS=hit;; *"NOT filled"*) RCS=notfilled;; *filled*) RCS=filled;; *"not cached"*) RCS=nokey;; *) RCS=none;; esac
grep -q '^board_rebuild: rcache .*REFUSED' "$O/rebuild.txt" && RCS=refused+$RCS
log "rcache: ${RL#board_rebuild: rcache }"
if [ -n "$RCN" ] && [ "$GP" = gensim.sh ]; then tm rcache_getbin python3 "$RC" getbin "$RCN" "$O/bin" > "$O/rcache_bin.txt" 2>&1; fi

# 2. vectors and expected values (edge_task.sh step 2, verbatim in effect)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
[ -n "$V" ] && [ -f "$R/$V" ] || fin NO-CHECK "reason=no-vector-file"
ME=""
oracle() {
  if head -1 "$R/$V" | grep -q '^// benchvec'; then
    ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) > "$O/exp.txt" 2> "$O/oracle.err"
  else
    ( cd "$R" && $OC < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" && [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ]
  fi
}
tm oracle oracle || fin NO-CHECK "reason=NO-ORACLE"
head -1 "$R/$V" | grep -q '^// benchvec' && ME=$O/memexp.txt
EM=$(md5sum < "$O/exp.txt" | cut -d' ' -f1)
RX=$(sed -n 's/^exp_md5 //p' "$REF")
if [ "$RX" = NONE ]; then note "the reference kept no exp.txt: expected values not compared with it (a fresh vvp judges with this exp.txt)"
else [ "$EM" = "$RX" ] || fin NO-CHECK "reason=exp.txt-differs-from-the-reference's($EM)"; fi
VEC=$(readlink -f "$R/$V"); EXP=$O/exp.txt

# bench_gate.sh's verdict code, cut from it (the python between <<'PY' and PY)
awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$R/research/tools/eventgraph/bench_gate.sh" > "$O/verdict.py"
grep -q 'print("%s %d/%d cycles %d %s%s%s"' "$O/verdict.py" || fin NO-CHECK "reason=bench_gate.sh-verdict-code-not-found"

# GATE_TBATCH below ship (edge_task.sh's formula on the ship run's BENCHRES lines)
tbatch() { python3 - "$1" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
}
# logok LOG: a whole bench log that ran to its end -- a "$finish called" line, and when the bench printed
# "BENCHSUMMARY batches=N", exactly N BENCHRES lines.  Prints "ok" or why it is not complete.
logok() { python3 - "$1" <<'PY'
import re, sys
try:
    L = open(sys.argv[1], errors='replace').read().splitlines()
except OSError:
    print('no-log'); sys.exit()
fin = any('$finish called at' in l for l in L)
nb = sum(1 for l in L if l.startswith('BENCHRES '))
m = [re.search(r'BENCHSUMMARY batches=(\d+)', l) for l in L]; m = [x for x in m if x]
if not fin: print('no-$finish-line(%d-BENCHRES-lines)' % nb)
elif m and int(m[-1].group(1)) != nb: print('BENCHSUMMARY-says-%s-batches,%d-BENCHRES-lines' % (m[-1].group(1), nb))
else: print('ok')
PY
}
# brform LOG > benchres.txt: the requests' form (BENCHRES / MEMPORT / RUNT lines + "RAMB18 lines: N")
brform() { { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$1"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$1")"; } 2>/dev/null; }
# refusal ERRFILE RC: the generator's NAMED run-time refusal (bench.c / rt_ext.c: exit 4 or 5 with a "not covered" /
# "overflows" line); anything else that is not rc 0 is a failure of the simulator
refusal() { case "$2" in 4|5) grep -v '^gensim: ' "$1" 2>/dev/null | tail -1 | grep -qE '(not covered\)?|overflows)$';; *) return 1;; esac; }

# 3'. GS_LADDER=1: the rungs made again (edge_task.sh steps 3-4: the knife-edge rule, the ladder)
if [ "$LAD" = 1 ]; then
  Z=$R/$(sed -n 's/^SIZES=//p' "$SPEC" | head -1); TRS=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1)
  if [ "$IP" = 1 ]; then
    ZL=$(ls -d "$BQ/sizer/bq_${K}_$S"/r[0-9]* 2>/dev/null | sort -V | tail -1)
    [ -s "$ZL/sizes.vh" ] || fin NO-CHECK "reason=INPLACE:no-sizer-sizes.vh"
    cp "$ZL/sizes.vh" "$O/sizes_route.vh"; Z=$O/sizes_route.vh
  fi
  export OE_Z=$Z
  XS=$BQ/r/bq_${K}_$S/xray.sdf; [ -s "$XS" ] || fin NO-CHECK "reason=no-prjxray-SDF-for-the-rule"
  T0=$O/ship_trims.txt
  if [ -n "$TRS" ] && [ "$TRS" != - ]; then cp "$R/$TRS" "$T0"; else : > "$T0"; fi
  tm ke_iter "$T/ke_iter.sh" "$SPEC" "$HW" "$XS" "$T0" "$O/ke" > "$O/ke_iter.out" 2>&1
  if [ -f "$O/ke/ke_trims.txt" ] && [ -f "$O/ke/ke_step.txt" ]; then KT=$O/ke/ke_trims.txt; LT=$O/ke/step_$(cat "$O/ke/ke_step.txt")/ca/rule/lines.tsv
  else KT=$T0; LT=$O/ke/step_0/ca/rule/lines.tsv; fi
  [ -f "$LT" ] || fin NO-CHECK "reason=knife-edge-rule-left-no-lines.tsv"
  python3 "$T/ladder.py" "$Z" "$T0" "$KT" "$LT" "$O/rungs" > "$O/ladder.txt" 2>&1 || fin NO-CHECK "reason=ladder.py-failed"
  LM=$(md5sum < "$O/ladder.txt" | cut -d' ' -f1); RL=$(sed -n 's/^ladder_md5 //p' "$REF")
  [ "$RL" = NONE ] || [ "$LM" = "$RL" ] || note "ladder.txt differs from the reference's (the rungs' fasm md5s below decide)"
  rm -rf "$O/ke/step_"*/ca 2>/dev/null
fi

# the runs this task does: every judged (rung, META) of the reference (ship first), or GS_RUNSEL's
mapfile -t RUNS < <(sed -n 's/^run \([^ ]*\)_m\([0-9]\) .*/\1 \2/p' "$REF" | awk '{print ($1 == "ship" ? 0 : 1), $0}' | sort -s -k1,1n | cut -d' ' -f2-)
SEL=${GS_RUNSEL:-}
if [ -n "$SEL" ]; then
  K2=(); for rm_ in "${RUNS[@]}"; do read -r r m <<< "$rm_"; case " $SEL " in *" ${r}_m$m "*) K2+=("$rm_");; esac; done; RUNS=("${K2[@]}")
  [ "${#RUNS[@]}" -gt 0 ] || fin NO-CHECK "reason=GS_RUNSEL-selects-no-judged-run($SEL)"
fi
# 3. the rungs: bits, environment, generated code, binary (the rungs the runs need; ship too, for TBATCH)
mapfile -t RUNGS < <( { [ -n "${GS_TB:-}" ] || echo ship; for rm_ in "${RUNS[@]}"; do echo "${rm_%% *}"; done; } | awk '!s[$0]++')
log "rungs: ${RUNGS[*]}; runs: ${#RUNS[@]}"
rung() {   # rung R -> $O/g/R/{ok|nocheck.txt|failed.txt}
  local r=$1 H=$O/h/$1 W=$O/g/$1 key B
  mkdir -p "$W"
  if [ "$LAD" = 1 ]; then
    [ -f "$O/rungs/$r.txt" ] || { echo "rung $r not made by ladder.py" > "$W/nocheck.txt"; return; }
    cp "$O/rungs/$r.txt" "$W/trims.txt"
  else
    if [ "$r" = ship ] && [ -n "$STRIM" ]; then
      # the reference says NONE: the spec's TRIMS (checked below: fasm md5 = rungmd5 ship)
      if [ "$STRIM" = - ]; then : > "$W/trims.txt"; else cp "$STRIM" "$W/trims.txt"; fi
      echo "ship trims from the spec's TRIMS=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1) ($(grep -c . "$W/trims.txt") lines; the reference says NONE)" > "$W/trims_src.txt"
    else
    sed -n "s/^trim $r //p" "$REF" > "$O/g/$r/trims.txt"
    [ "$(grep -c . "$W/trims.txt")" = "$(sed -n "s/^trims $r //p" "$REF")" ] || { echo "trims of $r not in the reference" > "$W/nocheck.txt"; return; }
    fi
  fi
  tm "mkrung:$r" "$T/mkrung.sh" "$SPEC" "$HW" "$W/trims.txt" "$H" > "$W/mkrung.txt" 2>&1
  local fr fm; fr=$(sed -n "s/^rungmd5 $r .*fasm \([0-9a-f]*\).*/\1/p" "$REF"); fm=$(sed -n 's/.*fasm \([0-9a-f]*\).*/\1/p' "$H/md5.txt" 2>/dev/null)
  [ -n "$fm" ] || { echo "mkrung.sh made no bits for $r: $(tail -1 "$W/mkrung.txt" 2>/dev/null | cut -c1-150)" > "$W/failed.txt"; return; }
  [ "$fm" = "$fr" ] || { echo "rung $r bits fasm $fm, the reference judged $fr" > "$W/nocheck.txt"; return; }
  envb() {
    ( . "$PS/gls_cache.sh"
      XS=$W/xray.sdf; [ -f "$XS" ] || gls_xray_sdf "$H" "$D" "$XS" "$W/xray.log" || exit 1
      export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
      export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
      unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION PS_RUNTS PS_MON_GEN PS_BUNDLE
      PS_NO_RUN=1 "$PS/build_ps.sh" "$H" "$W/env" "" bit > "$W/env.build.log" 2>&1 || exit 1
      # the kernel-window monitor, as bench_gate.sh adds it to every run (research/data/kwin; KWIN lines, not in benchres.txt)
      cd "$W/env" || exit 1; KM=""; python3 "$PS/gen_kwin_mon.py" . kwin_mon.v > kwin_mon.log 2>&1 && KM=kwin_mon.v
      python3 "$PS/gsplit.py" "$W/env" "$H/${D}_routed.json" netlist_split.v $KM > gsplit.log 2>&1 )
  }
  tm "env:$r" envb || { echo "GLS environment build failed: $(tail -1 "$W/env.build.log" 2>/dev/null)" > "$W/failed.txt"; return; }
  if [ "$GP" = gensim.sh ]; then
    # the path that ships (gensim.sh build: gen_sim.py code, gcc once per structure hash + code key, cache $O/bin)
    GENSIM_OPT="$OPT" bash "$GSH" build "$W" "$W/env/netlist_split.v" "$O/bin" > "$W/gen.log" 2>&1; grc=$?
    awk -F'\t' -v r="$r" -v rc="$grc" 'NF >= 4 {print $1 ":" r "\t" $2 "\t" $3 "\t" $4 "\t" rc}' "$W/timing.tsv" >> "$O/cost.tsv" 2>/dev/null
    if [ "$grc" != 0 ] || [ ! -s "$W/gensim.bin" ]; then
      # the NAMED refusal: exit 3, "GENSIM-REFUSED generate: <the generator's SystemExit line>", no python traceback;
      # gcc failing ("GENSIM-REFUSED gcc"), a traceback, a missing file or any other exit is a failure
      if [ "$grc" = 3 ] && grep -q '^GENSIM-REFUSED generate: ' "$W/gen.log" && ! grep -q '^Traceback' "$W/gensim.gen.log" 2>/dev/null \
         && ! grep -qE 'GENSIM-REFUSED generate: (.* missing$|no structure hash)' "$W/gen.log"; then
        echo "generator refused (gensim.sh exit 3): $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/nocheck.txt"
      else
        echo "generator FAILED (gensim.sh exit $grc): $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/failed.txt"
      fi
      return
    fi
    mkdir -p "$W/gen"; mv "$W/delays.bin" "$W/gen/delays.bin"; cp "$W/gensim/net_gen.c" "$W/gen/net_gen.c"
    cp "$W/gensim.bin" "$W/bin.txt"; basename "$(dirname "$(cat "$W/gensim.bin")")" > "$W/key.txt"
    touch "$W/ok"; return
  fi
  if ! tm "gen:$r" python3 -I "$GEN/gen_sim.py" code "$W/env/netlist_split.v" "$W/gen" > "$W/gen.log" 2>&1; then
    if grep -q '^Traceback' "$W/gen.log"; then echo "generator FAILED: $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/failed.txt"
    else echo "generator refused: $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/nocheck.txt"; fi
    return
  fi
  key=$(cat "$W/gen/net_gen.c" "$GEN/rt.c" "$GEN/rt_ext.c" "$GEN/bench.c" "$GEN/bench_dyn.c" | md5sum | cut -c1-16)
  B=$O/bin/$key; mkdir -p "$B"
  (
    flock 9
    if [ ! -x "$B/gensim" ]; then
      cp "$W/gen/net_gen.c" "$GEN/rt.c" "$GEN/rt_ext.c" "$GEN/bench.c" "$GEN/bench_dyn.c" "$B/"
      tm "gcc:$r" gcc $OPT -w -o "$B/gensim.tmp" "$B/rt.c" -lm > "$B/gcc.log" 2>&1 && mv "$B/gensim.tmp" "$B/gensim"
    else
      echo "binary $key reused" >> "$W/gen.log"
    fi
  ) 9> "$B.lock"
  [ -x "$B/gensim" ] || { echo "gcc FAILED: $(tail -1 "$B/gcc.log")" > "$W/failed.txt"; return; }
  echo "$B/gensim" > "$W/bin.txt"; echo "$key" > "$W/key.txt"
  touch "$W/ok"
}
P=()
for r in "${RUNGS[@]}"; do
  rung "$r" & P+=($!)
  while [ "$(jobs -rp | wc -l)" -ge "$J" ]; do sleep 2; done
done
wait
NC=0; NCF=0
for r in "${RUNGS[@]}"; do
  [ -f "$O/g/$r/nocheck.txt" ] && { note "rung $r NO-CHECK: $(cat "$O/g/$r/nocheck.txt")"; NC=$((NC + 1)); }
  [ -f "$O/g/$r/failed.txt" ] && { note "rung $r FAILED: $(cat "$O/g/$r/failed.txt")"; NCF=$((NCF + 1)); }
done
log "rungs built: $(ls -d "$O"/g/*/ok 2>/dev/null | wc -l) of ${#RUNGS[@]}; binaries $(ls -d "$O"/bin/*/ 2>/dev/null | wc -l)"
BRU=$(cat "$O"/g/*/timing.tsv 2>/dev/null | grep -c '^gcc-cached')
if [ -n "$RCN" ] && [ "$GP" = gensim.sh ]; then tm rcache_addbin python3 "$RC" addbin "$RCN" "$O/bin" >> "$O/rcache_bin.txt" 2>&1; fi
[ -s "$O/g/ship/trims_src.txt" ] && note "$(cat "$O/g/ship/trims_src.txt")"
if [ "$RO" = 1 ]; then
  RB=""; for r in "${RUNGS[@]}"; do if [ -f "$O/g/$r/ok" ]; then RB="$RB,$r=ok"; elif [ -f "$O/g/$r/failed.txt" ]; then RB="$RB,$r=FAILED"; else RB="$RB,$r=nocheck"; fi; done
  fin NO-CHECK "reason=rows-only-reference(no-stored-run-to-compare;rungs:${RB#,};compare-against-a-fresh-vvp:kw_task.sh)"
fi

# 6a. the trace rungs, chosen now (GS_NEG edits the first one's delay table before any of its runs)
FF=$(sed -n 's/^result .* first_fail=\([^ ]*\).*/\1/p' "$REF"); ED=$(sed -n 's/^result .* edge=\([^ ]*\).*/\1/p' "$REF")
TRR=(ship); { [ -f "$O/g/$FF/ok" ] && grep -q "^run ${FF}_m0 " "$REF" && TRR+=("$FF"); } || { [ -n "$ED" ] && [ -f "$O/g/$ED/ok" ] && [ "$ED" != ship ] && TRR+=("$ED"); }
TRR=("${TRR[@]:0:$NTR}")
if [ -n "$SEL" ]; then T2=(); for r in "${TRR[@]}"; do case " $SEL " in *" ${r}_m0 "*) T2+=("$r");; esac; done; TRR=("${T2[@]}"); fi
gargs() {   # gargs RUN TBATCH META: bench_gate.sh's plusargs
  local pa=""; [ "$3" = 0 ] || pa="+META_SEED=$3"
  echo "+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC ${ME:++MEMDUMP=1} +TBATCH=$2 +TEND=2000000000 $pa"
}
export GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v
if [ "${GS_NEG:-0}" = 1 ] && [ -f "$O/g/ship/ok" ]; then
  W=$O/g/ship; mkdir -p "$W/neg"
  ( cd "$W/neg" && "$(cat "$W/bin.txt")" -d "$W/gen/delays.bin" $(gargs x 1200000 0 | sed 's/+TEND=[0-9]*/+TEND='$((TRPS / 1000 + 2))'/') \
      -trace pick.trace -trace-end "$TRPS" > pick.log 2>&1 )
  for n in $(awk '{c[$2]++} END {for (k in c) print c[k], k}' "$W/neg/pick.trace" | sort -rn | awk '{print $2}' | head -50); do
    python3 "$GEN/perturb.py" "$W/env/netlist_split.v" "$W/gen/delays.bin" "$W/gen/delays_neg.bin" "$n" 1 > "$W/neg/perturb.txt" 2>&1 && break
  done
  if [ -s "$W/gen/delays_neg.bin" ]; then
    mv "$W/gen/delays.bin" "$W/gen/delays_clean.bin"; cp "$W/gen/delays_neg.bin" "$W/gen/delays.bin"
    note "GS_NEG=1: ship's delay table edited: $(cat "$W/neg/perturb.txt")"
  else
    note "GS_NEG=1: no ICBUF-driven net found to edit"
  fi
fi

# 4. the runs.  Generator: runone.  Reference: the packed file (mkref.py) or, GS_LADDER=1, a fresh vvp (vvprun).
NS=0; ND=0; NN=0; NF=0; NX=0; NK=0; NT=0
runone() {   # runone RUNG META TBATCH -> $O/g/RUNG_mMETA/{run.log,verdict.txt,benchres.txt,rc.txt,class.txt}
  local r=$1 m=$2 tb=$3 W=$O/g/$1 X=$O/g/$1_m$2 rc lk
  mkdir -p "$X"
  ( cd "$X" && tm "run:${r}_m$m" "$(cat "$W/bin.txt")" -d "$W/gen/delays.bin" $(gargs x "$tb" "$m") > run.log 2> gensim.err ); rc=$?
  echo "$rc" > "$X/rc.txt"
  # the verdict as edge_task.sh's judge() keeps it: the LAST line of stdout + stderr of bench_gate.sh's code
  ( cd "$X" && python3 "$O/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$W/env/fid/equiv.txt" | head -1)" "$ME" "" 2>&1 | tail -1 > verdict.txt )
  brform "$X/run.log" > "$X/benchres.txt"
  python3 "$PS/kwin_sum.py" "$X/run.log" --tsv "$X/kwin.tsv" > "$X/kwin.txt" 2>&1   # the kernel window (research/data/kwin)
  if [ "$rc" = 0 ]; then
    lk=$(logok "$X/run.log"); if [ "$lk" = ok ]; then echo ran > "$X/class.txt"; else echo "failed rc 0, log not complete: $lk" > "$X/class.txt"; fi
  elif refusal "$X/gensim.err" "$rc"; then
    echo "refused rc $rc: $(grep -v '^gensim: ' "$X/gensim.err" | tail -1 | cut -c1-160)" > "$X/class.txt"
    mv "$X/verdict.txt" "$X/verdict.refused.txt"   # not a verdict the edge replay may read
  else
    echo "failed rc $rc: $(tail -1 "$X/gensim.err" | cut -c1-160)" > "$X/class.txt"
    mv "$X/verdict.txt" "$X/verdict.failed.txt"
  fi
}
vvprun() {   # vvprun RUNG META TBATCH -> $O/v/RUNG_mMETA/{run.log,verdict.txt,benchres.txt,class.txt}: edge_task.sh's judge()
  local r=$1 m=$2 tb=$3 Y=$O/v/$1_m$2 pa="" lim=0 lk try
  mkdir -p "$Y"; [ "$m" = 0 ] || pa="+META_SEED=$m"
  case " ${GS_NOREF:-} " in *" ${r}_m$m "*) echo "cut: not run (GS_NOREF: its vvp does not fit one farm task)" > "$Y/class.txt"; return;; esac
  if [ "$DL" -gt 0 ]; then lim=$((DL - $(date +%s))); [ "$lim" -gt 60 ] || { echo "cut: not run, GS_DEADLINE reached" > "$Y/class.txt"; return; }; fi
  for try in 1 2 3; do   # edge_task.sh's retry of an EMPTY verdict (a prjxray-db lock timeout), up to 3 tries
    ( [ -n "$ME" ] && export GATE_MEMEXP=$ME
      if [ "$lim" -gt 0 ]; then
        GATE_PLUSARGS=$pa GATE_TBATCH=$tb timeout -k 30 "$lim" "$R/research/tools/margin/margin_gate.sh" "$O/h/$r" "$K" "$R/$V" "$EXP" "$Y/meas" meas < /dev/null 2>&1 | tail -1
      else
        GATE_PLUSARGS=$pa GATE_TBATCH=$tb "$R/research/tools/margin/margin_gate.sh" "$O/h/$r" "$K" "$R/$V" "$EXP" "$Y/meas" meas < /dev/null 2>&1 | tail -1
      fi ) > "$Y/verdict.txt"
    [ -s "$Y/verdict.txt" ] && break
    [ -f "$Y/meas/env/run.log" ] && break   # vvp ran (killed or crashed): not a lock timeout
    log "fresh vvp $r META $m: empty verdict, try $try ($(tail -1 "$Y/meas/xray.log" 2>/dev/null | cut -c1-120))"
    [ $try -lt 3 ] && { rm -rf "$Y/meas"; sleep 30; }
  done
  cp "$Y/meas/env/run.log" "$Y/run.log" 2>/dev/null
  brform "$Y/run.log" > "$Y/benchres.txt"
  find "$Y/meas" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' \) -delete 2>/dev/null
  find "$Y/meas" -type d -name fid -prune -exec rm -rf {} + 2>/dev/null
  if [ ! -s "$Y/run.log" ]; then echo "failed: no vvp run.log ($(head -1 "$Y/verdict.txt" | cut -c1-120))" > "$Y/class.txt"; return; fi
  lk=$(logok "$Y/run.log")
  if [ "$lk" = ok ]; then echo ran > "$Y/class.txt"
  else
    echo "cut: $lk$( [ "$lim" -gt 0 ] && [ "$(date +%s)" -ge "$((DL - 5))" ] && echo ' (GS_DEADLINE)')" > "$Y/class.txt"
    mv "$Y/verdict.txt" "$Y/verdict.cut.txt"   # not a verdict the edge replay may read
  fi
}
# pfxcmp GENLINES REFLINES: the generator's lines must be the reference's first lines (a refused run, audit T268 4b)
pfxcmp() { python3 - "$1" "$2" <<'PY'
import sys
g = open(sys.argv[1], errors='replace').read().splitlines(); r = open(sys.argv[2], errors='replace').read().splitlines()
for i, l in enumerate(g):
    if i >= len(r) or r[i] != l:
        print('line %d differs' % (i + 1)); sys.exit()
print('same %d' % len(g))
PY
}
row() {   # row RUNG META STATUS DETAIL: rows.tsv (rung meta status gen_verdict ref_verdict gen_cpu_s vvp_cpu_s detail)
  local r=$1 m=$2 rvl
  if [ "$LAD" = 1 ]; then rvl=$(head -1 "$O/v/${r}_m$m/verdict.txt" 2>/dev/null | cut -c1-160)
  else rvl=$(sed -n "s/^verdict ${r}_m$m //p" "$REF" | cut -c1-160); fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$r" "$m" "$3" "$(head -1 "$O/g/${r}_m$m/verdict.txt" 2>/dev/null | cut -c1-160)" "$rvl" \
    "$(grep -P "^run:${r}_m$m\t" "$O/cost.tsv" | tail -1 | cut -f3)" "$(grep -P "^vvp:${r}_m$m\t" "$O/cost.tsv" | tail -1 | cut -f3)" "$4" >> "$O/rows.tsv"
}
cmprun() {   # cmprun RUNG META -> a rows.tsv line; counts
  local r=$1 m=$2 X=$O/g/$1_m$2 Y=$O/v/$1_m$2 gc yc rv rb gv gb st dt="" p rr gr
  gc=$(cat "$X/class.txt" 2>/dev/null || echo "failed: no run")
  # the reference: complete?  (audit T268 4c: a cut-short reference is refused, never compared)
  if [ "$LAD" = 1 ]; then
    yc=$(cat "$Y/class.txt" 2>/dev/null || echo "failed: no fresh vvp")
    case "$yc" in
      ran) ;;
      cut*) NX=$((NX + 1)); note "run ${r}_m$m: the fresh vvp reference is cut short ($yc): refused as a reference"; row "$r" "$m" REF-CUT-SHORT "$yc"; return;;
      *) NT=$((NT + 1)); note "run ${r}_m$m: TOOL-FAILED, the fresh vvp reference failed ($yc)"; row "$r" "$m" TOOL-FAILED "vvp $yc"; return;;
    esac
  else
    p=$(sed -n "s/^complete ${r}_m$m //p" "$REF")
    case "$p" in
      ""|yes) ;;
      *) NX=$((NX + 1)); note "run ${r}_m$m: the reference run is cut short ($p): refused as a reference"; row "$r" "$m" REF-CUT-SHORT "ref $p"; return;;
    esac
  fi
  case "$gc" in
    ran)
      if [ "$LAD" = 1 ]; then
        # the whole log, the verdict and the benchres against the fresh vvp's
        if cmp -s "$X/run.log" "$Y/run.log" && cmp -s "$X/verdict.txt" "$Y/verdict.txt" && cmp -s "$X/benchres.txt" "$Y/benchres.txt"; then st=SAME
        else st=DIFFERS; dt="log $(cmp "$X/run.log" "$Y/run.log" 2>&1 | head -1 | sed 's/.* //'), verdict $(cmp -s "$X/verdict.txt" "$Y/verdict.txt" && echo same || echo differs), benchres $(cmp -s "$X/benchres.txt" "$Y/benchres.txt" && echo same || echo differs)"; fi
      else
        rv=$(sed -n "s/^run ${r}_m$m verdict_md5 \([^ ]*\) .*/\1/p" "$REF"); rb=$(sed -n "s/^run ${r}_m$m .* benchres_md5 \([^ ]*\) .*/\1/p" "$REF")
        gv=$(md5sum < "$X/verdict.txt" | cut -d' ' -f1); gb=$(md5sum < "$X/benchres.txt" | cut -d' ' -f1)
        if [ -n "$rv" ] && [ "$rv" = "$gv" ] && [ "$rb" = "$gb" ]; then st=SAME
        else st=DIFFERS; dt="verdict $([ "$rv" = "$gv" ] && echo same || echo differs), benchres $([ "$rb" = "$gb" ] && echo same || echo differs)"; fi
      fi;;
    refused*)
      # the lines the generator printed before it refused must be the reference's first lines (audit T268 4b)
      if [ "$LAD" = 1 ]; then p=$(pfxcmp "$X/run.log" "$Y/run.log")
      elif grep -q "^blines ${r}_m$m " "$REF"; then
        sed -n "s/^blines ${r}_m$m [0-9]* *//p" "$REF" | tr ' ' '\n' | grep . > "$X/ref_blines.txt"
        grep -E '^(BENCHRES|MEMPORT|RUNT)' "$X/run.log" | while IFS= read -r l; do printf '%s\n' "$l" | md5sum | cut -c1-8; done > "$X/gen_blines.txt"
        p=$(pfxcmp "$X/gen_blines.txt" "$X/ref_blines.txt")
        # RAMB18 lines before the refusal: no more than the reference's whole run printed
        rr=$(sed -n "s/^run ${r}_m$m .* ramb18 \([0-9]*\).*/\1/p" "$REF"); gr=$(grep -c '^RAMB18' "$X/run.log")
        [ -n "$rr" ] && [ "$gr" -gt "$rr" ] && p="RAMB18 lines $gr > the reference's $rr"
      else p="no-line-md5s-in-the-reference"; fi
      case "$p" in
        same*) st=REFUSED; dt="${gc}; ${p#same } line(s) before it = the reference's";;
        no-line*) st=REFUSED; dt="${gc}; lines before it NOT comparable ($p)";;
        *) st=DIFFERS; dt="${gc}; before the refusal: $p";;
      esac;;
    *) st=FAILED; dt=$gc;;
  esac
  case $st in
    SAME) NS=$((NS + 1));;
    DIFFERS) ND=$((ND + 1)); note "run ${r}_m$m DIFFERS: $dt (gen: $(head -1 "$X/verdict.txt" 2>/dev/null | cut -c1-120))";;
    REFUSED) NN=$((NN + 1)); note "run ${r}_m$m: generator refused at run time: $dt";;
    FAILED) NF=$((NF + 1)); note "run ${r}_m$m: generator FAILED: $dt";;
  esac
  row "$r" "$m" $st "$dt"
}
: > "$O/rows.tsv"
TB=${GS_TB:-}; TBV=""
# which runs: skip (never judged by the reference search) or do; a rung not built makes its runs NO-CHECK / FAILED
TODO=()
for rm_ in "${RUNS[@]}"; do
  read -r r m <<< "$rm_"
  vref=$(sed -n "s/^verdict ${r}_m$m //p" "$REF")
  case "$vref" in
    "STOPPED (cut-short"*)   # suite/cut_short.tsv (gen_x7): a vvp stopped by hand; its kept row was used as a verdict
      if [ "$LAD" != 1 ]; then NX=$((NX + 1)); note "run ${r}_m$m: the reference run is cut short (suite/cut_short.tsv): refused as a reference"; row "$r" "$m" REF-CUT-SHORT "ref STOPPED (cut-short vvp run, suite/cut_short.tsv)"; continue; fi;;
      # GS_LADDER=1: the fresh vvp is the reference; the run is done like any judged run
    STOPPED*|MKRUNG-FAILED*) NK=$((NK + 1)); note "run ${r}_m$m skipped: the reference search never judged it ('$(echo "$vref" | cut -c1-60)')"; continue;;
  esac
  if [ "$LAD" != 1 ] && [ -z "$vref" ] && ! grep -q "^complete ${r}_m$m " "$REF"; then
    NX=$((NX + 1)); note "run ${r}_m$m: the reference's verdict is empty (a killed judge): refused as a reference"; row "$r" "$m" REF-CUT-SHORT "empty stored verdict"; continue
  fi
  if [ ! -f "$O/g/$r/ok" ]; then
    if [ -f "$O/g/$r/failed.txt" ]; then NF=$((NF + 1)); row "$r" "$m" FAILED "rung: $(cat "$O/g/$r/failed.txt")"
    else NN=$((NN + 1)); row "$r" "$m" NO-CHECK "rung: $(cat "$O/g/$r/nocheck.txt" 2>/dev/null)"; fi
    continue
  fi
  TODO+=("$rm_")
done
# ship first (TBATCH below ship comes from it: the fresh vvp's when GS_LADDER=1, as edge_task.sh takes it from its judge)
if [ -z "$TB" ] && [ -f "$O/g/ship/ok" ]; then
  if [ "$LAD" = 1 ]; then
    tm vvp:ship_m0 vvprun ship 0 1200000 & VP=$!
    runone ship 0 1200000; wait $VP
    [ "$(cat "$O/v/ship_m0/class.txt" 2>/dev/null)" = ran ] && TBV=$(tbatch "$O/v/ship_m0/benchres.txt")
    [ "$(cat "$O/g/ship_m0/class.txt" 2>/dev/null)" = ran ] && TB=$(tbatch "$O/g/ship_m0/benchres.txt")
    if [ -n "$TBV" ]; then [ -z "$TB" ] || [ "$TB" = "$TBV" ] || note "TBATCH from the generator's ship $TB, from vvp's $TBV: vvp's used"; TB=$TBV; fi
  else
    runone ship 0 1200000
    [ "$(cat "$O/g/ship_m0/class.txt" 2>/dev/null)" = ran ] && TB=$(tbatch "$O/g/ship_m0/benchres.txt")
  fi
fi
log "TBATCH below ship: ${TB:-none} (GS_TB ${GS_TB:-unset})"
# the generator's runs one after another (seconds each); the fresh vvp runs J at a time (minutes to hours each)
for rm_ in "${TODO[@]}"; do
  read -r r m <<< "$rm_"
  [ -f "$O/g/${r}_m$m/class.txt" ] && continue
  if [ "$r" = ship ]; then tb=1200000; else tb=$TB; fi
  [ -n "$tb" ] || continue
  runone "$r" "$m" "$tb"
done
if [ "$LAD" = 1 ]; then
  for rm_ in "${TODO[@]}"; do
    read -r r m <<< "$rm_"
    [ -f "$O/v/${r}_m$m/class.txt" ] && continue
    if [ "$r" = ship ]; then tb=1200000; else tb=$TB; fi
    [ -n "$tb" ] || continue
    tm "vvp:${r}_m$m" vvprun "$r" "$m" "$tb" &
    sleep 1
    while [ "$(jobs -rp | wc -l)" -ge "$J" ]; do sleep 5; done
  done
  wait
fi
for rm_ in "${TODO[@]}"; do
  read -r r m <<< "$rm_"
  if [ ! -f "$O/g/${r}_m$m/class.txt" ]; then NN=$((NN + 1)); row "$r" "$m" NO-CHECK "no ship run to set TBATCH from"; continue; fi
  cmprun "$r" "$m"
done
log "runs: $NS same, $ND differ, $NN refused / not checked, $NF failed, $NT tool-failed, $NX reference cut short, $NK skipped; TBATCH below ship $TB"

# 4'. GS_LADDER=1: rows.tsv's stored verdicts against the fresh vvp's (a record of the reference, not of the generator)
SR=""
if [ "$LAD" = 1 ]; then
  ss=0; sd=0; sdl=""
  for rm_ in "${TODO[@]}"; do
    read -r r m <<< "$rm_"; [ "$(cat "$O/v/${r}_m$m/class.txt" 2>/dev/null)" = ran ] || continue
    if [ "$(head -1 "$O/v/${r}_m$m/verdict.txt" | cut -c1-160)" = "$(sed -n "s/^verdict ${r}_m$m //p" "$REF")" ]; then ss=$((ss + 1))
    else
      sd=$((sd + 1)); kc=""; case "$(sed -n "s/^verdict ${r}_m$m //p" "$REF")" in "STOPPED (cut-short"*) kc=known-cut-short;; esac
      sdl="$sdl,${r}_m$m${kc:+($kc)}"
      note "stored row ${r}_m$m '$(sed -n "s/^verdict ${r}_m$m //p" "$REF" | cut -c1-80)' differs from the fresh vvp's '$(head -1 "$O/v/${r}_m$m/verdict.txt" | cut -c1-80)'${kc:+ ($kc: suite/cut_short.tsv)}"
    fi
  done
  SR=" stored=same:$ss/differs:$sd${sdl:+[${sdl#,}]}"
fi

# 5. the edge from the generator's verdicts (and, GS_LADDER=1, from the fresh vvp's: both replays must agree)
if [ -n "$SEL" ]; then echo "edge_same=split (GS_RUNSEL: gs_merge.py replays the edge over the route's tasks)" > "$O/edge.txt"
elif [ "$LAD" = 1 ]; then
  python3 "$SU/edge_from.py" "$REF" "$O/g" > "$O/edge_gen.txt" 2>&1; e1=$?
  python3 "$SU/edge_from.py" "$REF" "$O/v" > "$O/edge_vvp.txt" 2>&1; e2=$?
  eg=$(sed -n 's/^gen //p' "$O/edge_gen.txt"); ev=$(sed -n 's/^gen //p' "$O/edge_vvp.txt")
  { echo "gen $eg"; echo "vvp $ev"; echo "stored $(sed -n 's/^ref //p' "$O/edge_vvp.txt")"
    if [ "$e1" != 0 ] || [ "$e2" != 0 ] || [ -z "$eg" ] || [ -z "$ev" ]; then echo "edge_same=error"
    elif echo "$eg $ev" | grep -q 'status=INCOMPLETE'; then echo "edge_same=incomplete"
    elif [ "$eg" = "$ev" ]; then echo "edge_same=yes"; else echo "edge_same=no"; fi
    echo "stored_edge=$(sed -n 's/^edge_same=//p' "$O/edge_vvp.txt")"; } > "$O/edge.txt"
  SR="$SR stored_edge=$(sed -n 's/^stored_edge=//p' "$O/edge.txt")"
else
  python3 "$SU/edge_from.py" "$REF" "$O/g" > "$O/edge.txt" 2>&1 || echo "edge_same=error" >> "$O/edge.txt"
fi
ES=$(sed -n 's/^edge_same=\([a-z]*\).*/\1/p' "$O/edge.txt" | tail -1); ES=${ES:-error}
log "edge: $(tr '\n' ' ' < "$O/edge.txt")"

# 6b. the trace windows: fresh vvp against the generator, same netlist, same plusargs
TI=0; TD=0; TN=0; TF=0; TRL=""
for r in "${TRR[@]}"; do
  W=$O/g/$r; Y=$W/trace; mkdir -p "$Y"
  # no trace window starts more than 20 min past GS_DEADLINE (the task must still write its result inside its time)
  if [ "$DL" -gt 0 ] && [ "$(date +%s)" -gt $((DL + 1200)) ]; then TN=$((TN + 1)); note "trace $r not run: past GS_DEADLINE + 20 min"; TRL="$TRL $r:not-run(deadline)"; continue; fi
  [ -f "$W/ok" ] && [ -s "$O/g/${r}_m0/benchres.txt" ] || { TN=$((TN + 1)); continue; }
  [ "$(cat "$O/g/${r}_m0/class.txt" 2>/dev/null)" = ran ] || { TN=$((TN + 1)); note "trace $r not run: its META-0 run did not run to its end ($(cut -c1-80 "$O/g/${r}_m0/class.txt" 2>/dev/null))"; continue; }
  tb=1200000; [ "$r" = ship ] || tb=$TB
  A=0
  if [ "$r" != ship ]; then   # the start of the first failing batch (the generator's run; = the reference's when SAME)
    A=$(python3 - "$O/g/${r}_m0/run.log" "$EXP" <<'PY'
import re, sys
exp = open(sys.argv[2]).read().split(); prev = 0; out = None
for l in open(sys.argv[1]):
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); j = int(d["batch"]); t = int(d.get("t", "0"))
        if out is None and (j >= len(exp) or d.get("odata") != exp[j] or d.get("completed") != d.get("n") or "HANG" in l):
            out = prev
        prev = t
print(out if out is not None else 0)
PY
)
  fi
  Bp=$((A + TRPS))
  trv() {
    ( cd "$W/env" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o "$Y/dump.vvp" \
        "$PS/tb_ps.v" netlist_split.v "$G/prims.v" "$PS/ps7_bench.v" "$SU/zz_dump2.v" > "$Y/iverilog.log" 2>&1 ) || return 1
    ( cd "$Y" && vvp -n dump.vvp $(gargs x "$tb" 0) +DUMP_FROM=$A +DUMP_TO=$Bp > vvp.log 2>&1 )
  }
  tm "trace-vvp:$r" trv || { TF=$((TF + 1)); note "trace $r: TOOL-FAILED, the vvp side did not finish ($(tail -1 "$Y/iverilog.log" 2>/dev/null | cut -c1-120))"; TRL="$TRL $r[$A,$Bp]:TOOL-FAILED(vvp)"; continue; }
  # the change budget: cmp_trace.py keeps every change of both sides in memory (measured 0.23 kB per change per side,
  # 915 MB for 4 M; gensuite_c/6's 3 us d5 window in an event storm, ~46 M changes per us, was OOM-killed in a 32G job).
  # The compared window ends at the last whole time step before GS_TRACE_MAXCH vvp-side changes (default 40 M: ~9 GB);
  # the generator's trace is then made to the same end
  Bc=$(awk -v b="$Bp" -v mx="$TRMAX" 'd && /^#/ {t = substr($0, 2) + 0; if (t > b) exit; if (n >= mx) {print t - 1; exit}; next}
                                      d && /^[01xzXZ]/ {n++} /^\$enddefinitions/ {d = 1}' "$Y/dump2.vcd")
  if [ -n "$Bc" ] && [ "$Bc" -gt "$A" ]; then note "trace $r: window [$A, $Bp] cut to [$A, $Bc] by GS_TRACE_MAXCH=$TRMAX vvp-side changes"; Bp=$Bc; fi
  tm "trace-gen:$r" bash -c "cd '$Y' && '$(cat "$W/bin.txt")' -d '$W/gen/delays.bin' $(gargs x "$tb" 0 | sed 's/+TEND=[0-9]*/+TEND='$((Bp / 1000 + 2))'/') -trace gen.trace -trace-from $A -trace-end $Bp > gen.log 2> gen.err"
  if [ "$GM" = faithful ]; then
    python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/gen.trace" "$Bp" > "$Y/cmp_n.txt" 2>&1; c1=$?; cp "$Y/cmp_n.txt" "$Y/cmp_f.txt"; c2=$c1
    TL1="default (faithful), every net"; TL2="-faithful: the default, same run"
  else
    tm "trace-faithful:$r" bash -c "cd '$Y' && '$(cat "$W/bin.txt")' -d '$W/gen/delays.bin' -faithful $(gargs x "$tb" 0 | sed 's/+TEND=[0-9]*/+TEND='$((Bp / 1000 + 2))'/') -trace genf.trace -trace-from $A -trace-end $Bp > genf.log 2> genf.err"
    ONLY_N=1 python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/gen.trace" "$Bp" > "$Y/cmp_n.txt" 2>&1; c1=$?
    python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/genf.trace" "$Bp" > "$Y/cmp_f.txt" 2>&1; c2=$?
    TL1="default (collapsed), ONLY_N=1"; TL2="-faithful, every net"
  fi
  # a comparator that did not finish (no IDENTICAL / DIFFERENT last line: OOM, crash) is TOOL-FAILED, not DIFFERENT
  t1=$(tail -1 "$Y/cmp_n.txt"); t2=$(tail -1 "$Y/cmp_f.txt")
  if [ "$c1" != 0 ] || [ "$c2" != 0 ] || ! echo "$t1" | grep -qx 'IDENTICAL\|DIFFERENT' || ! echo "$t2" | grep -qx 'IDENTICAL\|DIFFERENT'; then
    TF=$((TF + 1)); note "trace $r [$A, $Bp]: TOOL-FAILED, cmp_trace.py rc $c1/$c2, last lines '$(echo "$t1" | cut -c1-60)' / '$(echo "$t2" | cut -c1-60)'"
    TRL="$TRL $r[$A,$Bp]:TOOL-FAILED(cmp)"; continue
  fi
  { echo "$TL1: $(head -1 "$Y/cmp_n.txt")"; sed -n '2,6p' "$Y/cmp_n.txt"; echo "$TL2: $(head -1 "$Y/cmp_f.txt")"; sed -n '2,6p' "$Y/cmp_f.txt"
    [ "$t1" = IDENTICAL ] && [ "$t2" = IDENTICAL ] && echo IDENTICAL || echo DIFFERENT; } > "$Y/cmp.txt"
  # the fresh vvp's bench lines inside the window are the generator's first ones (and the reference's, when SAME)
  nv=$(grep -c '^BENCHRES' "$Y/vvp.log"); bl=same
  [ "$(grep '^BENCHRES' "$Y/vvp.log")" = "$(grep '^BENCHRES' "$O/g/${r}_m0/run.log" | head -"$nv")" ] || bl=differs
  [ "$nv" = 0 ] && bl=none
  c=$(tail -1 "$Y/cmp.txt"); TRL="$TRL $r[$A,$Bp]:$c/bench-lines-$bl"
  if [ "$c" = IDENTICAL ] && [ "$bl" != differs ]; then TI=$((TI + 1)); else TD=$((TD + 1)); note "trace $r [$A, $Bp] ps: $(grep -v '^IDENTICAL$\|^DIFFERENT$' "$Y/cmp.txt" | tr '\n' ' ' | cut -c1-400) bench lines in the window: $bl"; fi
  log "trace $r [$A, $Bp]: $(head -1 "$Y/cmp_n.txt") / faithful: $(head -1 "$Y/cmp_f.txt") -> $c; vvp bench lines in the window ($nv): $bl"
done

# result
CPU=$(awk -F'\t' '{u += $3 + $4} END {printf "%.0f", u}' "$O/cost.tsv")
ph() { awk -F'\t' -v p="$1" 'index($1, p) == 1 {u += $3 + $4} END {printf "%.0f", u}' "$O/cost.tsv"; }
NALL=$((NS + ND + NN + NF + NX + NT))
SUM="level=full ref=$RSRC runs=$NS/$NALL differ=$ND refused=$NN failed=$NF toolfail=$NT refcut=$NX skipped=$NK bins_reused=${BRU:-0} rungs_nocheck=$NC rungs_failed=$NCF edge_same=$ES$SR traces=$TI/${#TRR[@]}$TRL bins=$(ls -d "$O"/bin/*/ 2>/dev/null | wc -l) cpu_s=$CPU rebuild_s=$(ph rebuild) mkrung_s=$(ph mkrung) env_s=$(ph env) gen_s=$(ph gen) gcc_s=$(ph gcc) runs_s=$(ph run:) vvp_s=$(ph vvp:) trace_vvp_s=$(ph trace-vvp) trace_gen_s=$(ph trace-gen) ke_iter_s=$(ph ke_iter)"
SUM="$SUM trace_gen_faithful_s=$(ph trace-faithful) gen_mode=$GM${SEL:+ runsel=${SEL// /,}} tbatch=${TB:-none}"
if [ "$ND" -gt 0 ] || [ "$TD" -gt 0 ] || [ "$ES" = no ]; then ST=DIFFERS
elif [ "$NF" -gt 0 ] || [ "$NCF" -gt 0 ]; then ST=FAILED
elif [ "$NT" -gt 0 ] || [ "$TF" -gt 0 ] || [ "$ES" = error ]; then ST=TOOL-FAILED
elif [ "$NX" -gt 0 ]; then ST=REF-CUT-SHORT
elif [ "$NN" -gt 0 ] || [ "$NC" -gt 0 ] || [ "$TN" -gt 0 ] || { [ "$ES" != yes ] && [ "$ES" != split ]; } || [ "$NS" = 0 ]; then ST=NO-CHECK
else ST=SAME; fi
RS=""; [ "$ST" = SAME ] || RS=" reason=$(head -3 "$NOTE" | tr ' \n' '_;' | cut -c1-300)"
fin "$ST" "$SUM$RS"
