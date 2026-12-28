#!/usr/bin/env bash
# gls38.sh BUILD_DIR WORK -- research/tools/dynsil/gls_build.sh (a COPY; that file is unchanged) for build38.sh's
# routes: the same steps and gates, plus the memory backdoor -- research/tools/dyn38/memmap38.py maps each wrapper
# RAMB18 (mem_M_K) through nextpnr's placement and gen.py's names.map to its cell in the netlist decoded from the bits
# and writes WORK/dyn38_mem.v, built into the run image (step 5, GENSIM_DYN_MEM) with host38.py's host (until
# 2026-12-22 also compiled into the annotation gate's gate.vvp, -DDYN38_TOP=tb_gate.dut). sanitize_names.py is
# research/tools/dynsil's, run as is.
# The original header follows.
# gls_build.sh BUILD_DIR WORK -- the routed GLS of research/tools/dynsil/build.sh's route, built the way our own routes
# are simulated at the measured band (research/tools/margin/margin_gate.sh `meas`, via eventgraph/bench_gate.sh and
# cells/gls/ps/build_ps.sh ... bit), with the behavioural host of gen_host.py in place of ps7_bench.v:
#   1. cells/gls/fid/xray_delay.py: the route's prjxray SDF (FAST_MIN : SLOW_MIN : SLOW_MAX per arc);
#   2. cells/gls/fid/fasm2net.py --ps7 --bit: the netlist decoded from the BITSTREAM, the SDF re-keyed onto it;
#      cells/gls/fid/fasm_equiv.py: its verdict against the routed JSON (must be EQUIVALENT);
#   3. cells/gls/gen.py with GLS_MODEL=fid and the measured band (2026-11-29, item 50): LUT / routing 0.2305,
#      CARRY4 0.365, MUXF7/F8 (SELMUX2_1) 0.32, slice FF 0.40, RAMB18 0.30 -- each arc FAST_MIN + b (SLOW_MAX - FAST_MIN);
#   4. the SDF annotation gate (since 2026-12-22 research/data/speed/gen/annot_gate.py, the generator's; it was gate.vvp,
#      cells/gls/tb_gate.v through iverilog's annotator): must print ANNOTATE_DONE with no SDF warning or error --
#      checked here, the build fails otherwise;
#   5. run_baked.vvp (cells/gls/ps/tb_ps.v + netlist_baked.v + prims.v -DGLS_FID -DGLS_TRANSPORT_IC + the host): the
#      clock period is the host's +FCLK_PS plusarg, so this one image serves every period of the sweep.
# DYNSIL_SCATTER_SEED=K (opt-in; unset: no scatter, as above): add the within-die scatter the project's `worst` / draw
# columns use (research/tools/eventgraph/bench_gate.sh setting M: GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126
# GLS_SCATTER_MODE=wire, ring128 README) with GLS_SCATTER_SEED=K, on top of the measured band -- a sensitivity run.
# Step 0 (sanitize_names.py): cells whose names carry '\\' or '/' (yosys's techmapped ordered compares keep
# `$flatten\\dut.\\cmpiN.$lt$/path...`; both tools delete every backslash of an SDF name, so these never match) are
# renamed identically in copies of the routed JSON and nextpnr's SDF (WORK/san_routed.json, WORK/san.sdf), which steps 1-2
# read; with none, the copies equal the originals. Gate after step 2: xray_delay.py must not have kept a
# nextpnr number for want of a cell (ic_kept_nextpnr_nocell) and fasm2net.py must not report a DRIVER MISMATCH or cell
# arcs for a bel it lacks -- either means cells of the GLS run with no delay.
# Writes WORK/{san_routed.json, san.sdf, xray.sdf, fid/, routed.json, routed.sdf, netlist*.v, annotate.log, gensim.bin,
# delays.bin, provenance.txt}; on a named generator refusal, run_baked.vvp and vvp_fallback.txt instead of gensim.bin and
# delays.bin (see step 5).
set -euo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; WORK=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
O=$B/route; D=dynsil_top
export PYTHONPATH=$PX
SAN=$(python3 "$R/research/tools/dynsil/sanitize_names.py" "$O/${D}_routed.json" "$O/$D.sdf" "$WORK/san_routed.json" "$WORK/san.sdf")
python3 "$G/fid/xray_delay.py" --routed "$WORK/san_routed.json" --sdf "$WORK/san.sdf" --out "$WORK/xray.sdf" > "$WORK/xray.log" 2>&1
python3 "$G/fid/fasm2net.py" --ps7 --bit "$O/$D.bit" --out "$WORK/fid" --names "$WORK/san_routed.json" --sdf "$WORK/xray.sdf" \
    > "$WORK/fasm2net.log" 2>&1
