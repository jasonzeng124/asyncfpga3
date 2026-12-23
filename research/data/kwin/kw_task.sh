#!/bin/bash
# kw_task.sh SPEC REF OUTDIR -- the re-time of one SHIPPED route on the compiled simulator (research/data/kwin/README.md):
# owner 2026-12-22 22:34 UTC ("ofc we should measure kernel only time": our per-call time is the GLS kernel window) and
# 22:38 UTC ("the headline is STATIC timing on both sides": ours is measured at the route as SHIPPED, never on lines a GLS
# edge search trimmed). Nothing here searches an edge.
#   SPEC  the route's board spec (ours_v30.tsv / ours_val.tsv's spec column); REF its packed vvp reference
#         (research/data/speed/gen/suite/ref*/, mkref.py of the edge task that recorded it: ship's trims, ship_m0's
#         benchres / verdict md5s, the recorded result line with lat_ship).
# Steps:
#   1. meas (margin_gate.sh `meas`, the measured band): gs_task.sh with GS_RUNSEL=ship_m0 GS_TRACE=0 GS_KEEP=1 -- the route
#      rebuilt (SDF md5 = the spec's), ship's bits from the reference's trims (fasm md5 = the reference's), the GLS
#      environment with the kernel-window monitor, the generator's run at TBATCH 1.2 ms. Its status SAME = the run's BENCHRES
#      lines and verdict are byte-identical to the recorded vvp ship run's, so the bench-inclusive figure reproduces the
#      recorded lat_ship (checked again here as lat_repro). The kernel window: g/ship_m0/kwin.txt (cells/gls/ps/kwin_sum.py).
#   2. smax (the SLOW_MAX column, every arc at SLOW_MAX): margin_gate.sh smax on the same bits (gs/h/ship), TBATCH 1.2 ms,
#      the same vectors / expected values / arrays, the binary shared with step 1 (GENSIM_CACHE). No reference.
#      KW_SMAX=0 skips it.
# result.txt (one line): status=OK|NO-KWIN|NOT-SAME|SHIP-FAILED|NO-CHECK kernel= seed= form= set= then per corner
#   kwin_meas_ps (the call set's kernel window, ps: RUN 1's window per vector, owner 23:16 item 4) lat_meas_ns
#   (bench-inclusive, latmin x 12) verdict_meas tail_meas_ps / rtz_meas_ps / tail_status_meas (run 1's tail per vector,
#   done rise -> done fall, and its rtz, the bench's ack rise -> done fall: cells/gls/ps/kwin_sum.py) runs_differ_meas
#   (vectors whose latmin != latmax)
#   kwin_smax_ps lat_smax_ns verdict_smax; lat_rec_ns (the reference's lat_ship) lat_repro=same|differs; gs=<gs_task status>;
#   kwin= kwtail= (the meas run's tokens, cells/gls/ps/kwin_sum.py), the simulator stamp (sim=gensim gen= gen_mode= gen_md5=,
#   from gs_task.sh; for a FALLBACK meas run bench_gate.sh's
#   sim= shadow= instead of sim=gensim) and nextpnr=, then the smax run's bench_gate.sh stamp sim_smax= shadow_smax= (NA
#   without one). OK = SAME + both kernel windows whole (kwin_status ok) + both verdicts PASS.
set -uo pipefail
SPEC=$(readlink -f "$1"); REF=$(readlink -f "$2"); O=$3
R=$(cd "$(dirname "$0")/../../.." && pwd); PS=$R/cells/gls/ps
mkdir -p "$O"; O=$(cd "$O" && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
fv() { sed -n "s/.*\\b$1=\\([^ ]*\\).*/\\1/p" "$2" 2>/dev/null | head -1; }
log "kw_task $K s$S spec $SPEC ref $REF TC ${TC:-unset}"
# 1. meas through gs_task.sh
GS_KEEP=1 GS_RUNSEL=ship_m0 GS_TRACE=0 GS_J=${GS_J:-${JOBS:-2}} "$R/research/data/speed/gen/suite/gs_task.sh" "$SPEC" "$REF" "$O/gs" \
  > "$O/gs.log" 2>&1
G=$O/gs; X=$G/g/ship_m0
GST=$(fv status "$G/result.txt"); GST=${GST:-NONE}
STAMP="sim=gensim gen=$(fv gen "$G/result.txt") gen_mode=$(fv gen_mode "$G/result.txt") gen_md5=$(fv gen_md5 "$G/result.txt") nextpnr=$(fv nextpnr "$G/result.txt")"
KM=$(fv kwin_call_sum_ps "$X/kwin.txt"); KSM=$(fv kwin_status "$X/kwin.txt"); LM=$(fv lat_call_sum_ns "$X/kwin.txt")
TM="tail_meas_ps=$(fv kwin_tail_sum_ps "$X/kwin.txt" | grep . || echo NA) rtz_meas_ps=$(fv kwin_rtz_sum_ps "$X/kwin.txt" | grep . || echo NA) tail_status_meas=$(fv kwin_tail_status "$X/kwin.txt" | grep . || echo NA) runs_differ_meas=$(fv lat_runs_differ "$X/kwin.txt" | grep . || echo NA)"
VM=$(head -1 "$X/verdict.txt" 2>/dev/null | cut -d' ' -f1-2)
LR=$(sed -n 's/^result .*lat_ship=\([^ ]*\).*/\1/p' "$REF" | head -1)
LRP=differs; [ -n "$LM" ] && [ "$LM" = "$LR" ] && LRP=same
cp "$X/kwin.tsv" "$O/kwin_meas.tsv" 2>/dev/null; cp "$X/kwin.txt" "$O/kwin_meas.txt" 2>/dev/null
grep -E '^KW(IN|TAIL) ' "$X/run.log" > "$O/kwin_lines_meas.txt" 2>/dev/null
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; read -r V _ <<< "$(eval "$CASE"; echo "$V x")"
sstamp() {   # sstamp WORK [SUFFIX]: bench_gate.sh's simulator stamp of WORK/env as blank-free tokens sim[SUFFIX]= shadow[SUFFIX]=
  local l; l=$(head -1 "$1/env.simstamp.txt" 2>/dev/null)
  echo "sim$2=$(echo "$l" | sed -n 's/^sim=\([^ ]*\).*/\1/p' | grep . || echo NA) shadow$2=$(echo "$l" | sed -n 's/.* shadow=\([^ ]*\).*/\1/p' | grep . || echo NA)"
}
gate() {   # gate CORNER WORK: margin_gate.sh on ship's bits (the flow's judge: bench_gate.sh, the kernel-window monitor on)
  ( [ -s "$G/memexp.txt" ] && export GATE_MEMEXP=$G/memexp.txt
    GENSIM_CACHE=$G/bin GATE_STOP_FIRST=1 GATE_TBATCH=1200000 "$R/research/tools/margin/margin_gate.sh" "$G/h/ship" "$K" "$R/$V" \
      "$G/exp.txt" "$2" "$1" < /dev/null 2>&1 | tail -1 )
}
# 1'. a route the generator refuses (gs_task.sh: ship NO-CHECK "generator refused"): the meas run through margin_gate.sh, i.e.
# bench_gate.sh, which runs vvp for a refused route and stamps it (owner 22:12 UTC: coverage, not a knob) once that layer is in
# this checkout; else its line is GENSIM-REFUSED and this route stays NO-CHECK. lat_repro is then the outcome check.
if [ ! -s "$X/kwin.txt" ] && grep -q 'refused' "$G/g/ship/nocheck.txt" 2>/dev/null && [ -s "$G/h/ship/md5.txt" ] && [ -s "$G/exp.txt" ]; then
  gate meas "$O/meas" > "$O/verdict_meas.txt"
  E1=$O/meas/env
  KM=$(fv kwin_call_sum_ps "$E1/kwin.txt"); KSM=$(fv kwin_status "$E1/kwin.txt"); LM=$(fv lat_call_sum_ns "$E1/kwin.txt")
  TM="tail_meas_ps=$(fv kwin_tail_sum_ps "$E1/kwin.txt" | grep . || echo NA) rtz_meas_ps=$(fv kwin_rtz_sum_ps "$E1/kwin.txt" | grep . || echo NA) tail_status_meas=$(fv kwin_tail_status "$E1/kwin.txt" | grep . || echo NA) runs_differ_meas=$(fv lat_runs_differ "$E1/kwin.txt" | grep . || echo NA)"
  VM=$(head -1 "$O/verdict_meas.txt" | cut -d' ' -f1-2)
  LRP=differs; [ -n "$LM" ] && [ "$LM" = "$LR" ] && LRP=same
  # bench_gate.sh's stamp (switch_land (b): WORK/env.simstamp.txt, "sim=<SIM> shadow=<SHADOW>") replaces sim=gensim
  case "$VM" in GENSIM-*) ;; *) GST=FALLBACK; STAMP="$(sstamp "$O/meas") ${STAMP#sim=gensim }";; esac
  cp "$E1/kwin.tsv" "$O/kwin_meas.tsv" 2>/dev/null; cp "$E1/kwin.txt" "$O/kwin_meas.txt" 2>/dev/null
  grep -E '^KW(IN|TAIL) ' "$E1/run.log" > "$O/kwin_lines_meas.txt" 2>/dev/null
