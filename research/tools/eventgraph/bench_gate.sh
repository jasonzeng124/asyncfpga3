#!/usr/bin/env bash
# bench_gate.sh HWDIR DESIGN WORK VECFILE EXPFILE COL -- one full-stack correctness run of a bench route at one corner:
#   COL = max (SLOW_MAX) | min (FAST_MIN) | worst (delay chains 0.21, CARRY4/F7F8/FF and the RAMB18E1 1, rest 0.288, + M scatter:
#   region 0.02, wire 0.126, the measured residual -- JOURNAL 2026-11-04 00:24 / 2026-11-05 00:09)
#   | draw:K (one draw of the parametric delay model, see the case below; JOURNAL 2026-11-16).
# Netlist decoded from the .bit (fasm_equiv verdict), prjxray SDF, fid, ps7_bench.v FIXED mode, +FCLK_PS=12000
# (83.3 MHz; longer where the bench itself misses 12 ns at this corner: cells/gls/ps/bench_sta.py, below), 2 runs per
# vector.  Verdict: every batch completed 2/2, its runs agreed (mism_st bit 0 clear; added
# 2026-11-16) and odata == EXPFILE line (derived from the C).
# v2 vector files (research/data/suite/bench/README.md: more operand words, arrays behind the host port): a batch
# also FAILS if filling its arrays failed (a BENCHMEM ... FILL FAILED line) or, with +MEMCHECK=1 in GATE_PLUSARGS,
# if any word read back differs.  GATE_MEMEXP=FILE (research/tools/suite/oracle_mem.sh's ORACLE_MEMOUT, the C's final
# array contents per call) adds +MEMDUMP=1 and FAILS a batch whose arrays, read back after it, differ.  GATE_NRUNS
# (default 2) is the runs per batch: a kernel that writes its arrays sees its own writes on the next run, so its
# oracle must be run with the same count (ORACLE_RUNS).
# A `void` line in EXPFILE (oracle_mem.sh: the kernel returns nothing; gen_bench.py completes its call on its control
# results and ODATA reads 0) has no result to compare: that call passes only on its arrays, so only with GATE_MEMEXP.
# Since 2026-11-18 (research/data/suite/ifloop.md): a batch whose SIG (the fold of every run's result) has an x is not a
# pass, and any `RAMB18 ` line in the run (the GLS RAM model's setup / hold violation, or a RAM clock that went x) fails
# the whole run; a clean run's verdict line is unchanged.
# Since 2026-12-10: a batch with mism_st bit 2 (hold_fallback: a transient on the kernel's o_req, captured on the bench's
# timeout) is not a pass (research/data/ceret/fold64_bp/README.md); a clean run's verdict line is unchanged.
# GATE_RUNTS=1 | fail (opt-in, 2026-11-19; unset: the run and the verdict line are byte-identical to before): compile
# cells/gls/ps/gen_runt_mon.py's monitor into the run (build_ps.sh PS_RUNTS=1) and count, on every kernel steer / mux /
# merge / C-element / link enable output (at its driver in the bits-decoded netlist), every pulse narrower than three
# thresholds (GATE_RUNTS_T, default 150,500,1000 ps; a third threshold of 0 = the loop threshold, the run's longest
# kernel C-element loop + WIN/2 + 3 sigma: the widest pulse the gate's runt model can still reject).  The verdict line
# gets a "runts" field (counts, narrowest pulse of any width, longest kernel loop, the nets hit) and runts.txt (per net)
# is written beside run.log.  With GATE_RUNTS=fail a pulse narrower than the LAST threshold on a net of a class in
# GATE_RUNTS_CLASSES (default: every class) fails the run.  Why: the gate's runt model rejects a pulse shorter than the
# receiving C-element's loop, so a select race that fires on every call can pass (research/data/suite/hangs.md section
# 3, research/data/suite/steerrunt/README.md); whether silicon rejects such a pulse is BOARD-QUEUE item 2 (H_RUNT).
# GATE_STOP_FIRST=1 (opt-in, 2026-12-22, research/data/speed/search/earlystop; set by edge_task.sh's rung judges; unset: the
# run and the verdict line are byte-identical to before): the run ends after its first failing batch. The bench
# (research/data/speed/gen/bench.c, +STOPEXP / +STOPMEMEXP) checks each batch as it ends against the verdict's own
# per-batch conditions (and any RAMB18 line so far) and, on the first that fails, prints BENCHSTOP and finishes. The
# verdict below then requires that batch (or the run) to fail by its own code, else "GENSIM-FAILED stop rule ..." (exit 3,
# never a verdict). A passing run is never stopped. A stopped run keeps its FAIL word; its k/n, cycles and batch lists
# count only the batches run, and the line ends "| stopped at batch J, its first failing batch (GATE_STOP_FIRST): WHY".
# Not on for bench_gate's other callers: the sizer (trim_shrink.sh) records a failing draw's k/n.
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4"); EXP=$(readlink -f "$5"); COL=$6
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
. "$G/ps/gls_cache.sh"   # the route's prjxray SDF, made once per route (gls_cache.sh)
# genfast (2026-12-23): with GENSIM_CACHE set (edge_task.sh: one per task, shared by its rungs) the prjxray SDF is also kept
# there under route_key.py's key -- the routed JSON without LUT INITs / BD_TRIM_WAS, the SDF, xray_delay.py, gls_key's
# environment: what xray_delay.py reads, the same on every rung of one route -- so the rungs after the first copy it
# (xray_delay.py: 25-47 s CPU per rung, the largest step of a rung's environment). Unset: gls_cache.sh alone, as before.
if [ ! -f "$XS" ] && [ -n "${GENSIM_CACHE:-}" ]; then
  mkdir -p "$GENSIM_CACHE"
  RK=$( { python3 "$R/research/tools/eventgraph/route_key.py" "$HW/${D}_routed.json" "$HW/$D.sdf" "$G/fid/xray_delay.py"
          printf '%s|' "${XRAY_DB-}" "${XRAY_PART-}" "${XRAY_NEGCTL_WRONG_PIP-}"; } | md5sum | cut -c1-16)
  XC=$GENSIM_CACHE/xray_$RK
  if [ -s "$XC.sdf" ] && [ -s "$XC.log" ]; then
    cp "$XC.sdf" "$XS"; cp "$XC.log" "$W/xray.log"; echo "xray.sdf: the route's ($XC.sdf, route_key $RK)" >> "$W/xray.log"
  else
    gls_xray_sdf "$HW" "$D" "$XS" "$W/xray.log"
    cp "$XS" "$XC.$$.sdf" && cp "$W/xray.log" "$XC.$$.log" && mv "$XC.$$.log" "$XC.log" && mv "$XC.$$.sdf" "$XC.sdf"
  fi