nocell=$(grep -oP 'ic_kept_nextpnr_nocell\s+\K\d+' "$WORK/xray.log" || echo 0)
lost=$({ grep -E 'DRIVER MISMATCH|cell arcs for a bel this netlist does not have' "$WORK/fasm2net.log" || true; } \
       | { grep -oP '\d+\s*$' || true; } | awk '{s += $1} END {print s + 0}')
python3 "$G/fid/fasm_equiv.py" "$WORK/san_routed.json" "$WORK/fid/fasm_routed.json" "$WORK/fid/routes.tsv" \
    "$WORK/fid/stubs.tsv" --out "$WORK/fid/equiv.txt" --max 4 > "$WORK/equiv.log" 2>&1 || true
V=$(grep -o "VERDICT.*" "$WORK/fid/equiv.txt" || echo "VERDICT missing")
cp "$WORK/fid/fasm_routed.json" "$WORK/routed.json"; cp "$WORK/fid/fasm.sdf" "$WORK/routed.sdf"
export GLS_WORK=$WORK GLS_MODEL=fid GLS_SDF_FIELD=band GLS_SDF_BAND=${DYNSIL_BAND:-0.2305} \
       GLS_SDF_BAND_CELL=${DYNSIL_BAND_CELL:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30}
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_SCATTER_MODE GLS_SCATTER_SEED
if [ -n "${DYNSIL_SCATTER_SEED:-}" ]; then
  export GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$DYNSIL_SCATTER_SEED
fi
{ echo "route:     $O ($(cat "$O/route.txt"))"
  echo "bit md5    $(md5sum < "$O/$D.bit" | cut -d' ' -f1)"
  echo "names:     $SAN; xray_delay nocell arcs $nocell, fasm2net lost arcs $lost"
  echo "netlist:   decoded from the bits (fasm2net --ps7); $V"
  echo "delays:    prjxray (xray_delay.py), band $GLS_SDF_BAND, cells $GLS_SDF_BAND_CELL, scatter ${GLS_SCATTER:-0} region ${GLS_SCATTER_REGION:-0} mode ${GLS_SCATTER_MODE:--} seed ${GLS_SCATTER_SEED:--}; model fid"
  head -1 "$O/toolchain.txt"; } > "$WORK/provenance.txt"
cat "$WORK/provenance.txt"
case "$V" in *"NOT EQUIVALENT"*|"VERDICT missing") echo "fasm_equiv: $V -- the bits are not the routed design"; exit 1;; esac
[ "$nocell" = 0 ] && [ "$lost" = 0 ] || { echo "delay gate: $nocell nocell arcs, $lost lost cell arcs -- cells without delays"; exit 1; }
cd "$WORK"
python3 "$G/gen.py" > gen.log 2>&1 || { echo "gen.py FAILED"; tail -5 gen.log; exit 1; }
python3 "$R/research/tools/dyn38/memmap38.py" "$(cat "$B/memgeo")" dyn38_mem.v "$WORK/san_routed.json" names.map \
    > memmap.log 2>&1 || { echo "memmap38 FAILED: $(tail -1 memmap.log)"; exit 1; }