fi
# 2. smax on the same bits
KS=NA; KSS=skipped; LS=NA; VS=skipped; TS="tail_smax_ps=NA rtz_smax_ps=NA tail_status_smax=skipped"
if [ "${KW_SMAX:-1}" = 1 ] && [ -s "$G/h/ship/md5.txt" ] && [ -s "$G/exp.txt" ]; then
  gate smax "$O/smax" > "$O/verdict_smax.txt"
  E2=$O/smax/env
  KS=$(fv kwin_call_sum_ps "$E2/kwin.txt"); KSS=$(fv kwin_status "$E2/kwin.txt"); LS=$(fv lat_call_sum_ns "$E2/kwin.txt")
  TS="tail_smax_ps=$(fv kwin_tail_sum_ps "$E2/kwin.txt" | grep . || echo NA) rtz_smax_ps=$(fv kwin_rtz_sum_ps "$E2/kwin.txt" | grep . || echo NA) tail_status_smax=$(fv kwin_tail_status "$E2/kwin.txt" | grep . || echo NA)"
  VS=$(head -1 "$O/verdict_smax.txt" | cut -d' ' -f1-2)
  cp "$E2/kwin.tsv" "$O/kwin_smax.tsv" 2>/dev/null; cp "$E2/kwin.txt" "$O/kwin_smax.txt" 2>/dev/null
  grep -E '^KW(IN|TAIL) ' "$E2/run.log" > "$O/kwin_lines_smax.txt" 2>/dev/null
  grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' "$E2/run.log" > "$O/benchres_smax.txt" 2>/dev/null
  STAMP="$STAMP $(sstamp "$O/smax" _smax)"
