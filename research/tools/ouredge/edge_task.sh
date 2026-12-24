#!/bin/bash
# edge_task.sh SPEC OUTDIR -- OUR GLS edge on one shipped route, research/data/ouredge/'s method for any kernel (the owner's
# headline of 2026-12-03 20:30: ours / Dynamatic with each design at its simulated GLS edge, through the same model).
#   SPEC    a board spec (research/data/suite/board/<flow>/K_sS.spec): the route, its sizes, its shipped trims.
#   OUTDIR  everything this task writes (rebuild, knife-edge rule, rungs, one GLS work dir per run, large files dropped).
# Steps (each is research/tools/ouredge/'s own tool, generalized by KE_D / KE_K):
#   1. the route rebuilt byte for byte (the SDF and trimmed-fasm md5 the spec names) with $TC (the toolchain that routed
#      it): research/tools/rebuild_prefix.sh, board_rebuild.sh in the tree before bdc/mem.py's memory-port fix.
#      An INPLACE=1 spec (flow v18 on): board_rebuild.sh in this tree, line lengths from nextpnr's sizer (below).
#   2. the vectors and the expected values as research/tools/corner/measband.sh makes them (suite_one.sh's case block;
#      oracle_mem.sh and GATE_MEMEXP for a benchvec file, else the C through the kernel's oracle).
#   3. ke_iter.sh: the knife-edge rule (ke_rule.sh: the measured band, every guard off, trim mode), iterated with the
#      route re-trimmed by LUT INIT until its proposal moves no line. If the rule fails, ke = ship (noted: ke=FAILED).
#   4. ladder.py: the rungs, one monotone chain line by line: ship >= ke >= ke1 >= d1 >= d2 >= ... >= all1 (dN = every
#      line the bits can move N elements below its ke length, floor 1); a rung equal to the one above is dropped.
#   5. the GLS judge of each rung: research/tools/margin/margin_gate.sh at `meas` (the board's measured band, the netlist
#      decoded from the rung's own bits, every answer against the C). ship first at measband's GATE_TBATCH 1.2 ms: it
#      must PASS (else SHIP-FAILED) and its cycles are compared with research/data/corner/measband_v16/gls_rows.tsv
#      (ship_repro); then GATE_TBATCH = max(30 us, 8 x ship's longest batch). The rungs below ship run at META seed 0,
#      OE_J at a time, top down, stopping after the batch holding the first failure (in that batch the rungs below the
#      first failure are stopped once it fails: batch(), test_batch_stop.sh); the lowest rung passing above it
#      is then run at META seeds 1 and 2 (+META_SEED, cells/gls/prims.v) and must pass both, else the rung above it is
#      tried (it passed META 0 already). EDGE = the shortest rung that passes META 0, 1 and 2 with every rung above it
#      passing META 0; FIRST_FAIL = the rung below it, whose failing run is the task's demonstrated failure (the
#      negative control: the judge must be seen to fail on this route). No failing rung down to all1: EDGE-AT-FLOOR
#      (the edge is a bound: the trimmable lines are not what limits this route).
# Step 1's route comes from the routed-file cache when the route has an entry (board_rebuild.sh; research/tools/rcache/
# README.md), and the compiled simulators of the rungs are kept in that entry (restored before step 5, added at the end).
# result.txt: status=EDGE|EDGE-AT-FLOOR|SHIP-FAILED|SHIP-META-FAILED|REBUILD-FAILED|NO-ORACLE|FLOW-FAILED|GENSIM-REFUSED, then
#   kernel seed edge first_fail removed (kernel elements edge removes against ship) lat_ship lat_edge (suite_one.sh's
#   lat_call_sum_ns: per call latmin x the bench period of its BENCHRES line, fclk_ps -- 12 ns at meas, bench_sta.py's at
#   smax -- summed over the calls) cyc_ship cyc_edge (bench cycles, both runs of each
#   call) ratio (lat_edge / lat_ship) ship_repro ke nextpnr runs, then (since 2026-12-22, owner 22:12 UTC) the simulator
#   stamp "sim=... shadow=..." (research/tools/eventgraph/simagg.sh over rows.tsv's column 6: sim=gensim@<gen_md5>/<mode>/
#   <commit> when every run was the generator's; a vvp fallback or a shadow that differed shows there; shadow=DIFFERS:...
#   names the runs whose standing shadow check disagreed, each kept in g/RUNG_mMETA/meas/env.shadow/).
#   rows.tsv: one line per GLS run (rung, META, verdict, cycles, lat sum, fasm md5; column 6, since 2026-12-22, the run's
#   bench_gate.sh stamp (meas/env.simstamp.txt) "sim=... shadow=...", or "sim=none shadow=-" for a run that left none).
set -uo pipefail
SPEC=$(readlink -f "$1"); O=$2
R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/ouredge
mkdir -p "$O"; O=$(cd "$O" && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
Z=$R/$(sed -n 's/^SIZES=//p' "$SPEC" | head -1); TRS=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1)
WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1); D=${K}_bench_gen
export KE_D=$D KE_K=$K OE_TC=$TC
# OE_CORNER (default meas): the GLS corner of every rung (margin_gate.sh's meas or smax) and, at smax, the knife-edge rule's
# band (ke_rule.sh KE_BAND / KE_CELL / KE_CHAIN, each overridable) -- the headline's SLOW_MAX column (PROGRAM 2026-12-03 20:30)
OCOR=${OE_CORNER:-meas}
case "$OCOR" in
  meas) ;;
  smax) export KE_BAND=${KE_BAND:-1.0} KE_CHAIN=${KE_CHAIN:-1.0} \
               KE_CELL=${KE_CELL:-CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0};;
  *) echo "edge_task.sh: OE_CORNER must be meas or smax, not $OCOR" >&2; exit 2;;