[ -s "$B/memgeo" ] && [ -n "$(tr -d '[:space:]' < "$B/memgeo")" ] && { echo "memories:  $(tr '\n' ' ' < memmap.log)" | tee -a provenance.txt; }
# 4. the SDF annotation gate (CLAUDE.md: ANNOTATE_DONE with no SDF warning or error) is the generator's,
# research/data/speed/gen/annot_gate.py (helper gen_annot, 2026-12-22; it replaced gate.vvp, iverilog's $sdf_annotate of
# annot.sdf onto netlist.v): every arc of routed.sdf (the SDF gen.py read) placed in netlist_baked.v -- the netlist the
# generator simulates -- at annot.sdf's number, or named and refused; annot.sdf checked as iverilog's annotator read it
# (instance, cell type, specify path). annotate.log keeps vvp's format: one "SDF WARNING:" line per refused arc, the
# GENANNOT summary, ANNOTATE_DONE when the gate ran to the end. The provenance line is the one vvp's gate wrote (the
# Dynamatic comparers, dg_task.sh and repin's cmp_farm.sh, read it); the "annotgate:" line below it names the gate.
python3 "$R/research/data/speed/gen/annot_gate.py" "$WORK" netlist_baked.v > annotate.log 2>&1 || true
nw=$(grep -ciE 'SDF (WARNING|ERROR)' annotate.log || true)
grep -q ANNOTATE_DONE annotate.log || { echo "ANNOTATE gate: no ANNOTATE_DONE"; tail -5 annotate.log; exit 1; }
[ "$nw" = 0 ] || { echo "ANNOTATE gate: $nw SDF warning/error lines"; grep -iE 'SDF (WARNING|ERROR)' annotate.log | head -5; exit 1; }
echo "annotate:  ANNOTATE_DONE, 0 SDF warning/error lines" | tee -a provenance.txt
echo "annotgate: research/data/speed/gen/annot_gate.py: $(grep -m1 -E '^GENANNOT (DONE|REFUSED)' annotate.log)" | tee -a provenance.txt
# 5. the run image is the compiled simulator (research/tools/eventgraph/gensim.sh; owner 2026-12-21 22:37 UTC: "then vvp
# leaves the path, with no switch"): netlist_baked.v with host38.py's host and this route's dyn38_mem.v, one binary per
# route structure in BUILD_DIR/gensim_cache, the delay table WORK/delays.bin; the clock period stays a plusarg, so one
# build serves every period of the sweep. (The annotation gate above is annot_gate.py; vvp only as the fallback below.)
# The provenance line "sim:" names the simulator (`gensim.sh stamp`, owner 2026-12-22 22:12 UTC).
# vvp FALLBACK (owner 2026-12-22 22:12 UTC: "Routes the generator refuses ... run vvp, and the result line says so. That is
# coverage, not a knob"; helper genbar, keep/switch_land): a netlist the generator refuses BY NAME (gensim.sh build exit 3,
# "GENSIM-REFUSED generate: <reason>", no python traceback in gensim.gen.log, not a missing source / structure hash) builds
# run_baked.vvp instead, with this script's pre-switch command (iverilog under compile_slot.sh), and no gensim.bin /
# delays.bin: sweep38.sh then runs vvp for every period, its rows stamped vvp/fallback(...) (WORK/vvp_fallback.txt); the
# provenance line says "sim:       vvp (fallback: <the refusal>)". Anything else the generator fails with (gcc, a traceback)
# fails this build with its line, as before.
# DYN38_IVL_DEFS (iverilog defines for a negative control) has no meaning here: refused, never ignored.
[ -z "${DYN38_IVL_DEFS:-}" ] || { echo "GENSIM-REFUSED generate: DYN38_IVL_DEFS=$DYN38_IVL_DEFS (iverilog defines) is not a generator input"; exit 1; }
rm -f run_baked.vvp vvp_fallback.txt
brc=0
GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$WORK/dyn38_mem.v \
  "$R/research/tools/eventgraph/gensim.sh" build "$WORK" netlist_baked.v "$B/gensim_cache" > gensim.log 2>&1 || brc=$?
if [ "$brc" = 0 ]; then
  cat gensim.log
  echo "sim:       $("$R/research/tools/eventgraph/gensim.sh" stamp)" | tee -a provenance.txt
  echo "built $WORK (gensim.bin + delays.bin)"
else
  gl=$(tail -1 gensim.log)
  if [ "$brc" = 3 ] && [[ $gl == "GENSIM-REFUSED generate: "* ]] && ! grep -q '^Traceback' gensim.gen.log 2>/dev/null \
     && ! echo "$gl" | grep -qE '^GENSIM-REFUSED generate: (.* missing$|no structure hash)'; then
    rm -f gensim.bin delays.bin
    "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I"$G" -I. \
        -o run_baked.vvp "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v 2>&1 \
        | grep -v 'procedural continuous' || true
    [ -s run_baked.vvp ] || { echo "GENSIM-FAILED vvp fallback (after $gl): run_baked.vvp not built"; exit 1; }
    echo "vvp/fallback($(echo "$gl" | tr -s ' \t' '__' | cut -c1-160))" > vvp_fallback.txt
    echo "sim:       vvp (fallback: $gl)" | tee -a provenance.txt
    echo "built $WORK/run_baked.vvp (vvp fallback: the generator refused this netlist)"
  else
    echo "$gl"; exit 1
  fi
fi