fi
# the meas run's result-line tokens (kwin_sum.py's kwin= / kwtail=, beside sim=)
KWT="kwin=$(sed -n 's/.* kwin=\([^ ]*\).*/\1/p' "$O/kwin_meas.txt" 2>/dev/null | grep . || echo 'NA(no-kwin.txt)') kwtail=$(sed -n 's/.* kwtail=\([^ ]*\).*/\1/p' "$O/kwin_meas.txt" 2>/dev/null | grep . || echo 'NA(no-kwin.txt)')"
st=OK
case "$GST" in SAME) ;; FALLBACK) [ "$LRP" = same ] || st=NOT-SAME;; NO-CHECK|NONE) st=NO-CHECK;; *) st=NOT-SAME;; esac
if [ "$st" = OK ]; then
  case "$VM" in PASS*) ;; *) st=SHIP-FAILED;; esac
  [ "${KW_SMAX:-1}" = 1 ] && case "$VS" in PASS*) ;; *) st=SHIP-FAILED;; esac
fi
if [ "$st" = OK ]; then
  [ "$KSM" = ok ] || st=NO-KWIN
  [ "${KW_SMAX:-1}" = 1 ] && [ "$KSS" != ok ] && st=NO-KWIN
fi
echo "status=$st kernel=$K seed=$S kwin_meas_ps=${KM:-NA} lat_meas_ns=${LM:-NA} verdict_meas=${VM// /_} kwin_status_meas=${KSM:-NA} kwin_smax_ps=${KS:-NA} lat_smax_ns=${LS:-NA} verdict_smax=${VS// /_} kwin_status_smax=${KSS:-NA} $TM $TS lat_rec_ns=${LR:-NA} lat_repro=$LRP gs=$GST kw_task=v2 $KWT $STAMP" > "$O/result.txt"
log "RESULT $(cat "$O/result.txt")"
if [ "${KW_KEEP:-0}" != 1 ]; then
  find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
  find "$O" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
  rm -rf "$G/bq" "$G/bin"; git -C "$R" worktree prune 2>/dev/null
fi
exit 0