fi
[ -f "$XS" ] || gls_xray_sdf "$HW" "$D" "$XS" "$W/xray.log"
export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
case $COL in
  max) export GLS_SDF_FIELD=max;; min) export GLS_SDF_FIELD=min;;
  worst) python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' 0.21 "$W/chains.band" > /dev/null
         export GLS_SDF_FIELD=band GLS_SDF_BAND=0.288 GLS_SDF_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 \
                GLS_SDF_BAND_INST=@$W/chains.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=1;;
  draw:*) # one draw of the delay model (PROGRAM 2026-11-16, "the board decides"); parameters from the draw number K,
         # written to $W/draw_K.txt. Source of each range: research/data/fid/ring128 (LUT + wire band 0.2877, p05-p95
         # 0.276-0.303) and research/data/aug_kernels (August kernel builds on the board: x 0.211-0.225); the two disagree,
         # so each class gets its own independent band, uniform over [0.20, 0.31]: delay chains, everything else. CARRY4,
         # F7/F8 and FF were never measured: uniform over [0.20, 1.0]. Within-die: setting M (region 0.02, wire 0.126,
         # wire mode; ring128 README), its own seed per draw.
         K=${COL#draw:}
         # DRAW_CARRY=LO,HI (default 0.20,1.0) narrows the CARRY4 / F7F8 / FF range, e.g. 0.8,1.0 for slow-carry draws
         # (2026-11-17: no August board latency pins that band, PROGRAM "where does the board sit"); the other two
         # bands are drawn exactly as in the default, so draw K differs from the default draw K only in that band.
         DC=${DRAW_CARRY:-0.20,1.0}
         read XC XR XK <<< "$(python3 -c "import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); lo,hi=$DC; print(*['%.4f'%v for v in (a, b, lo+u*(hi-lo))])")"
         echo "draw $K chains $XC rest $XR carry/f7f8/ff $XK region 0.02 wire 0.126 seed $K${DRAW_CARRY:+ carry-range $DC}" > "$W/draw_$K.txt"
         python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' $XC "$W/chains_$K.band" > /dev/null
         export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$XK,SELMUX2_1=$XK,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
                GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K;;
  env) # (opt-in) the caller's own GLS_SDF_FIELD / GLS_SDF_BAND / GLS_SDF_BAND_CELL / GLS_SDF_BAND_INST / GLS_SCATTER*
       # as exported, e.g. a replay of formal's adversarial delay assignment (per-instance bands); nothing set here
       [ -n "${GLS_SDF_FIELD:-}" ] || { echo "COL env: export GLS_SDF_FIELD (and the band settings) first"; exit 2; };;
  *) echo "COL?"; exit 2;;
esac
CD=${COL/:/_}
rm -rf "$W/$CD.shadow"; rm -f "$W/$CD.simstamp.txt"   # (b) / (c) below: never a stamp or shadow left by an earlier run here
if [ -n "${GATE_RUNTS:-}" ]; then
  export PS_RUNTS=1; IFS=, read -r RT1 RT2 RT3 <<< "${GATE_RUNTS_T:-150,500,1000}"
