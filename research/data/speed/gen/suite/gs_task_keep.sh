#!/bin/bash
# gs_task.sh SPEC REF OUTDIR -- the generated simulator (research/data/speed/gen/, at THIS checkout) against vvp on one
# shipped route's edge search, our side (owner 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines and edges as
# vvp on every suite kernel before vvp leaves the path).  vvp does not run again for the search: its outputs are the
# reference REF (mkref.py, from the edge task's farm results: every judged run's benchres / verdict md5, the rungs'
# trims and md5s, the result line).  Steps:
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
# GS_LADDER=1 (part B: a reference with rows.tsv only -- mkref.py of a local edge): the rungs are made again as
#   edge_task.sh steps 3-4 make them (ke_iter.sh, ladder.py; every rung's fasm md5 must equal rows.tsv's), each run is
#   compared on its verdict line only (rows.tsv's 160 characters), and ship META 0 is ALSO judged by a fresh vvp
#   (margin_gate.sh, as edge_task.sh judges it), whose verdict and benchres must equal the generator's: per-call lines
#   on ship only.  result.txt says level=verdicts+ship (part A: level=full).
# GS_NEG=1 (negative control): the first trace rung's delay table gets +1 ps on the ICBUF driving the net with the most
#   changes in its window (perturb.py) BEFORE any of its runs; the task must then come out DIFFERS.
# result.txt: status=SAME|DIFFERS|NO-CHECK kernel seed runs=same/compared traces=identical/compared edge=same|differs
#   ... reason=... ; rows.tsv: one line per run (rung META ref_verdict_md5 gen_verdict_md5 benchres verdict gen_cpu_s);
#   cost.tsv: wall / user / sys seconds per phase item.  SAME = every compared run, the edge and every trace the same,
#   and nothing left unchecked; DIFFERS = anything compared differs; NO-CHECK = the rest (the reason says what was not
#   checked: a generator refusal is quoted as the generator printed it).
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
J=${GS_J:-${JOBS:-2}}; OPT=${GS_OPT:--O1}; NTR=${GS_TRACE:-2}; TRPS=${GS_TRACE_PS:-3000000}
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
fin() {   # fin STATUS EXTRA: result.txt, clean the big files, exit 0
  echo "status=$1 kernel=$K seed=$S $2 gen=$(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode=$GM gen_md5=$GMD5 gen_path=$GP opt=$OPT gcc=\"$GC\" nextpnr=$NP" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"
  [ "${GS_KEEP:-0}" = 1 ] || find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
  [ "${GS_KEEP:-0}" = 1 ] || find "$O" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
  [ "${GS_KEEP:-0}" = 1 ] || rm -rf "$O/bq" "$O/bin"; git -C "$R" worktree prune 2>/dev/null
  exit 0
}
log "gs_task $K s$S spec $SPEC ref $REF TC $TC nextpnr $NP gen $(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) gen_mode $GM gen_md5 $GMD5 gen_path $GP gcc $GC J $J opt $OPT"
[ -s "$REF" ] || fin NO-CHECK "reason=no-reference($REF)"
LAD=${GS_LADDER:-0}
# GS_LADDER=1's "fresh vvp" ship judge is margin_gate.sh -> bench_gate.sh: after the switch commit that is the generator, and
# the comparison would be the generator against itself -- refused, never run silently
if [ "$LAD" = 1 ] && grep -q 'eventgraph/gensim.sh" run' "$R/research/tools/eventgraph/bench_gate.sh"; then
  fin NO-CHECK "reason=GS_LADDER=1-needs-a-vvp-bench_gate.sh(this-checkout's-runs-the-generator)"; fi
grep -q '^trims ship [0-9]' "$REF" || [ "$LAD" = 1 ] || fin NO-CHECK "reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them)"
command -v gcc > /dev/null || fin NO-CHECK "reason=no-gcc"
[ "${OE_CORNER:-meas}" = meas ] || fin NO-CHECK "reason=corner-${OE_CORNER}-not-in-this-check"

