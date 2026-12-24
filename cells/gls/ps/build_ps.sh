#!/usr/bin/env bash
# build_ps.sh HWDIR WORK [VECFILE] [bit] -- routed GLS of hw/gcd_ps.v, as cells/gls/build.sh does
# for gcd_hw, with the behavioural PS7 (ps7_master.v) as the only driver.  Env as build.sh/gen.py:
# GLS_SDF (default HWDIR/gcd_ps.sdf), GLS_SDF_FIELD, GLS_MODEL=fid, GLS_SCATTER*, PS_BUNDLE=1.
# PS_DESIGN=gcd_bench_gen PS_HOST=ps7_bench.v: the same for hw/gen_bench.py's bench (HWDIR holds
# gcd_bench_gen.{bit,sdf,_routed.json}; VECFILE unused; run_baked.vvp takes ps7_bench.v's plusargs).
# PS_MON_GEN=<script.py>: run as `script.py ROUTED_JSON nets.map mon_gen.v` after gen.py, and the
# monitor module it writes is compiled into run_baked.vvp (as PS_BUNDLE=1 does with gen_bundle_mon.py).
# With "bit" (the full stack, as fid/build_fid.sh): the netlist is decoded from HWDIR/gcd_ps.bit
# (fasm2net.py --ps7), checked against the routed JSON (fasm_equiv.py, verdict in provenance), and
# GLS_SDF is re-keyed onto it.
# Then: (cd WORK && vvp gate.vvp)  -> must print ANNOTATE_DONE and no SDF WARNING/ERROR;
#       (cd WORK && vvp run_baked.vvp +PSVEC=ps_vec.hex) -> PSRES lines, PSSUMMARY.
set -euo pipefail
HW=$(cd "$1" && pwd); mkdir -p "$2"; WORK=$(cd "$2" && pwd); VEC=${3:-}; SRC=${4:-json}
GLS=$(cd "$(dirname "$0")/.." && pwd); PS=$GLS/ps
D=${PS_DESIGN:-gcd_ps}; HOST=$PS/${PS_HOST:-ps7_master.v}
J=$HW/${D}_routed.json; S=${GLS_SDF:-$HW/$D.sdf}
if [ "$SRC" = bit ]; then
    # the netlist decoded from the bits and its equivalence verdict depend on the bits, the routed JSON and the SDF
    # only: made once per route (gls_cache.sh's key: those files and both tools)
    C=$HW/gls_cache; mkdir -p "$C"
    K=$({ cat "$HW/$D.bit" "$J" "$S" "$GLS/fid/fasm2net.py" "$GLS/fid/fasm_equiv.py"
          printf '%s|' "${TC-}" "${PRJXRAY_SRC-}" "${PRJXRAY_DB-}" "${PART-}"; } | md5sum | cut -c1-16)
    if [ -s "$C/fid_$K/equiv.txt" ] && [ -s "$C/fid_$K.verdict" ]; then
        rm -rf "$WORK/fid"; cp -r "$C/fid_$K" "$WORK/fid"; cat "$C/fid_$K.verdict"
    else
        python3 "$GLS/fid/fasm2net.py" --ps7 --bit "$HW/$D.bit" --out "$WORK/fid" --names "$J" --sdf "$S"
        python3 "$GLS/fid/fasm_equiv.py" "$J" "$WORK/fid/fasm_routed.json" "$WORK/fid/routes.tsv" \
            "$WORK/fid/stubs.tsv" --out "$WORK/fid/equiv.txt" --max 4 | grep -E "VERDICT" > "$WORK/fid.verdict" || true
        cat "$WORK/fid.verdict"
        rm -rf "$C/.f$$"; cp -r "$WORK/fid" "$C/.f$$" && cp "$WORK/fid.verdict" "$C/.f$$.verdict" \
            && mv "$C/.f$$.verdict" "$C/fid_$K.verdict" && { [ -d "$C/fid_$K" ] && rm -rf "$C/.f$$" || mv "$C/.f$$" "$C/fid_$K"; }
    fi
    cp "$WORK/fid/fasm_routed.json" "$WORK/routed.json"; cp "$WORK/fid/fasm.sdf" "$WORK/routed.sdf"
else
    cp "$J" "$WORK/routed.json"; cp "$S" "$WORK/routed.sdf"