fi
# The run is the compiled simulator (research/tools/eventgraph/gensim.sh; research/data/speed/gen), not iverilog + vvp
# (owner 2026-12-21 22:37 UTC: "then vvp leaves the path, with no switch"). build_ps.sh stops after gen.py and the
# monitors (PS_NO_RUN=1: no iverilog, so no compile slot); the split is build_ps.sh's own line (the same netlist_split.v
# and monitors); the generator makes this draw's delay table and the binary for its structure, compiled once per route
# structure into the route's HWDIR/gls_cache/gensim (GENSIM_CACHE: another place, e.g. one cache for an edge task's
# rungs). A simulator crash, gcc failing or a python traceback ends this script with ONE line "GENSIM-FAILED ..." /
# "GENSIM-REFUSED gcc ..." (exit 3), never a verdict.
# Since 2026-12-22 (owner 22:12 UTC, "switch to the compiled simulator NOW"; helper genbar, keep/switch_land):
# (a) vvp FALLBACK, coverage and not a knob ("Routes the generator refuses ... run vvp, and the result line says so"): a
#     netlist the generator refuses BY NAME (gensim.sh build: exit 3, "GENSIM-REFUSED generate: <reason>", no python
#     traceback in gensim.gen.log, not a missing source / structure hash) or a run it refuses by name (exit 4; exit 5 with
#     its "not covered" / "overflows" line: gs_task.sh's refusal()) runs vvp instead, exactly as this script ran it before
#     the switch: build_ps.sh's run image (iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID of tb_ps.v, netlist_split.v,
#     prims.v, the host and the monitors, under compile_slot.sh) and its vvp line, the whole run (vvp's bench has no
#     +STOPEXP: GATE_STOP_FIRST does not stop it). The generator's partial log stays as gensim_refused.log.
# (b) STAMP: WORK/COL.simstamp.txt (beside WORK/COL.build.log, so it outlives a caller's rm of the run directory), ONE line
#     "sim=<SIM> shadow=<SHADOW>" (the verdict line, which callers compare and cut, is unchanged). SIM = `gensim.sh stamp`
#     (gensim@<gen_md5>/<mode>/<commit>, e.g. gensim@81c0ba4c/faithful/a5168e0168) | vvp/fallback(<the refusal line,
#     blanks as _, 160 chars>) | vvp/shadow(<gensim stamp>) (the shadow below differed: the verdict is vvp's);
#     /NEGCTL(...) appended under GENSIM_SHADOW_NEG. SHADOW = - (not chosen) | RUNNING(id_<8 hex>) (while it runs) |
#     SAME(...) | DIFFERS(...) | CUT(...) | TOOL-FAILED(...). Callers put them in their result lines
#     (research/tools/ouredge/edge_task.sh, research/tools/suite/suite_one.sh, research/tools/auto/trim_shrink.sh).
# (c) SHADOW check ("a small fixed share of new-path runs, chosen beforehand by a hash of the run's identity (about 1 in
#     20), also runs vvp and is compared at full level"): the identity is the md5 of netlist_split.v (structure and this
#     draw's / rung's delays), the monitors, the vectors, expected values and arrays (contents, not paths) and the run's
#     plusargs (NRUNS, TBATCH, GATE_PLUSARGS, runt thresholds); not the simulator, not GATE_STOP_FIRST. Chosen when its
#     first 8 hex digits are 0 mod 20, before the run (simstamp.txt says so while it runs). Owner 2026-12-22 23:16 UTC
#     ("Draw shadows only from runs under ~10 s on the generator"): a hash-chosen run is checked only if the generator's
#     whole run took under SHADOW_MAX_S = 10 s of wall time (for a run GATE_STOP_FIRST stopped: the unstopped rerun
#     below, the run vvp would repeat); otherwise shadow=skipped(long) and no vvp is compiled or run (shadow/chosen.txt
#     names the wall). A forced run (GENSIM_SHADOW=force) is checked whatever its wall. The run is then also run by
#     vvp (as (a)) and compared as gs_task.sh v2 GS_LADDER=1 compares a fresh vvp (level=full): run.log byte for byte,
#     the verdict line (this script's verdict code, cut as gs_task.sh cuts it) and the benchres lines; and one net-trace
#     window as gs_task.sh's (iverilog with research/data/speed/gen/suite/zz_dump2.v against the same binary's -trace,
#     research/data/speed/gen/cmp_trace.py on every net of tb_ps.dut at depth 1; window [0, 3 us], or for a failing run
#     from the start of its first failing batch). A run GATE_STOP_FIRST stopped is compared through the same binary and
#     table run again without the stop (its lines before BENCHSTOP must be that run's first lines). vvp is bounded at
#     max(1800 s, 120 x the generator's run): cut there, its lines must be the generator's first lines (CUT, never SAME).
#     DIFFERS: the run's verdict becomes vvp's (run.log = vvp's; the generator's is gen_run.log), the stamp says
#     sim=vvp/shadow(...), and WORK/COL.shadow/ (outside the run directory, so a caller's cleanup keeps it) holds both logs,
#     verdicts, benchres, the trace files and the generator's delay table (delays_gen.bin); edge_task.sh, suite_one.sh and
#     trim_shrink.sh put "shadow=DIFFERS..." in their result lines. Otherwise shadow/ in the run directory keeps the
#     comparison (SAME: without the logs and traces).
#     GENSIM_SHADOW=force (negative controls, tests): this run is chosen whatever its hash; no setting turns the check off.
#     GENSIM_SHADOW_NEG=1 (negative control only; needs GENSIM_SHADOW=force): +1 ps on the ICBUF driving the busiest net
#     of the window (research/data/speed/gen/perturb.py, as gs_task.sh GS_NEG=1) in the generator's table BEFORE the run;
#     the stamp says NEGCTL. The shadow must then say DIFFERS.
case ${GENSIM_SHADOW:-} in ""|force) ;; *) echo "GENSIM_SHADOW=$GENSIM_SHADOW: 'force' is the only setting (the 1-in-20 shadow check cannot be turned off)"; exit 2;; esac
[ "${GENSIM_SHADOW_NEG:-0}" = 0 ] || [ "${GENSIM_SHADOW:-}" = force ] || { echo "GENSIM_SHADOW_NEG=1 needs GENSIM_SHADOW=force"; exit 2; }
TIMEFORMAT='%R %U %S'
tph() { local it=$1 tf rc; shift; tf=$(mktemp "$W/.tm.XXXXXX"); { time "$@" 2>&3 ; } 3>&2 2> "$tf"; rc=$?
  printf '%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/$CD.timing.tsv"; rm -f "$tf"; return $rc; }
rm -f "$W/$CD.timing.tsv"
# the generator reads the monitors present beside the netlist; vvp's run took them from the environment: a monitor file
# left in a reused directory must not join a run that did not ask for it
rm -f "$W/$CD/runt_mon.v" "$W/$CD/mon_gen.v" "$W/$CD/bundle_mon.v" "$W/$CD/kwin_mon.v" "$W/$CD/kwin.txt" "$W/$CD/kwin.tsv"
tph build_ps env PS_NO_RUN=1 "$G/ps/build_ps.sh" "$HW" "$W/$CD" "" bit > "$W/$CD.build.log" 2>&1
cd "$W/$CD"
MON=""; [ -n "${PS_MON_GEN:-}" ] && MON=mon_gen.v; [ "${PS_BUNDLE:-0}" = 1 ] && MON="$MON bundle_mon.v"
# the kernel-window monitor, on every run (owner 2026-12-22 22:34 UTC: our per-call time is the GLS kernel window; research/
# data/kwin/README.md): cells/gls/ps/gen_kwin_mon.py's kwin_mon.v prints, per call, the kernel request's and done's rise
# times and done's fall after the bench's ack (KWIN / KWTAIL lines in run.log, the same on vvp and the generator); after
# the run kwin.txt holds kwin_sum.py's line (run 1's kwin_call_sum_ps and tail, beside the bench-inclusive lat_call_sum_ns)
# and kwin.tsv the per-batch figures. The verdict line is not changed. A route where the three nets are not found runs
# without it (kwin.txt: kwin_status=no-monitor...).
python3 "$G/ps/gen_kwin_mon.py" . kwin_mon.v > kwin_mon.log 2>&1 && MON="$MON kwin_mon.v"
[ "${PS_RUNTS:-0}" = 1 ] && MON="$MON runt_mon.v"
# THE BENCH'S OWN CLOCK (helper benchclk, 2026-12-23): the bench (cells/hw/gen_bench.py) is test equipment in the same
# fabric, simulated with this corner's delays, and it can miss 12 ns there: twoloops s1 x8 at SLOW_MAX misses on 8 flop
# pins (worst -1095 ps), lat_min[6]'s CE samples a state-decode hazard inside its setup window, and LATMIN read 64 cycles
# short on one run in two (kwin_hr/1). A synchronous circuit is right only at a period its paths meet at that corner, and
# FCLK0 is the test's to choose: the bench runs at bench_sta.py's period -- 12 ns when every bench path meets it (the run
# is then the one this script made before), else the smallest whole ns above the worst path + 10 % -- and gsplit's
# interior check uses the same period. A bench HOLD failure (no period fixes it) is only annotated: gsplit keeps that flop
# at gate level, so the run simulates it as routed, as before. BENCHRES prints fclk_ps;
# cells/gls/ps/kwin_sum.py's bench-inclusive lat uses it. bench_sta.txt in the run directory has the paths.
tph bench_sta python3 "$G/ps/bench_sta.py" "$W/$CD" "$HW/${D}_routed.json" --period 12000 > bench_sta.txt 2>&1 \
  || { echo "GENSIM-FAILED bench_sta.py: $(tail -1 bench_sta.txt | cut -c1-160)"; exit 3; }
BSL=$(grep '^BENCHSTA ' bench_sta.txt | tail -1)
fvb() { echo "$BSL" | sed -n "s/.*\\b$1=\\([-0-9]*\\).*/\\1/p"; }
BENCH_P=$(fvb period_ps); BENCH_HF=$(fvb hold_fail)
[ -n "$BENCH_P" ] && [ -n "$BENCH_HF" ] && [ "$BENCH_P" -ge 12000 ] || { echo "GENSIM-FAILED bench_sta.py: no BENCHSTA period"; exit 3; }
export GSPLIT_PERIOD=$BENCH_P
# ONE period (benchclk v2; audit T272 A1-3c a): gsplit's half-period read, edge read and half drive checks use
# GSPLIT_PERIOD, the model waits PERIOD / 2 at its first edge and the measured half after, and the bench runs at
# +FCLK_PS: all three are BENCH_P, and a split not checked at it, or a run at another period, is a tool failure.
# shellcheck disable=SC2086
tph gsplit python3 "$G/ps/gsplit.py" "$W/$CD" "$HW/${D}_routed.json" netlist_split.v $MON > gsplit.log 2>&1 \
  || { echo "GENSIM-FAILED gsplit.py: $(tail -1 gsplit.log | cut -c1-160)"; exit 3; }
grep -q "^interior timing (GSPLIT_PERIOD $BENCH_P)" netlist_split.v.split.txt \
  || { echo "GENSIM-FAILED gsplit.py: the split was not checked at the bench period $BENCH_P ps"; exit 3; }
rm -rf shadow; rm -f run_baked.vvp gensim_refused.log
VWHY=""   # (a): set to the generator's named refusal, this run is vvp's
BRC=0; GS=$(tph gensim-build "$R/research/tools/eventgraph/gensim.sh" build . netlist_split.v "$HW/gls_cache/gensim" 2>&1) || BRC=$?
echo "$GS" >> "$W/$CD.build.log"; cat timing.tsv >> "$W/$CD.timing.tsv" 2>/dev/null; rm -f timing.tsv
if [ "$BRC" != 0 ]; then
  GL=$(echo "$GS" | tail -1)
  if [ "$BRC" = 3 ] && [[ $GL == "GENSIM-REFUSED generate: "* ]] && ! grep -q '^Traceback' gensim.gen.log 2>/dev/null \
     && ! echo "$GL" | grep -qE '^GENSIM-REFUSED generate: (.* missing$|no structure hash)'; then VWHY=$GL
  else echo "$GL"; exit 3; fi
fi
rm -rf gensim
# GATE_ANNOTATE=1: also run the SDF annotation gate -- research/data/speed/gen/annot_gate.py, the generator's: every arc of
# the route's SDF (routed.sdf, what gen.py read) placed in the split netlist this run simulates (or, for a cell gsplit put in
# the cycle model, accounted cycle level), or named and refused; and annot.sdf checked as iverilog's annotator read it. It
# replaced gate.vvp (cells/gls/tb_gate.v through iverilog + vvp, 2026-12-22 helper gen_annot), which saw only gen.py's
# rewrite. annotate.log as before: one "SDF WARNING:" line per refused arc (50 per class at most), a GENANNOT summary,
# ANNOTATE_DONE when the gate ran to the end (CLAUDE.md: ANNOTATE_DONE with no SDF warning or error); the verdict line says
# which and counts the SDF warning lines as before (the GENANNOT line has the count of refused arcs). No vvp, no knob that
# brings it back.
ANN=""
if [ "${GATE_ANNOTATE:-0}" = 1 ]; then
  python3 "$R/research/data/speed/gen/annot_gate.py" . netlist_split.v netlist_split.v.class.tsv > annotate.log 2>&1 || true
  ANN=" | annotate $(grep -q ANNOTATE_DONE annotate.log && echo DONE || echo MISSING) sdf-warn/err $(grep -ciE 'SDF (WARNING|ERROR)' annotate.log || true)"
fi
[ "$BENCH_P" = 12000 ] || ANN="$ANN | bench period $BENCH_P ps ($(fvb setup_fail) bench pin(s) miss 12 ns at this corner, worst $(fvb worst_setup_ps) ps: bench_sta.txt)"
[ "$BENCH_HF" = 0 ] || ANN="$ANN | BENCH HOLD FAIL $BENCH_HF pin(s), worst $(fvb worst_hold_ps) ps (bench_sta.txt): no period fixes it; simulated as routed (gsplit gate level)"
# +TEND (ns) is only a backstop: every batch is bounded by TBATCH. 2 s keeps the bound this flow always had in effect:
# the earlier 3 / 20 / 200 ms values overflowed tb_ps.v's 32-bit product to a negative delay and never fired (audit T182).
# run.log is the simulator's stdout, as vvp's (whose stderr is empty on a normal run); the generator's own stderr (its
# "gensim: N events ..." summary, a refusal's reason) goes to gensim.err
# GATE_PLUSARGS: e.g. +META_INIT=0; GATE_TBATCH: ns per batch before HANG (default 1200000; preload runs, research/tools/preload)
# shellcheck disable=SC2206
PA=(+FCLK_PS=$BENCH_P +MODE=1 +NRUNS=${GATE_NRUNS:-2} +VECFILE="$VEC" ${GATE_MEMEXP:+"+MEMDUMP=1"} +TBATCH=${GATE_TBATCH:-1200000} +TEND=2000000000 ${GATE_PLUSARGS:-} ${GATE_RUNTS:+"+RUNT_T1=$RT1" "+RUNT_T2=$RT2" "+RUNT_T3=$RT3"})
STOPA=(); if [ "${GATE_STOP_FIRST:-0}" = 1 ]; then STOPA=("+STOPEXP=$EXP"); [ -n "${GATE_MEMEXP:-}" ] && STOPA+=("+STOPMEMEXP=$(readlink -f "$GATE_MEMEXP")"); fi
export GENSIM_BENCH_SRC=$G/ps/$PS_HOST GENSIM_TB_SRC=$G/ps/tb_ps.v
TRPS=3000000; TRMAX=40000000   # the shadow's trace window (ps) and its change budget (gs_task.sh's GS_TRACE_PS / GS_TRACE_MAXCH)
SHADOW_MAX_S=10                 # a hash-chosen shadow only for a generator run under this wall (owner 23:16 UTC); not a knob
longrun() {   # longrun ITEM: rc 0 (and SHW=skipped(long)) when this run is hash-chosen and timing.tsv's ITEM took >= SHADOW_MAX_S
  local w; w=$(awk -F'\t' -v i="$1" '$1 == i {w = $2} END {print w + 0}' "$W/$CD.timing.tsv")
  [ "$SHSEL" = 1 ] && awk -v w="$w" -v m="$SHADOW_MAX_S" 'BEGIN {exit !(w >= m)}' || return 1
  echo "skipped: the generator's $1 took $w s >= $SHADOW_MAX_S s (owner 23:16 UTC: shadows only from runs under ~10 s); no vvp run" >> shadow/chosen.txt
  SHW="skipped(long)"; return 0
}
vvp_image() {   # (a) / (c): build_ps.sh's run image, as it compiled it before the switch (bench_gate.sh ran it under compile_slot.sh)
  [ -s run_baked.vvp ] && return 0
  # shellcheck disable=SC2086
  "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o run_baked.vvp "$G/ps/tb_ps.v" \
      netlist_split.v "$G/prims.v" "$G/ps/$PS_HOST" $MON > vvp_build.log 2>&1 || true
  [ -s run_baked.vvp ]
}
named() { grep -v '^\s*$' "$1" 2>/dev/null | grep -v '^gensim: ' | tail -1 | grep -qE '(not covered\)?|overflows)$'; }   # gs_task.sh's
logok() { python3 - "$1" <<'PX'
import re, sys   # gs_task.sh's logok: a whole bench log ("$finish called"; BENCHSUMMARY batches=N with N BENCHRES lines)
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
PX
}
pfx() { python3 - "$1" "$2" <<'PX'
import sys   # gs_task.sh's pfxcmp: the lines of $1 must be the first lines of $2
g = open(sys.argv[1], errors='replace').read().splitlines(); r = open(sys.argv[2], errors='replace').read().splitlines()
for i, l in enumerate(g):
    if i >= len(r) or r[i] != l:
        print('line %d differs' % (i + 1)); sys.exit()
print('same %d' % len(g))
PX
}
brform() { { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$1"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$1")"; } 2>/dev/null; }
EQV=$(grep -o 'VERDICT: [A-Z_ ]*' fid/equiv.txt | head -1)
vline() {   # vline LOG: this script's verdict line on LOG (the code below, cut as gs_task.sh cuts it), run in shadow/
  ( cd shadow && { python3 verdict.py "$EXP" "$1" "$EQV" "${GATE_MEMEXP:-}" "$ANN" ${GATE_RUNTS:+"$GATE_RUNTS" "${GATE_RUNTS_CLASSES:-}"} 2>&1 || true; } | tail -1 )
}
shadow() {   # (c) -> SHW; evidence in shadow/
  local S=shadow c lim gw A Bp Bc lk p t1 nv bl dt=""
  awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$R/research/tools/eventgraph/bench_gate.sh" > $S/verdict.py
  grep -q 'print("%s %d/%d cycles %d %s%s%s"' $S/verdict.py || { SHW="TOOL-FAILED(verdict_code_not_found)"; return; }
  # the generator's whole run: this one, or (stopped by GATE_STOP_FIRST) the same binary and table again without the stop
  if grep -q '^BENCHSTOP ' run.log; then
    tph shadow-gensim "$R/research/tools/eventgraph/gensim.sh" run . "${PA[@]}" > $S/gen.log 2> $S/gen.err \
      || { SHW="TOOL-FAILED(gensim_rerun_without_the_stop_rc_$?)"; return; }
    longrun shadow-gensim && return
    sed '/^BENCHSTOP /,$d' run.log > $S/gen_stopped_head.log; p=$(pfx $S/gen_stopped_head.log $S/gen.log)
    [[ $p == same* ]] || dt=",stopped_run_not_the_whole_run's_prefix_($(echo "$p" | tr ' ' '_'))"
  else cp run.log $S/gen.log; fi
  [ "$(logok $S/gen.log)" = ok ] || { SHW="TOOL-FAILED(generator_log_not_complete:_$(logok $S/gen.log))"; return; }
  vvp_image || { SHW="TOOL-FAILED(run_baked.vvp_not_built:_$(tail -1 vvp_build.log | tr -s ' \t' '__' | cut -c1-80))"; return; }
  gw=$(awk -F'\t' '($1 == "run" || $1 == "shadow-gensim") && $2 > w {w = $2} END {printf "%d", w + 0.5}' "$W/$CD.timing.tsv")
  lim=$((120 * gw)); [ "$lim" -ge 1800 ] || lim=1800
  tph shadow-vvp timeout -k 30 "$lim" vvp run_baked.vvp "${PA[@]}" > $S/vvp.log 2>&1 || true
  lk=$(logok $S/vvp.log)
  if [ "$lk" != ok ]; then
    p=$(pfx $S/vvp.log $S/gen.log)
    if [[ $p == same* ]]; then SHW="CUT(vvp_${lk}_after_${lim}s:_its_${p#same }_lines_=_the_generator's_first)"
    else SHW="DIFFERS(vvp_cut_after_${lim}s,_its_log_$(echo "$p" | tr ' ' '_'))"; fi
    return
  fi
  vline gen.log > $S/gen.verdict; vline vvp.log > $S/vvp.verdict; brform $S/gen.log > $S/gen.benchres; brform $S/vvp.log > $S/vvp.benchres
  cmp -s $S/gen.log $S/vvp.log || dt="$dt,log_line_$( { cmp $S/gen.log $S/vvp.log 2>&1 || true; } | head -1 | sed 's/.* //')"
  cmp -s $S/gen.verdict $S/vvp.verdict || dt="$dt,verdict"
  cmp -s $S/gen.benchres $S/vvp.benchres || dt="$dt,benchres"
  # the trace window: [0, 3 us], or from the start of the first failing batch (gs_task.sh's)
  A=$(python3 - $S/gen.log "$EXP" <<'PX'
import re, sys
exp = open(sys.argv[2]).read().split(); prev = 0; out = None
for l in open(sys.argv[1]):
    if l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); j = int(d["batch"]); t = int(d.get("t", "0"))
        if out is None and (j >= len(exp) or d.get("odata") != exp[j] or d.get("completed") != d.get("n") or "HANG" in l):
            out = prev
        prev = t
print(out if out is not None else 0)
PX
)
  Bp=$((A + TRPS))
  # shellcheck disable=SC2086
  if ! "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o $S/dump.vvp "$G/ps/tb_ps.v" \
      netlist_split.v "$G/prims.v" "$G/ps/$PS_HOST" $MON "$R/research/data/speed/gen/suite/zz_dump2.v" > $S/dump_build.log 2>&1 \
      || [ ! -s $S/dump.vvp ]; then
    SHW="TOOL-FAILED(trace:_dump.vvp_not_built${dt:+;_already_differs:${dt#,}})"; return
  fi
  ( cd $S && tph shadow-trace-vvp timeout -k 30 "$lim" vvp -n dump.vvp "${PA[@]}" +DUMP_FROM=$A +DUMP_TO=$Bp > vvp_trace.log 2>&1 ) || true
  rm -f $S/dump.vvp
  Bc=$(awk -v b="$Bp" -v mx="$TRMAX" 'd && /^#/ {t = substr($0, 2) + 0; if (t > b) exit; if (n >= mx) {print t - 1; exit}; next}
                                      d && /^[01xzXZ]/ {n++} /^\$enddefinitions/ {d = 1}' $S/dump2.vcd 2>/dev/null)
  [ -n "$Bc" ] && [ "$Bc" -gt "$A" ] && Bp=$Bc
  local PT=("${PA[@]/#+TEND=*/+TEND=$((Bp / 1000 + 2))}")
  ( cd $S && tph shadow-trace-gen "$(cat ../gensim.bin)" -d ../delays.bin "${PT[@]}" -trace gen.trace -trace-from "$A" -trace-end "$Bp" > gen_trace.log 2> gen_trace.err ) || true
  python3 "$R/research/data/speed/gen/cmp_trace.py" $S/dump2.vcd $S/gen.trace "$Bp" > $S/cmp_trace.txt 2>&1 || true
  t1=$(tail -1 $S/cmp_trace.txt)
  nv=$(grep -c '^BENCHRES' $S/vvp_trace.log || true); bl=same
  [ "$(grep '^BENCHRES' $S/vvp_trace.log)" = "$(grep '^BENCHRES' $S/gen.log | head -"$nv")" ] || bl=differs
  case "$t1" in
    IDENTICAL) [ "$bl" = differs ] && dt="$dt,trace_bench_lines";;
    DIFFERENT) dt="$dt,trace[$A,$Bp]:$(sed -n 's/.*nets differing \([0-9]*\).*/\1/p' $S/cmp_trace.txt)_nets_differ,first_$(sed -n '2s/^ *first diff t=\([0-9]*\) \([^ ]*\) .*/t=\1_\2/p' $S/cmp_trace.txt | cut -c1-60)";;
    *) [ -n "$dt" ] || { SHW="TOOL-FAILED(trace[$A,$Bp]:_cmp_trace.py:_$(echo "$t1" | tr -s ' \t' '__' | cut -c1-60))"; return; }
       dt="$dt,trace:TOOL-FAILED";;
  esac
  if [ -z "$dt" ]; then SHW="SAME(log,verdict,benchres,trace[$A,$Bp]:IDENTICAL)"; else SHW="DIFFERS(${dt#,})"; fi
}
SIM=sim=$("$R/research/tools/eventgraph/gensim.sh" stamp); SHW=-
if [ -z "$VWHY" ]; then
  # (c) chosen beforehand, by the run's identity
  # shellcheck disable=SC2086
  SHID=$( { md5sum < netlist_split.v; for f in $MON; do md5sum < "$f"; done; md5sum < "$VEC"; md5sum < "$EXP"
            [ -z "${GATE_MEMEXP:-}" ] || md5sum < "$GATE_MEMEXP"
            echo "${GATE_NRUNS:-2} ${GATE_TBATCH:-1200000} ${GATE_PLUSARGS:-} ${GATE_RUNTS:+$RT1,$RT2,$RT3}"; } | md5sum | cut -c1-8)
  SHSEL=0; [ $((16#$SHID % 20)) = 0 ] && SHSEL=1; [ "${GENSIM_SHADOW:-}" = force ] && SHSEL=2
  if [ $SHSEL != 0 ]; then
    mkdir -p shadow; echo "id $SHID ($( [ $SHSEL = 1 ] && echo "0 mod 20: chosen" || echo "GENSIM_SHADOW=force"))" > shadow/chosen.txt
    echo "$SIM shadow=RUNNING(id_$SHID)" > "$W/$CD.simstamp.txt"
  fi
  if [ "${GENSIM_SHADOW_NEG:-0}" = 1 ]; then   # negative control only: +1 ps on the busiest ICBUF-driven net of [0, 3 us]
    PT=("${PA[@]/#+TEND=*/+TEND=$((TRPS / 1000 + 2))}")
    ( cd shadow && "$(cat ../gensim.bin)" -d ../delays.bin "${PT[@]}" -trace pick.trace -trace-end "$TRPS" > pick.log 2>&1 ) || true
    for n in $(awk '{c[$2]++} END {for (k in c) print c[k], k}' shadow/pick.trace 2>/dev/null | sort -rn | awk '{print $2}' | head -50); do
      python3 "$R/research/data/speed/gen/perturb.py" netlist_split.v delays.bin shadow/delays_neg.bin "$n" 1 > shadow/perturb.txt 2>&1 && break
    done
    [ -s shadow/delays_neg.bin ] || { echo "GENSIM-FAILED GENSIM_SHADOW_NEG: no ICBUF-driven net to edit"; exit 3; }
    cp delays.bin shadow/delays_clean.bin; cp shadow/delays_neg.bin delays.bin
    SIM="$SIM/NEGCTL($(tr -s ' \t' '__' < shadow/perturb.txt | cut -c1-80))"
  fi
  GRC=0
  tph run "$R/research/tools/eventgraph/gensim.sh" run . "${PA[@]}" ${STOPA[@]+"${STOPA[@]}"} > run.log 2> gensim.err || GRC=$?
  case $GRC in
    0) ;;
    4) VWHY="GENSIM-REFUSED run: $(grep -v '^\s*$' gensim.err | tail -1 | cut -c1-200)";;
    5) if named gensim.err; then VWHY="GENSIM-REFUSED run: $(grep -v '^\s*$' gensim.err | grep -v '^gensim: ' | tail -1 | cut -c1-200)"
       else echo "GENSIM-FAILED rc $GRC: $(grep -v '^\s*$' gensim.err | tail -1 | cut -c1-200)"; exit 3; fi;;
    *) echo "GENSIM-FAILED rc $GRC: $(grep -v '^\s*$' gensim.err | tail -1 | cut -c1-200)"; exit 3;;
  esac
  [ -n "$VWHY" ] && { rm -rf shadow; mv -f run.log gensim_refused.log; }