# 1. the route (edge_task.sh step 1); GS_BQ=DIR: a rebuild already made by edge_task.sh (its OUTDIR/bq, rebuild.txt
#    beside it) is used instead, after the same checks (part B: edge_task.sh's fresh vvp reference, then this script)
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
if [ "$RX" = NONE ]; then note "the reference kept no exp.txt: expected values not compared with it"
else [ "$EM" = "$RX" ] || fin NO-CHECK "reason=exp.txt-differs-from-the-reference's($EM)"; fi
VEC=$(readlink -f "$R/$V"); EXP=$O/exp.txt

# bench_gate.sh's verdict code, cut from it (the python between <<'PY' and PY)
awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$R/research/tools/eventgraph/bench_gate.sh" > "$O/verdict.py"
grep -q 'print("%s %d/%d cycles %d %s%s%s"' "$O/verdict.py" || fin NO-CHECK "reason=bench_gate.sh-verdict-code-not-found"

# GATE_TBATCH below ship (edge_task.sh's formula on the reference ship run, recomputed on ours in step 4)
tbatch() { python3 - "$1" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
}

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

# 3. the rungs: bits, environment, generated code, binary
mapfile -t RUNGS < <(awk '/^row\t/ {split($0, a, "\t"); if (!(a[2] in s)) {s[a[2]] = 1; print a[2]}}' "$REF")
log "rungs judged by the reference: ${RUNGS[*]}"
rung() {   # rung R -> $O/g/R/{ok|nocheck.txt}
  local r=$1 H=$O/h/$1 W=$O/g/$1 key B
  mkdir -p "$W"
  if [ "$LAD" = 1 ]; then
    [ -f "$O/rungs/$r.txt" ] || { echo "rung $r not made by ladder.py" > "$W/nocheck.txt"; return; }
    cp "$O/rungs/$r.txt" "$W/trims.txt"
  else
    sed -n "s/^trim $r //p" "$REF" > "$O/g/$r/trims.txt"
    [ "$(grep -c . "$W/trims.txt")" = "$(sed -n "s/^trims $r //p" "$REF")" ] || { echo "trims of $r not in the reference" > "$W/nocheck.txt"; return; }
  fi
  tm "mkrung:$r" "$T/mkrung.sh" "$SPEC" "$HW" "$W/trims.txt" "$H" > "$W/mkrung.txt" 2>&1
  local fr fm; fr=$(sed -n "s/^rungmd5 $r .*fasm \([0-9a-f]*\).*/\1/p" "$REF"); fm=$(sed -n 's/.*fasm \([0-9a-f]*\).*/\1/p' "$H/md5.txt" 2>/dev/null)
  [ -n "$fm" ] && [ "$fm" = "$fr" ] || { echo "rung $r bits fasm ${fm:-none}, the reference judged $fr" > "$W/nocheck.txt"; return; }
  envb() {
    ( . "$PS/gls_cache.sh"
      XS=$W/xray.sdf; [ -f "$XS" ] || gls_xray_sdf "$H" "$D" "$XS" "$W/xray.log" || exit 1
      export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
      export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
      unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION PS_RUNTS PS_MON_GEN PS_BUNDLE
      PS_NO_RUN=1 "$PS/build_ps.sh" "$H" "$W/env" "" bit > "$W/env.build.log" 2>&1 || exit 1
      cd "$W/env" && python3 "$PS/gsplit.py" "$W/env" "$H/${D}_routed.json" netlist_split.v > gsplit.log 2>&1 )
  }
  tm "env:$r" envb || { echo "GLS environment build failed: $(tail -1 "$W/env.build.log" 2>/dev/null)" > "$W/nocheck.txt"; return; }
  if [ "$GP" = gensim.sh ]; then
    # the path that ships (gen_flow's research/tools/eventgraph/gensim.sh build: gen_sim.py code, gcc $GENSIM_OPT once per
    # structure hash + code key, cache $O/bin); the runs below call its binary with -d delays.bin = gensim.sh run
    GENSIM_OPT="$OPT" bash "$GSH" build "$W" "$W/env/netlist_split.v" "$O/bin" > "$W/gen.log" 2>&1; grc=$?
    awk -F'\t' -v r="$r" -v rc="$grc" 'NF >= 4 {print $1 ":" r "\t" $2 "\t" $3 "\t" $4 "\t" rc}' "$W/timing.tsv" >> "$O/cost.tsv" 2>/dev/null
    if [ "$grc" != 0 ] || [ ! -s "$W/gensim.bin" ]; then
      echo "generator refused (gensim.sh exit $grc): $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/nocheck.txt"; return
    fi
    mkdir -p "$W/gen"; mv "$W/delays.bin" "$W/gen/delays.bin"; cp "$W/gensim/net_gen.c" "$W/gen/net_gen.c"
    cp "$W/gensim.bin" "$W/bin.txt"; basename "$(dirname "$(cat "$W/gensim.bin")")" > "$W/key.txt"
    touch "$W/ok"; return
  fi
  if ! tm "gen:$r" python3 -I "$GEN/gen_sim.py" code "$W/env/netlist_split.v" "$W/gen" > "$W/gen.log" 2>&1; then
    echo "generator refused: $(grep -v '^\s*$' "$W/gen.log" | tail -1 | cut -c1-200)" > "$W/nocheck.txt"; return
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
  [ -x "$B/gensim" ] || { echo "gcc failed: $(tail -1 "$B/gcc.log")" > "$W/nocheck.txt"; return; }
  echo "$B/gensim" > "$W/bin.txt"; echo "$key" > "$W/key.txt"
  touch "$W/ok"
}
P=()
for r in "${RUNGS[@]}"; do
  rung "$r" & P+=($!)
  while [ "$(jobs -rp | wc -l)" -ge "$J" ]; do sleep 2; done
done
wait
NC=0; for r in "${RUNGS[@]}"; do [ -f "$O/g/$r/nocheck.txt" ] && { note "rung $r NO-CHECK: $(cat "$O/g/$r/nocheck.txt")"; NC=$((NC + 1)); }; done
log "rungs built: $(ls -d "$O"/g/*/ok 2>/dev/null | wc -l) of ${#RUNGS[@]}; binaries $(ls -d "$O"/bin/*/ 2>/dev/null | wc -l)"

# 6a. the trace rungs, chosen now (GS_NEG edits the first one's delay table before any of its runs)
FF=$(sed -n 's/^result .* first_fail=\([^ ]*\).*/\1/p' "$REF"); ED=$(sed -n 's/^result .* edge=\([^ ]*\).*/\1/p' "$REF")
TRR=(ship); { [ -f "$O/g/$FF/ok" ] && grep -q "^run ${FF}_m0 " "$REF" && TRR+=("$FF"); } || { [ -n "$ED" ] && [ -f "$O/g/$ED/ok" ] && [ "$ED" != ship ] && TRR+=("$ED"); }
TRR=("${TRR[@]:0:$NTR}")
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

# 4. the runs
TB=""; RSHIP=$(sed -n 's/^run ship_m0 .*/x/p' "$REF")
NS=0; ND=0; NN=0; VO=0
runone() {   # runone RUNG META TBATCH -> $O/g/RUNG_mMETA/{run.log,verdict.txt,benchres.txt}
  local r=$1 m=$2 tb=$3 W=$O/g/$1 X=$O/g/$1_m$2
  mkdir -p "$X"
  ( cd "$X" && tm "run:${r}_m$m" "$(cat "$W/bin.txt")" -d "$W/gen/delays.bin" $(gargs x "$tb" "$m") > run.log 2> gensim.err )
  local rc; rc=$(tail -1 "$O/cost.tsv" | cut -f5)
  echo "$rc" > "$X/rc.txt"
  # the verdict as edge_task.sh's judge() keeps it: the LAST line of stdout + stderr (a crash on an x output, "ValueError:
  # invalid literal for int() with base 16: 'X'", is the verdict of 52 reference runs, most of them first failing rungs)
  ( cd "$X" && python3 "$O/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$W/env/fid/equiv.txt" | head -1)" "$ME" "" 2>&1 | tail -1 > verdict.txt )
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$X/run.log"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$X/run.log")"; } > "$X/benchres.txt"
  # refused at run time (rc 4): the run stopped where the generator has no model, so its verdict is not one the edge
  # replay may read (edge_from.py then says INCOMPLETE if the search needs it)
  [ "$rc" = 4 ] && mv "$X/verdict.txt" "$X/verdict.refused.txt"
}
cmprun() {   # cmprun RUNG META -> a rows.tsv line; counts
  local r=$1 m=$2 X=$O/g/$1_m$2 rv rb gv gb st
  rv=$(sed -n "s/^run ${r}_m$m verdict_md5 \([^ ]*\) .*/\1/p" "$REF"); rb=$(sed -n "s/^run ${r}_m$m .* benchres_md5 \([^ ]*\) .*/\1/p" "$REF")
  local rc; rc=$(cat "$X/rc.txt")
  [ "$rc" = 4 ] && cp "$X/verdict.refused.txt" "$X/verdict.txt.tmp" || cp "$X/verdict.txt" "$X/verdict.txt.tmp"
  gv=$(md5sum < "$X/verdict.txt.tmp" | cut -d' ' -f1); gb=$(md5sum < "$X/benchres.txt" | cut -d' ' -f1)
  if [ "$rv" = NONE ]; then   # rows only: the verdict line as edge_task.sh cut it
    gv=$(head -1 "$X/verdict.txt.tmp" | cut -c1-160 | md5sum | cut -d' ' -f1); rv=$(sed -n "s/^verdict ${r}_m$m //p" "$REF" | md5sum | cut -d' ' -f1)
    rb=$gb; VO=$((VO + 1))
  fi
  if [ "$rc" = 4 ]; then st=NO-CHECK; NN=$((NN + 1)); note "run ${r}_m$m: generator refused at run time: $(tail -1 "$X/gensim.err" | cut -c1-200)"
  elif [ "$rv" = "$gv" ] && [ "$rb" = "$gb" ]; then st=SAME; NS=$((NS + 1))
  else st=DIFFERS; ND=$((ND + 1)); note "run ${r}_m$m DIFFERS: verdict $([ "$rv" = "$gv" ] && echo same || echo "differs (gen: $(head -1 "$X/verdict.txt.tmp" | cut -c1-150); ref: $(sed -n "s/^verdict ${r}_m$m //p" "$REF" | cut -c1-150))"), benchres $([ "$rb" = "$gb" ] && echo same || echo differs) (rc $rc)"; fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$r" "$m" "$st" "$(head -1 "$X/verdict.txt.tmp" | cut -c1-160)" "$(sed -n "s/^verdict ${r}_m$m //p" "$REF" | cut -c1-160)" \
    "$(grep -P "^run:${r}_m$m\t" "$O/cost.tsv" | tail -1 | cut -f3)" >> "$O/rows.tsv"
  rm -f "$X/verdict.txt.tmp"
}
: > "$O/rows.tsv"
mapfile -t RUNS < <(sed -n 's/^run \([^ ]*\)_m\([0-9]\) .*/\1 \2/p' "$REF" | awk '{print ($1 == "ship" ? 0 : 1), $0}' | sort -s -k1,1n | cut -d' ' -f2-)
for rm_ in "${RUNS[@]}"; do
  read -r r m <<< "$rm_"
  vref=$(sed -n "s/^verdict ${r}_m$m //p" "$REF")
  case "$vref" in ""|STOPPED*|MKRUNG-FAILED*) note "run ${r}_m$m not compared: the reference's verdict is '$(echo "$vref" | cut -c1-80)' (no judged run)"; continue;; esac
  [ -f "$O/g/$r/ok" ] || { NN=$((NN + 1)); continue; }
  if [ "$r" = ship ]; then tb=1200000; else
    [ -n "$TB" ] || { [ -s "$O/g/ship_m0/benchres.txt" ] && TB=$(tbatch "$O/g/ship_m0/benchres.txt"); }
    [ -n "$TB" ] || { NN=$((NN + 1)); note "run ${r}_m$m: no ship run to set TBATCH from"; continue; }
    tb=$TB
  fi
  runone "$r" "$m" "$tb"; cmprun "$r" "$m"