esac
J=${OE_J:-2}
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
RC=$R/research/tools/rcache/rcache.py; RCN=""; RCS=none
res() {
  # the compiled simulators this task made go into the route's cache entry (when the route has one) before they are deleted
  [ -n "$RCN" ] && [ -d "$O/gensim_cache" ] && python3 "$RC" addbin "$RCN" "$O/gensim_cache" >> "$O/rcache_bin.txt" 2>&1
  echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP rcache=$RCS ${KWT:+$KWT }$(awk -F'\t' '{print $1 "_m" $2 "\t" $6}' "$O/rows.tsv" 2>/dev/null | "$R/research/tools/eventgraph/simagg.sh")" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"; rm -rf "$O/gensim_cache"; exit 0; }
# The rungs' runs are the compiled simulator's (bench_gate.sh -> research/tools/eventgraph/gensim.sh): one binary per route
# structure, shared by the task's rungs and META seeds here. A run the generator refuses BY NAME is run by vvp instead
# (bench_gate.sh's fallback, since 2026-12-22: its stamp, rows.tsv column 6, says vvp/fallback(...)). A run the generator
# fails otherwise has the verdict line "GENSIM-FAILED ..." (or "GENSIM-REFUSED ..."), which is not a failing rung: the
# task stops with status GENSIM-REFUSED, naming the rung and the reason, and never reads it as the edge.
export GENSIM_CACHE=$O/gensim_cache
# Every judge() below runs with GATE_STOP_FIRST=1 (bench_gate.sh; research/data/speed/search/earlystop): a run ends after its
# first failing batch. Every decision here reads a FAILING run's verdict word only (pass(), refused(), SHIP-FAILED's
# status); cycles, latsum and TBATCH come from PASS runs, which the stop never touches. What a failing run loses: its
# rows.tsv verdict text (k/n, cycles, batch lists count the batches run, plus "| stopped at batch J ...") and latsum
# (column 4), its run.log / benchres.txt lines after the stop, and SHIP-FAILED's quoted verdict text.
refused() { local f; f=$(grep -l '^GENSIM-' "$O"/g/*/verdict.txt 2>/dev/null | head -1)
  [ -z "$f" ] || res GENSIM-REFUSED "($(basename "$(dirname "$f")"): $(head -1 "$f" | cut -c1-200))"; }
log "edge_task $K s$S spec $SPEC TC $TC nextpnr $NP J $J corner $OCOR${KE_BAND:+ (ke band $KE_BAND chain ${KE_CHAIN:-=band} cells ${KE_CELL:-default})}"

# 1. the route
BQ=$O/bq; HW=$BQ/hw/bq_${K}_$S
# a route sized inside nextpnr (flow v18 on: INPLACE=1, mk_board_specs.py --inplace) is built after the memory-port fix and
# rebuilds with board_rebuild.sh itself (2026-12-05); its line lengths are the sizer's last round (size_io.py's sizes.vh,
# equal to the flow's sizes_I.vh), not the spec's SIZES (the start_I.vh it was synthesised from)
IP=0; grep -q '^INPLACE=1' "$SPEC" && IP=1
if [ "$IP" = 1 ]; then
  BQ_RUNS=$BQ BQ_LANE=oe "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$O/rebuild.txt" 2>&1 < /dev/null
else
  "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$BQ" oe > "$O/rebuild.txt" 2>&1 < /dev/null
fi
grep -q "board_rebuild: $K seed $S OK" "$O/rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" | cut -c1-8)" = "$WS" ] \
  || res REBUILD-FAILED "($(tail -1 "$O/rebuild.txt" | cut -c1-120))"
if [ "$IP" = 1 ]; then
  ZL=$(ls -d "$BQ/sizer/bq_${K}_$S"/r[0-9]* 2>/dev/null | sort -V | tail -1)
  [ -s "$ZL/sizes.vh" ] || res FLOW-FAILED "(INPLACE: no sizer sizes.vh under $BQ/sizer/bq_${K}_$S)"
  cp "$ZL/sizes.vh" "$O/sizes_route.vh"; Z=$O/sizes_route.vh; log "INPLACE: line lengths from the sizer's $(basename "$ZL")"
fi
export OE_Z=$Z
XS=$BQ/r/bq_${K}_$S/xray.sdf
[ -s "$XS" ] || res FLOW-FAILED "(no prjxray SDF at $XS)"
log "rebuilt: $(tail -1 "$O/rebuild.txt" | cut -c1-150)"
# the routed-file cache (research/tools/rcache/README.md): board_rebuild.sh's route came from the route's entry (hit) or
# filled it; the compiled simulators kept in it go into GENSIM_CACHE (gensim.sh reuses one only for its own key)
RL=$(grep '^board_rebuild: rcache ' "$O/rebuild.txt" | tail -1)
case "$RL" in *"rcache hit "*) RCS=hit;; *"NOT filled"*) RCS=notfilled;; *filled*) RCS=filled;; *"not cached"*) RCS=nokey;; *) RCS=none;; esac
grep -q '^board_rebuild: rcache .*REFUSED' "$O/rebuild.txt" && RCS=refused+$RCS
log "rcache: ${RL#board_rebuild: rcache }"
RCN=$(python3 "$RC" key-ours "$SPEC" 2>/dev/null) || RCN=""
[ -n "$RCN" ] && [ -n "${GENSIM_CACHE:-}" ] && python3 "$RC" getbin "$RCN" "$GENSIM_CACHE" > "$O/rcache_bin.txt" 2>&1

# 2. vectors and expected values (measband.sh's)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
[ -n "$V" ] && [ -f "$R/$V" ] || res NO-ORACLE "(no vector file for $K)"
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > "$O/exp.txt" 2> "$O/oracle.err" || res NO-ORACLE
  ME=$O/memexp.txt
else
  ( cd "$R" && $OC < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" &&
    [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ] || res NO-ORACLE
fi
log "vectors $V ($(grep -c . "$O/exp.txt") calls${ME:+, arrays checked})"

# 3. the knife-edge rule
T0=$O/ship_trims.txt
if [ -n "$TRS" ] && [ "$TRS" != - ]; then cp "$R/$TRS" "$T0"; else : > "$T0"; fi
"$T/ke_iter.sh" "$SPEC" "$HW" "$XS" "$T0" "$O/ke" > "$O/ke_iter.out" 2>&1
KEN=ok
if [ -f "$O/ke/ke_trims.txt" ] && [ -f "$O/ke/ke_step.txt" ]; then
  KT=$O/ke/ke_trims.txt; LT=$O/ke/step_$(cat "$O/ke/ke_step.txt")/ca/rule/lines.tsv
else
  KEN=FAILED; KT=$T0; LT=$O/ke/step_0/ca/rule/lines.tsv
fi
[ -f "$LT" ] || res FLOW-FAILED "(knife-edge rule: no lines.tsv; $(tail -2 "$O/ke/log.txt" 2>/dev/null | tr '\n' ' ' | cut -c1-150))"
log "ke=$KEN: $(grep -c . "$O/ke/log.txt" 2>/dev/null) log line(s); $(tail -1 "$O/ke/log.txt" 2>/dev/null | cut -c1-150)"

# 4. the ladder
python3 "$T/ladder.py" "$Z" "$T0" "$KT" "$LT" "$O/rungs" > "$O/ladder.txt" 2>&1 || res FLOW-FAILED "(ladder.py)"
CH=(ship ke ke1); n=1; while [ -f "$O/rungs/d$n.txt" ]; do CH+=("d$n"); n=$((n + 1)); done; CH+=(all1)
L=(); prev=""
for r in "${CH[@]}"; do
  c=$(sort "$O/rungs/$r.txt" | md5sum | cut -c1-12)
  [ "$c" = "$prev" ] && continue
  L+=("$r"); prev=$c
done
log "chain: ${L[*]}"

# 5. the GLS judge
mk() {   # mk RUNG: the rung's bits (mkrung.sh), once
  [ -s "$O/h/$1/md5.txt" ] && return 0
  "$T/mkrung.sh" "$SPEC" "$HW" "$O/rungs/$1.txt" "$O/h/$1" > "$O/h_$1.txt" 2>&1
}
judge() {   # judge RUNG META TBATCH_NS -> $O/g/RUNG_mMETA/verdict.txt
  local r=$1 m=$2 W=$O/g/${1}_m$2
  [ -s "$W/verdict.txt" ] && return 0
  mkdir -p "$W"
  if ! [ -s "$O/h/$r/md5.txt" ]; then echo "MKRUNG-FAILED $(tail -1 "$O/h_$r.txt")" > "$W/verdict.txt"; return 0; fi
  local pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
  # An EMPTY verdict is the judge failing, not the rung (2026-12-14: with many judges at once, xray's prjxray-db file
  # lock timed out -- "ERROR TIMEOUT: could not lock file" in meas/xray.log -- and pass() read the empty line as a fail,
  # stopping two local edges a rung early).  Re-judge it, up to 3 tries; a rung still empty after that fails as before.
  local try
  for try in 1 2 3; do
    ( [ -n "$ME" ] && export GATE_MEMEXP=$ME
      GATE_STOP_FIRST=1 GATE_PLUSARGS=$pa GATE_TBATCH=$3 "$R/research/tools/margin/margin_gate.sh" "$O/h/$r" "$K" "$R/$V" "$O/exp.txt" "$W/meas" "$OCOR" \
        < /dev/null 2>&1 | tail -1 ) > "$W/verdict.txt"
    [ -s "$W/verdict.txt" ] && break
    log "judge $r META $m: empty verdict, try $try ($(tail -1 "$W/meas/xray.log" 2>/dev/null | cut -c1-120))"
    [ $try -lt 3 ] && { rm -rf "$W/meas"; sleep $((${OE_JUDGE_RETRY_SLEEP:-30} * try)); }
  done
  grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' "$W/meas/env/run.log" > "$W/benchres.txt" 2>/dev/null
  cp "$W/meas/env/kwin.txt" "$W/kwin.txt" 2>/dev/null   # the kernel window (bench_gate.sh; research/data/kwin): not in benchres.txt
  find "$W/meas" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name 'delays.bin' \) -delete 2>/dev/null
  find "$W/meas" -type d -name fid -exec rm -rf {} + 2>/dev/null
  local st; st=$(head -1 "$W/meas/env.simstamp.txt" 2>/dev/null); st=${st:-sim=none shadow=-}
  case "$st" in *shadow=DIFFERS*) log "SHADOW DIFFERS: judge $r META $m: $st (kept in $W/meas/env.shadow)";; esac
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$r" "$m" "$(head -1 "$W/verdict.txt" | cut -c1-160)" "$(latsum "$W/benchres.txt")" \
    "$(awk '{print $4}' "$O/h/$r/md5.txt")" "$st" >> "$O/rows.tsv"
  log "run $r META $m: $(head -1 "$W/verdict.txt" | cut -c1-120)"
}
latsum() {   # suite_one.sh's lat_call_sum_ns for one run (per call latmin x the bench period of that line, fclk_ps: bench_gate.sh
  # runs the bench at bench_sta.py's period, 12 ns or longer at smax -- benchclk3, audit T273 B3-4; the last line of a batch).
  # A line without fclk_ps: 12 ns at meas (bench_gate.sh's period there), else NA (the period is not known)
  python3 - "$1" "$OCOR" <<'PY'
import re, sys
per = {}
for l in open(sys.argv[1]):
    d = dict(re.findall(r"(\w+)=(\S+)", l))
    if l.startswith("BENCHRES") and "batch" in d and "latmin" in d:
        if "fclk_ps" not in d and sys.argv[2] != "meas":
            print("NA"); sys.exit(0)
        per[int(d["batch"])] = int(d["latmin"]) * int(d.get("fclk_ps", 12000)) // 1000
print(sum(per.values()) if per else "NA")
PY
}
pass() { head -1 "$O/g/${1}_m$2/verdict.txt" 2>/dev/null | grep -q '^PASS '; }
killtree() { local c; for c in $(pgrep -P "$1"); do killtree "$c"; done; kill "$1" 2>/dev/null; }
batch() {   # batch TBATCH_NS RUNG... : judge the rungs (longest first) at META 0 at once. Returns once every rung ABOVE the
  # first failing one has its verdict; rungs BELOW it are stopped, since the chain is monotone and the loop after this
  # reads only the first failure in order, so their verdicts cannot move EDGE or FIRST_FAIL.  (2026-12-14: a failing
  # rung can stall and simulate to TEND -- fold64 s1's d6 ran 1 h 50 locally after d5 had failed in 10 min, and the
  # farm task ran out of its 400 min; digitdiv s1's d6 the same.)  OE_BATCH_POLL: seconds between checks.
  local tb=$1; shift; local -a B=("$@") P=(); local k f r st
  for r in "${B[@]}"; do judge "$r" 0 "$tb" & P+=($!); done
  while :; do
    f=""; st=1
    for k in "${!B[@]}"; do
      if kill -0 "${P[$k]}" 2>/dev/null; then st=0; elif [ -z "$f" ] && ! pass "${B[$k]}" 0; then f=$k; fi
      [ -n "$f" ] && break
    done
    if [ -n "$f" ]; then   # stop the rungs below f; the rungs above it may still run (one may fail too): wait for them
      for k in "${!B[@]}"; do
        [ "$k" -gt "$f" ] || continue
        kill -0 "${P[$k]}" 2>/dev/null || continue
        killtree "${P[$k]}"; mkdir -p "$O/g/${B[$k]}_m0"; echo "STOPPED below ${B[$f]}, which failed" > "$O/g/${B[$k]}_m0/verdict.txt"
        log "run ${B[$k]} META 0: STOPPED (below ${B[$f]}, which failed; its verdict cannot move the edge)"
      done
      st=1; for k in "${!B[@]}"; do [ "$k" -lt "$f" ] && kill -0 "${P[$k]}" 2>/dev/null && st=0; done
    fi
    [ $st = 1 ] && break
    sleep "${OE_BATCH_POLL:-10}"
  done
  wait
}
cyc() { head -1 "$O/g/${1}_m$2/verdict.txt" | sed -n 's/.* cycles \([0-9]*\).*/\1/p'; }

mk ship; judge ship 0 1200000
refused
pass ship 0 || res SHIP-FAILED "($(head -1 "$O/g/ship_m0/verdict.txt" | cut -c1-120))"
MB=$(awk -F'\t' -v k="$K" -v s="$S" '$1 == k && $2 == s {print $3}' "$R/research/data/corner/measband_v16/gls_rows.tsv" | head -1 | sed -n 's/.* cycles \([0-9]*\).*/\1/p')
REPRO=none; [ "$OCOR" = meas ] || { REPRO=na; MB=; }; [ -n "$MB" ] && { [ "$MB" = "$(cyc ship 0)" ] && REPRO=same || REPRO="different($MB)"; }
TB=$(python3 - "$O/g/ship_m0/benchres.txt" <<'PY'
import re, sys
t = [int(m.group(1)) for m in (re.search(r"\bt=(\d+)", l) for l in open(sys.argv[1]) if l.startswith("BENCHRES")) if m]
dt = [b - a for a, b in zip([0] + t, t)]
print(max(30000, 8 * max(dt) // 1000) if dt else 1200000)
PY
)
log "ship PASS, cycles $(cyc ship 0), measband_v16 $REPRO; GATE_TBATCH for the rungs below: $TB ns"

ff=""; i=1; N=${#L[@]}
while [ $i -lt $N ] && [ -z "$ff" ]; do
  B=("${L[@]:$i:$J}")
  for r in "${B[@]}"; do mk "$r"; done
  batch "$TB" "${B[@]}"
  refused
  for k in "${!B[@]}"; do pass "${B[$k]}" 0 || { ff=$((i + k)); break; }; done
  i=$((i + J))
done
c=$(( ${ff:-$N} - 1 ))
while [ $c -ge 0 ]; do
  judge "${L[$c]}" 1 "$TB" & judge "${L[$c]}" 2 "$TB" & wait
  refused
  pass "${L[$c]}" 1 && pass "${L[$c]}" 2 && break
  c=$((c - 1))
done
[ $c -ge 0 ] || res SHIP-META-FAILED "(ship fails at META 1 or 2)"
E=${L[$c]}; F=${L[$((c + 1))]:-none}
ST=EDGE; [ -z "$ff" ] && [ "$F" = none ] && ST=EDGE-AT-FLOOR
rm_e=$(grep "^$E " "$O/ladder.txt" | sed -n 's/.*removes *\([0-9]*\) element.*/\1/p')
ls_=$(latsum "$O/g/ship_m0/benchres.txt"); le=$(latsum "$O/g/${E}_m0/benchres.txt")
# the kernel window (owner 2026-12-22 22:34 UTC; cells/gls/ps/kwin_sum.py via bench_gate.sh's kwin.txt; run 1 per vector, owner
# 23:16): the SHIP run's kwin= / kwtail= tokens go beside sim= / shadow= (res: KWT); kwin_edge= is the edge rung's window.
# The edge search above reads none of them.
kws() { sed -n "s/.* $2=\([^ ]*\).*/\1/p" "$O/g/${1}_m0/kwin.txt" 2>/dev/null | grep . || echo "NA(no-kwin.txt)"; }
KWT="kwin=$(kws ship kwin) kwtail=$(kws ship kwtail)"
RT=$(python3 -c "import sys; a, b = sys.argv[1:]; print('%.4f' % (float(b) / float(a)) if a not in ('NA', '0') and b != 'NA' else 'NA')" "$ls_" "$le")
res "$ST" "edge=$E first_fail=$F removed=${rm_e:-NA} lat_ship=$ls_ lat_edge=$le ratio=$RT cyc_ship=$(cyc ship 0) cyc_edge=$(cyc "$E" 0) ship_repro=$REPRO ke=$KEN runs=$(grep -c . "$O/rows.tsv") kwin_edge=$(kws "$E" kwin)"