fi
if [ -n "$VWHY" ]; then   # (a) the vvp fallback: this script's pre-switch run
  vvp_image || { echo "GENSIM-FAILED vvp fallback (after $VWHY): run_baked.vvp not built: $(tail -1 vvp_build.log | cut -c1-120)"; exit 3; }
  tph vvp vvp run_baked.vvp "${PA[@]}" > run.log 2>&1 || true
  SIM="sim=vvp/fallback($(echo "$VWHY" | tr -s ' \t' '__' | cut -c1-160))"
elif [ "${SHSEL:-0}" != 0 ]; then
  longrun run || shadow
  if [[ $SHW == DIFFERS* ]] && [ -s shadow/vvp.log ] && [ "$(logok shadow/vvp.log)" = ok ]; then
    cp run.log shadow/gen_run.log; cp shadow/vvp.log run.log; cp delays.bin shadow/delays_gen.bin; cp netlist_split.v shadow/netlist_split.v.keep
    SIM="sim=vvp/shadow(${SIM#sim=})"
  elif [[ $SHW == SAME* ]]; then
    rm -f shadow/*.vcd shadow/*.trace shadow/gen.log shadow/vvp.log shadow/gen_stopped_head.log
  fi
fi
rm -f delays.bin gensim.bin run_baked.vvp
python3 "$G/ps/kwin_sum.py" run.log --tsv kwin.tsv > kwin.txt 2>&1 || true   # the kernel window of the final run.log (whichever simulator wrote it)
BADP=$(grep '^BENCHRES ' run.log | grep -vc " fclk_ps=$BENCH_P " || true)   # the run at the period the split was checked at
[ "$BADP" = 0 ] || { echo "GENSIM-FAILED run.log: $BADP BENCHRES line(s) not at the bench period $BENCH_P ps"; exit 3; }
[[ $SHW == DIFFERS* ]] && mv shadow "$W/$CD.shadow"
echo "$SIM shadow=$SHW" > "$W/$CD.simstamp.txt"
python3 - "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' fid/equiv.txt | head -1)" "${GATE_MEMEXP:-}" "$ANN" \
    ${GATE_RUNTS:+"$GATE_RUNTS" "${GATE_RUNTS_CLASSES:-}"} <<'PY'
import sys, re
exp = open(sys.argv[1]).read().split(); got = {}
memexp = {}
if sys.argv[4]:   # the C's final array contents per call (oracle_mem.sh ORACLE_MEMOUT)
    for l in open(sys.argv[4]):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); memexp[(int(d["call"]), int(d["mem"]))] = d["data"]
memgot, membad = {}, set()
mon, onehot_fail = [], 0
ramev = 0
stop = None   # GATE_STOP_FIRST: the bench's "BENCHSTOP batch=J ...: WHY; ..." line (bench.c +STOPEXP)
for l in open(sys.argv[2]):
    if l.startswith("BENCHSTOP "):
        stop = (int(re.search(r"batch=(\d+)", l).group(1)), l.split(": ", 1)[-1].split("; batches")[0].strip())
    elif l.startswith("BENCHRES"):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); got[int(d["batch"])] = d
    elif l.startswith("BENCHMEMCHK"):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if re.search(r"[xXzZ]", d["bad"]) or int(d["bad"]): membad.add(int(d["batch"]))
    elif l.startswith("BENCHMEM ") and "FILL FAILED" in l:
        membad.add(int(re.search(r"batch=(\d+)", l).group(1)))
    elif l.startswith("BENCHMEM "):
        d = dict(re.findall(r"(\w+)=(\S+)", l)); memgot[(int(d["batch"]), int(d["mem"]))] = d["data"]
    elif l.startswith("MEMPORTMON"):   # cells/gls/ps/gen_memport_mon.py (PS_MON_GEN): the ports' one-hot check
        d = dict(re.findall(r"(\w+)=(\S+)", l)); mon.append(d)
        if re.search(r"[xXzZ]", d["overlaps"]) or int(d["overlaps"]): membad.add(int(d["batch"]))
    elif l.startswith("MEMPORT ONEHOT FAIL"):
        onehot_fail += 1
    elif l.startswith("RAMB18 "):      # the GLS RAM model (cells/gls/prims.v): a setup / hold violation, or a clock that
        ramev += 1                     # went x ("treated as a possible edge"); either poisons what that edge did
for (j, m), v in memexp.items():
    if memgot.get((j, m)) != v: membad.add(j)
for j in membad: got.pop(j, None)   # a batch whose arrays were not what the C had is not a pass
# mism_st bit 0 = the bench's FIXED-mode repeatability latch: the batch's runs did not all return the same value. odata is
# the LAST run's result only, so a wrong first run followed by a right one passed this gate until 2026-11-16 (farm
# steerneg: 5 such runs judged PASS). A batch counts only if every run agreed AND the last one equals the oracle.
# A field the run returned as x / z (a circuit's unknown answer, e.g. mism_st=X with odata xxxxXaXX: fold64 s1 with
# UXORI7 at 30, research/data/trace38/perline64) cannot be read as a number: its batch is not a pass, the field is
# printed as x below, and the rest of the line stays (until 2026-12-23 int('X', 16) raised ValueError here and the
# verdict line lost its n/N and cycles; test: research/tools/eventgraph/test_verdict_x.py).
xf = {j: [k for k in ("mism_st", "cycles") if re.search(r"[xXzZ]", got[j].get(k, ""))] for j in got}
xf = {j: v for j, v in xf.items() if v}
def num(j, k, base):
    return 0 if k in xf.get(j, ()) else int(got[j].get(k, "0"), base)
def iv(v):   # a monitor's count that went x (its batch is already in membad): summed as 0
    return 0 if re.search(r"[xXzZ]", v) else int(v)
mm = [j for j in got if num(j, "mism_st", 16) & 1]
# SIG folds EVERY run's result; an x / z in it means some run of the batch returned an unknown value, which the
# repeatability latch cannot see (its `!=` against an x reference is never true) and odata (the last run) hides
# (if_loop_1 seed 1, route sizes_7 + UMEM0_USETUP 3: run 0 of batch 0 read x through an x pulse on the RAM clock,
# run 1 was right, and this gate said PASS; research/data/suite/ifloop.md).  Such a batch is not a pass.
xr = [j for j in got if re.search(r"[xXzZ]", got[j].get("sig", ""))]
if onehot_fail: got.clear()   # two slots of one port at once: no batch of this run is a pass
# `void` (oracle_mem.sh, a kernel that returns nothing): no out0; the bench's ODATA is its constant 0 and the answer is
# the arrays, so such a call passes only if GATE_MEMEXP held this call's arrays and they matched (membad above).
def right(j, e):
    if e == "void":
        return got[j]["odata"] == "00000000" and any(c == j for c, _ in memexp)
    return got[j]["odata"] == e
# mism_st bit 2 = hold_fallback (cells/hw/gen_bench.py S_WAIT_RES): the bench's async edge latch saw the kernel's o_req
# rise, its 2-flop sample never saw the level, and it captured on the res_wait timeout -- a transient on the output
# request, i.e. a runt; the bench's own note says not to trust that batch. Since 2026-12-10 such a batch is not a pass:
# fold64 s2 under forced back-pressure (research/data/ceret/fold64_bp/README.md) put a 1671 ps runt on o_req on every
# release, against a 2069 ps C-element loop, and this gate said PASS 10/10 with 8 batches flagged here. Never seen
# set on a real draw (0 in 16 390 BENCHRES lines of suite_v26 + smax_ours).
hf = [j for j in got if num(j, "mism_st", 16) & 4]
ok = sum(1 for j, e in enumerate(exp) if j in got and right(j, e) and got[j]["completed"] == got[j]["n"]
         and j not in mm and j not in xr and j not in hf and j not in xf)
if ramev: ok = 0     # the RAM saw an edge it could not resolve: no batch of this run is a pass
cyc = sum(num(j, "cycles", 10) for j in got)
nvoid = sum(1 for e in exp if e == "void")
if nvoid:
    sys.argv[5] = (" | void: arrays only" if memexp else " | void kernel WITHOUT GATE_MEMEXP: nothing checked, no pass") \
        + sys.argv[5]
# an EXPFILE with no line (an oracle that failed, a truncated file) is a run with nothing to compare: never a pass
passed = bool(exp and ok == len(exp))
stopped = ""
if stop is not None:   # the bench stopped the run: this code must itself fail the batch it stopped at (or the whole run)
    sj = stop[0]
    sfail = bool(ramev or onehot_fail or (sj < len(exp) and not (sj in got and right(sj, exp[sj]) and
                 got[sj]["completed"] == got[sj]["n"] and sj not in mm and sj not in xr and sj not in hf and sj not in xf)))
    if not sfail or passed:
        print("GENSIM-FAILED stop rule: the bench stopped the run at batch %d (%s), which this verdict does not fail" % stop)
        sys.exit(3)
    stopped = " | stopped at batch %d, its first failing batch (GATE_STOP_FIRST): %s" % stop
if len(sys.argv) > 6:   # GATE_RUNTS (cells/gls/ps/gen_runt_mon.py): narrow pulses on the kernel's handshake outputs
    rsum, rnet, rcls = None, {}, {}
    for l in open(sys.argv[2]):
        if l.startswith("RUNTSUM ") and "minall=" in l:
            rsum = dict(re.findall(r"(\w+)=(\S+)", l))
        elif l.startswith("RUNTCLS "):   # (a line cut short by a killed run is skipped)
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if "minall" in d: rcls[d["cls"]] = d
        elif l.startswith("RUNTMON batch="):
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if "net" in d: rnet[int(d["k"])] = d   # cumulative: a net's last line wins
    fcls = [c for c in sys.argv[7].split(",") if c] if len(sys.argv) > 7 else []
    if rsum is None:
        sys.argv[5] += " | runts: NO MONITOR OUTPUT"
        if sys.argv[6] == "fail": passed = False
    else:
        hits = sorted(rnet.values(), key=lambda d: -(int(d["n3"]) + int(d["x"])))
        bad = [d for d in hits if (not fcls or d["cls"] in fcls) and int(d["n3"]) + int(d["x"]) > 0]
        top = ", ".join("%s %s.%s %s%s (%s ps)" % (d["cls"], d["inst"], d["role"], d["n3"],
                        ("+%sx" % d["x"]) if int(d["x"]) else "", d["min"]) for d in hits[:4])
        cl = " ".join("%s %s/%s" % (c, d["hit"], d["nets"]) for c, d in sorted(rcls.items()) if int(d["hit"]))
        sys.argv[5] += " | runts <%s/%s/%s ps %s/%s/%s x %s on %s of %s nets%s, narrowest %s ps, loops <= %s ps%s%s" % (
            rsum["t1"], rsum["t2"], rsum["t3"], rsum["n1"], rsum["n2"], rsum["n3"], rsum["x"], rsum["hit"], rsum["nets"],
            " (%s)" % cl if cl else "", rsum["minall"], rsum.get("tloopmax", "?"),
            (": " + top + (" ..." if len(hits) > 4 else "")) if hits else "",
            (" RUNTS FAIL (%d net(s)%s)" % (len(bad), " of " + "/".join(fcls) if fcls else "")) if sys.argv[6] == "fail" and bad else "")
        if sys.argv[6] == "fail" and bad: passed = False
        with open("runts.txt", "w") as f:
            f.write("# k cls inst role net n<%s n<%s n<%s hi lo x min_any_width_ps first_ps (cumulative, batch %s)\n"
                    % (rsum["t1"], rsum["t2"], rsum["t3"], rsum["batch"]))
            for d in hits:
                f.write(" ".join(d[c] for c in ("k", "cls", "inst", "role", "net", "n1", "n2", "n3", "hi", "lo", "x", "min",
                                                 "first")) + "\n")
            for c, d in sorted(rcls.items()):   # per class: the narrowest pulse of ANY width (handshakes included)
                f.write("# class %s nets %s hit %s pulses<%s %s narrowest_any %s\n" % (c, d["nets"], d["hit"], rsum["t3"],
                                                                                  d["n3"], d["minall"]))
print("%s %d/%d cycles %d %s%s%s" % ("PASS" if passed else "FAIL", ok, len(exp), cyc, sys.argv[3],
      (" | MISMATCH in batch(es) %s" % ",".join(map(str, sorted(mm)))) if mm else "",
      (" | MEMORY wrong in batch(es) %s" % ",".join(map(str, sorted(membad)))) if membad else "") + sys.argv[5]
      + ((" | X in a run's result (SIG) in batch(es) %s" % ",".join(map(str, sorted(xr)))) if xr else "")
      + ((" | x field(s): %s" % "; ".join("batch %d %s" % (j, " ".join("%s=x" % k for k in xf[j])) for j in sorted(xf)))
         if xf else "")
      + ((" | o_req transient (hold_fallback) in batch(es) %s" % ",".join(map(str, sorted(hf)))) if hf else "")
      + ((" | RAMB18 timing events %d" % ramev) if ramev else "")
      + ((" | memport one-hot: %d batch line(s), host reqs %d, kernel reqs %d, overlaps %d%s" % (
          len(mon), sum(iv(d["host_reqs"]) for d in mon), sum(iv(d["kernel_reqs"]) for d in mon),
          sum(iv(d["overlaps"]) for d in mon), " ONEHOT FAIL" if onehot_fail else "")) if mon or onehot_fail else "")
      + stopped)
PY