done
log "runs: $NS same ($VO on the verdict line only), $ND differ, $NN not checked; TBATCH below ship $TB"
# GS_LADDER=1: ship META 0 judged by a fresh vvp as edge_task.sh judges it (per-call lines on ship)
VS=none
if [ "$LAD" = 1 ] && [ -f "$O/g/ship/ok" ] && [ -s "$O/g/ship_m0/verdict.txt" ]; then
  VW=$O/vvp_ship; mkdir -p "$VW"
  vvpship() { ( [ -n "$ME" ] && export GATE_MEMEXP=$ME
    GATE_PLUSARGS= GATE_TBATCH=1200000 "$R/research/tools/margin/margin_gate.sh" "$O/h/ship" "$K" "$R/$V" "$EXP" "$VW/meas" meas < /dev/null 2>&1 | tail -1 ) > "$VW/verdict.txt"; }
  tm vvp-ship vvpship
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$VW/meas/env/run.log"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$VW/meas/env/run.log")"; } > "$VW/benchres.txt" 2>/dev/null
  if cmp -s "$VW/verdict.txt" "$O/g/ship_m0/verdict.txt" && cmp -s "$VW/benchres.txt" "$O/g/ship_m0/benchres.txt"; then VS=same; NS=$((NS + 1))
  else VS=differs; ND=$((ND + 1)); note "ship META 0: the fresh vvp judge differs from the generator's (vvp: $(head -1 "$VW/verdict.txt" | cut -c1-120))"; fi
  printf 'ship\t0\tvvp-%s\t%s\t%s\t%s\n' "$VS" "$(head -1 "$O/g/ship_m0/verdict.txt" | cut -c1-160)" "fresh vvp: $(head -1 "$VW/verdict.txt" | cut -c1-150)" \
    "$(grep -P "^vvp-ship\t" "$O/cost.tsv" | cut -f3)" >> "$O/rows.tsv"
  find "$VW" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' \) -delete 2>/dev/null