fi
{   echo "design:    $D (host $(basename "$HOST"))"
    echo "routed.json md5 $(md5sum < "$WORK/routed.json" | cut -d' ' -f1)  <- $J"
    echo "routed.sdf  md5 $(md5sum < "$WORK/routed.sdf" | cut -d' ' -f1)  <- $S, column ${GLS_SDF_FIELD:-min}"
    echo "delays:    scatter ${GLS_SCATTER:-0} region ${GLS_SCATTER_REGION:-0} seed ${GLS_SCATTER_SEED:-1} mode ${GLS_SCATTER_MODE:-arc} logn ${GLS_SCATTER_LOGN:-0}"
    echo "model:     ${GLS_MODEL:-default}"
    echo "netlist:   $SRC$( [ "$SRC" = bit ] && echo " (fasm2net --ps7 from $(md5sum < "$HW/$D.bit" | cut -c1-8)); $(grep -o 'VERDICT.*' "$WORK/fid/equiv.txt")")"
    [ -f "$HW/toolchain.txt" ] && cat "$HW/toolchain.txt" || echo "toolchain: UNSTAMPED"
} > "$WORK/provenance.txt"
cat "$WORK/provenance.txt"
if [ -n "$VEC" ]; then cp "$VEC" "$WORK/ps_vec.hex"; else python3 "$PS/gen_vectors.py" "$WORK/ps_vec.hex"; fi
cd "$WORK"; export GLS_WORK=$WORK
python3 "$GLS/gen.py"
# (gate.vvp, the SDF through iverilog's annotator, is compiled by the callers that run it: bench_gate.sh with
# GATE_ANNOTATE=1, fid/bram/memport_gate.sh)
FIDDEF=""; [ "${GLS_MODEL:-}" = fid ] && FIDDEF="-DGLS_FID -I$GLS"
# PS_BUNDLE=1: add gen_bundle_mon.py's out0 bundling monitor (the host cannot see an out0 bundling
# violation: it reads O_DATA two synchronizer clocks after o_req).
MON=""; if [ -n "${PS_MON_GEN:-}" ]; then python3 "$PS_MON_GEN" "$J" nets.map mon_gen.v; MON=mon_gen.v; fi
if [ "${PS_BUNDLE:-0}" = 1 ]; then python3 "$PS/gen_bundle_mon.py" "$J" nets.map bundle_mon.v; MON="$MON bundle_mon.v"; fi
# PS_RUNTS=1 (opt-in, 2026-11-19; research/tools/eventgraph/bench_gate.sh GATE_RUNTS sets it): add gen_runt_mon.py's
# narrow-pulse monitor on the kernel's handshake outputs (steers, muxes, C-elements, link enables). Unset: unchanged.
if [ "${PS_RUNTS:-0}" = 1 ]; then python3 "$PS/gen_runt_mon.py" "$J" nets.map runt_mon.v; MON="$MON runt_mon.v"; fi
# The clocked bench harness at the cycle level (cells/gls/ps/gsplit.py; research/data/gsplit, owner 2026-12-04 19:00): on a
# gen_bench.py bench (PS_HOST=ps7_bench.v) the harness's interior is one process per clock edge and the kernel with its
# launch / capture boundary stays at gate level with its delays (netlist_split.v). gsplitval_61: the same verdict and
# every BENCH / RUNT / MEMPORT / RAMB18 line on one route of each of 61 kernels, at 0.25 of the draw's wall. Other hosts
# (ps7_master.v's gcd_ps) simulate the whole netlist.
# PS_NO_RUN=1 (a caller that compiles its own run from netlist_baked.v and deletes run_baked.vvp unrun:
# research/tools/eventgraph/fullstack_dump.sh, research/tools/corner/fullstack_bands.sh): stop after gen.py and the
# monitors; run_baked.vvp is neither split nor compiled (it cost a compile of up to ~100 s per route build, unused).
if [ "${PS_NO_RUN:-0}" = 1 ]; then echo "built in $WORK (PS_NO_RUN=1: no run_baked.vvp)"; exit 0; fi
NB=netlist_baked.v
if [ "$(basename "$HOST")" = ps7_bench.v ]; then
    # The bench's own clock (benchclk3, audit T273 B3-4): this path splits at gsplit's default 12000 and leaves the run,
    # and its +FCLK_PS, to the caller (signoff/ixrow vertex_gls.sh: 12000). Where the bench misses 12 ns at this corner
    # (bench_sta.py; bench_gate.sh runs it slower, with PS_NO_RUN=1) that run would mis-time the bench: refused, exit 3.
    python3 "$PS/bench_sta.py" "$WORK" "$J" --period 12000 > bench_sta.txt 2>&1 || { echo "BENCHCLK-REFUSED bench_sta.py failed: $(tail -1 bench_sta.txt | cut -c1-160)"; exit 3; }
    BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' bench_sta.txt | tail -1)
    [ "$BP" = 12000 ] || { echo "BENCHCLK-REFUSED the bench needs ${BP:-no period} ps at this corner; this path's split and its callers' runs take 12000 (bench_sta.txt; use PS_NO_RUN=1 and bench_gate.sh)"; exit 3; }
    # shellcheck disable=SC2086
    python3 "$PS/gsplit.py" "$WORK" "$J" netlist_split.v $MON > gsplit.log; NB=netlist_split.v
fi
# shellcheck disable=SC2086
iverilog -gspecify -DGLS_TRANSPORT_IC $FIDDEF -I. -o run_baked.vvp "$PS/tb_ps.v" $NB "$GLS/prims.v" "$HOST" $MON 2>&1 \
    | grep -v 'procedural continuous' || true
echo "built in $WORK"