fi

# 5. the edge from the generator's verdicts
python3 "$SU/edge_from.py" "$REF" "$O/g" > "$O/edge.txt" 2>&1
ES=$(sed -n 's/^edge_same=//p' "$O/edge.txt"); ES=${ES:-error}
log "edge: $(tr '\n' ' ' < "$O/edge.txt")"

# 6b. the trace windows: fresh vvp against the generator, same netlist, same plusargs
TI=0; TD=0; TN=0; TRL=""
for r in "${TRR[@]}"; do
  W=$O/g/$r; Y=$W/trace; mkdir -p "$Y"
  [ -f "$W/ok" ] && [ -s "$O/g/${r}_m0/benchres.txt" ] || { TN=$((TN + 1)); continue; }
  [ "$(cat "$O/g/${r}_m0/rc.txt" 2>/dev/null)" = 4 ] && { TN=$((TN + 1)); note "trace $r not run: its META-0 run was refused at run time"; continue; }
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
  tm "trace-vvp:$r" trv || { TN=$((TN + 1)); note "trace $r: vvp side failed ($(tail -1 "$Y/iverilog.log" 2>/dev/null | cut -c1-120))"; continue; }
  # the binary as the runs used it.  Collapse default: ICBUF wire nets collapsed into their pins (only the cell-output
  # n nets keep values, so ONLY_N=1 compares those), plus a -faithful run (every ICBUF output its own event: every
  # scalar net compared, the w nets included).  Faithful default: the one run, every scalar net.  All IDENTICAL.
  tm "trace-gen:$r" bash -c "cd '$Y' && '$(cat "$W/bin.txt")' -d '$W/gen/delays.bin' $(gargs x "$tb" 0 | sed 's/+TEND=[0-9]*/+TEND='$((Bp / 1000 + 2))'/') -trace gen.trace -trace-from $A -trace-end $Bp > gen.log 2> gen.err"
  if [ "$GM" = faithful ]; then
    python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/gen.trace" "$Bp" > "$Y/cmp_n.txt" 2>&1; cp "$Y/cmp_n.txt" "$Y/cmp_f.txt"
    TL1="default (faithful), every net"; TL2="-faithful: the default, same run"
  else
    tm "trace-faithful:$r" bash -c "cd '$Y' && '$(cat "$W/bin.txt")' -d '$W/gen/delays.bin' -faithful $(gargs x "$tb" 0 | sed 's/+TEND=[0-9]*/+TEND='$((Bp / 1000 + 2))'/') -trace genf.trace -trace-from $A -trace-end $Bp > genf.log 2> genf.err"
    ONLY_N=1 python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/gen.trace" "$Bp" > "$Y/cmp_n.txt" 2>&1
    python3 "$GEN/cmp_trace.py" "$Y/dump2.vcd" "$Y/genf.trace" "$Bp" > "$Y/cmp_f.txt" 2>&1
    TL1="default (collapsed), ONLY_N=1"; TL2="-faithful, every net"
  fi
  { echo "$TL1: $(head -1 "$Y/cmp_n.txt")"; sed -n '2,6p' "$Y/cmp_n.txt"; echo "$TL2: $(head -1 "$Y/cmp_f.txt")"; sed -n '2,6p' "$Y/cmp_f.txt"
    [ "$(tail -1 "$Y/cmp_n.txt")" = IDENTICAL ] && [ "$(tail -1 "$Y/cmp_f.txt")" = IDENTICAL ] && echo IDENTICAL || echo DIFFERENT; } > "$Y/cmp.txt"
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
LV=full; [ "$LAD" = 1 ] && LV=verdicts+ship
SUM="level=$LV runs=$NS/$((NS + ND + NN)) verdict_only=$VO vvp_ship=$VS differ=$ND unchecked=$NN rungs_nocheck=$NC edge_same=$ES traces=$TI/${#TRR[@]}$TRL bins=$(ls -d "$O"/bin/*/ 2>/dev/null | wc -l) cpu_s=$CPU rebuild_s=$(ph rebuild) mkrung_s=$(ph mkrung) env_s=$(ph env) gen_s=$(ph gen) gcc_s=$(ph gcc) runs_s=$(ph run:) trace_vvp_s=$(ph trace-vvp) trace_gen_s=$(ph trace-gen) ke_iter_s=$(ph ke_iter) vvp_ship_s=$(ph vvp-ship)"
SUM="$SUM trace_gen_faithful_s=$(ph trace-faithful) gen_mode=$GM"
if [ "$ND" -gt 0 ] || [ "$TD" -gt 0 ] || [ "$ES" = no ]; then ST=DIFFERS
elif [ "$NN" -gt 0 ] || [ "$NC" -gt 0 ] || [ "$TN" -gt 0 ] || [ "$ES" != yes ] || [ "$NS" = 0 ]; then ST=NO-CHECK
else ST=SAME; fi
RS=""; [ "$ST" = SAME ] || RS=" reason=$(head -3 "$NOTE" | tr ' \n' '_;' | cut -c1-300)"
fin "$ST" "$SUM$RS"
