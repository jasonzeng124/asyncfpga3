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
#   1''. a rows-only reference (mkref.py of a local edge: rows.tsv only, "run ship_m0 verdict_md5 NONE"; the p8 / comp2 /
#      comp4 local edges): there is no recorded vvp ship run to compare the generator with, and GS_LADDER=1's fresh vvp is
#      refused after the switch.  gs_task.sh still makes ship's bits (trims from the spec's TRIMS when the reference says
#      NONE; fasm md5 = the reference's rungmd5 ship) and stops (NO-CHECK reason=rows-only-reference); the meas run is then
#      margin_gate.sh / bench_gate.sh with GENSIM_SHADOW=force: the generator's run AND switch_land's vvp of the same image
#      in this task, compared byte for byte (log, verdict, benchres, [0, 3 us] trace).  gs=ROWS-VVP when the shadow is SAME
#      and the verdict line (cycles included) and lat = the reference's ship row; else gs=ROWS-VVP-DIFFERS(<what>)
#      (status NOT-SAME).  A row with gs=ROWS-VVP is checked against today's vvp of the same bits, not a recorded run.
# result.txt (one line): status=OK|NO-KWIN|NOT-SAME|SHIP-FAILED|NO-CHECK|CONTROL-FAILED kernel= seed= form= set= then per corner
#   kwin_meas_ps (the call set's kernel window, ps: RUN 1's window per vector, owner 23:16 item 4) lat_meas_ns
#   (bench-inclusive, latmin x 12) verdict_meas tail_meas_ps / rtz_meas_ps / tail_status_meas (run 1's tail per vector,
#   done rise -> done fall, and its rtz, the bench's ack rise -> done fall: cells/gls/ps/kwin_sum.py) runs_differ_meas
#   (vectors whose latmin != latmax)
#   kwin_smax_ps lat_smax_ns verdict_smax; lat_rec_ns (the reference's lat_ship) lat_repro=same|differs; gs=<gs_task status> (ROWS-VVP: 1'');
#   kwin= kwtail= (the meas run's tokens, cells/gls/ps/kwin_sum.py), the simulator stamp (sim=gensim gen= gen_mode= gen_md5=,
#   from gs_task.sh; for a FALLBACK meas run bench_gate.sh's
#   sim= shadow= instead of sim=gensim) and nextpnr=, then the smax run's bench_gate.sh stamp sim_smax= shadow_smax= (NA
#   without one). OK = SAME + both kernel windows whole (kwin_status ok) + both verdicts PASS + both controls ok: ctl_fail= ctl_flip=
#   (research/tools/ctl/route_ctl.sh at meas, before the stamps; sim_ctl= shadow_ctl= their runs' stamp; CONTROL-FAILED
#   when either is BAD; '-' on a route that is not OK).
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
  local l x=${2:-}; l=$(head -1 "$1/env.simstamp.txt" 2>/dev/null)   # ${2:-}: under set -u a bare $2 killed the 1-argument call
  echo "sim$x=$(echo "$l" | sed -n 's/^sim=\([^ ]*\).*/\1/p' | grep . || echo NA) shadow$x=$(echo "$l" | sed -n 's/.* shadow=\([^ ]*\).*/\1/p' | grep . || echo NA)"
}
shipbits() {   # ship's bits (gs/h/ship) are the reference's: fasm md5 = its rungmd5 ship
  local fr fm; fr=$(sed -n 's/^rungmd5 ship .*fasm \([0-9a-f]*\).*/\1/p' "$REF" | head -1); fm=$(sed -n 's/.*fasm \([0-9a-f]*\).*/\1/p' "$G/h/ship/md5.txt" 2>/dev/null | head -1)
  [ -n "$fr" ] && [ "$fm" = "$fr" ]
}
gate() {   # gate CORNER WORK: margin_gate.sh on ship's bits (the flow's judge: bench_gate.sh, the kernel-window monitor on)
  ( [ -s "$G/memexp.txt" ] && export GATE_MEMEXP=$G/memexp.txt
    GENSIM_CACHE=$G/bin GATE_STOP_FIRST=1 GATE_TBATCH=1200000 "$R/research/tools/margin/margin_gate.sh" "$G/h/ship" "$K" "$R/$V" \
      "$G/exp.txt" "$2" "$1" < /dev/null 2>&1 | tail -1 )
}
# 1'. a route the generator refuses (gs_task.sh: ship NO-CHECK "generator refused"): the meas run through margin_gate.sh, i.e.
# bench_gate.sh, which runs vvp for a refused route and stamps it (owner 22:12 UTC: coverage, not a knob) once that layer is in
# this checkout; else its line is GENSIM-REFUSED and this route stays NO-CHECK. lat_repro is then the outcome check.
if [ ! -s "$X/kwin.txt" ] && grep -q 'refused' "$G/g/ship/nocheck.txt" 2>/dev/null && [ -s "$G/h/ship/md5.txt" ] && shipbits && [ -s "$G/exp.txt" ]; then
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
# 1''. a rows-only reference: the meas run with switch_land's vvp of the same image (GENSIM_SHADOW=force), see the header
if [ ! -s "$X/kwin.txt" ] && grep -q 'reason=rows-only-reference' "$G/result.txt" 2>/dev/null && [ -f "$G/g/ship/ok" ] && shipbits \
   && [ -s "$G/exp.txt" ]; then
  ( export GENSIM_SHADOW=force; gate meas "$O/meas" ) > "$O/verdict_meas.txt"
  E1=$O/meas/env
  KM=$(fv kwin_call_sum_ps "$E1/kwin.txt"); KSM=$(fv kwin_status "$E1/kwin.txt"); LM=$(fv lat_call_sum_ns "$E1/kwin.txt")
  TM="tail_meas_ps=$(fv kwin_tail_sum_ps "$E1/kwin.txt" | grep . || echo NA) rtz_meas_ps=$(fv kwin_rtz_sum_ps "$E1/kwin.txt" | grep . || echo NA) tail_status_meas=$(fv kwin_tail_status "$E1/kwin.txt" | grep . || echo NA) runs_differ_meas=$(fv lat_runs_differ "$E1/kwin.txt" | grep . || echo NA)"
  VM=$(head -1 "$O/verdict_meas.txt" | cut -d' ' -f1-2)
  LRP=differs; [ -n "$LM" ] && [ "$LM" = "$LR" ] && LRP=same
  STAMP="$(sstamp "$O/meas") ${STAMP#sim=gensim }"
  # the checks: the shadow SAME; the verdict line (cycles included) and lat = the reference's ship row (row ship 0) and
  # its recorded lat_ship
  SHW=$(sed -n 's/.* shadow=\([^ ]*\).*/\1/p' "$O/meas/env.simstamp.txt" 2>/dev/null | head -1)
  RVL=$(awk -F'\t' '$1 == "row" && $2 == "ship" && $3 == "0" {print $4; exit}' "$REF" | sed 's/ *$//')
  RLT=$(awk -F'\t' '$1 == "row" && $2 == "ship" && $3 == "0" {print $5; exit}' "$REF")
  GVL=$(head -1 "$O/verdict_meas.txt" | sed 's/ *$//')
  why=""
  case "$SHW" in SAME\(*) ;; *) why="$why,shadow=${SHW:-none}";; esac
  [ -n "$RVL" ] && [ "$GVL" = "$RVL" ] || why="$why,verdict($(echo "$GVL" | tr ' ' '_')!=ref_row:$(echo "$RVL" | tr ' ' '_'))"
  [ -n "$LM" ] && [ "$LM" = "$RLT" ] && [ "$LM" = "$LR" ] || why="$why,lat(${LM:-NA}!=ref_row:${RLT:-NA}/lat_ship:${LR:-NA})"
  if [ -z "$why" ]; then GST=ROWS-VVP; else GST="ROWS-VVP-DIFFERS(${why#,})"; fi
  echo "rows-only reference: meas run + forced vvp shadow; shadow=$SHW; verdict '$GVL' vs ref row '$RVL'; lat $LM vs ref row $RLT / lat_ship $LR -> gs=$GST" > "$O/rows_check.txt"
  log "$(cat "$O/rows_check.txt")"
  cp "$E1/kwin.tsv" "$O/kwin_meas.tsv" 2>/dev/null; cp "$E1/kwin.txt" "$O/kwin_meas.txt" 2>/dev/null
  grep -E '^KW(IN|TAIL) ' "$E1/run.log" > "$O/kwin_lines_meas.txt" 2>/dev/null
fi
# 2. smax on the same bits (only bits whose fasm md5 is the reference's)
KS=NA; KSS=skipped; LS=NA; VS=skipped; TS="tail_smax_ps=NA rtz_smax_ps=NA tail_status_smax=skipped"
if [ "${KW_SMAX:-1}" = 1 ] && [ -s "$G/h/ship/md5.txt" ] && shipbits && [ -s "$G/exp.txt" ]; then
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
case "$GST" in SAME|ROWS-VVP) ;; FALLBACK) [ "$LRP" = same ] || st=NOT-SAME;; NO-CHECK|NONE) st=NO-CHECK;; *) st=NOT-SAME;; esac
if [ "$st" = OK ]; then
  case "$VM" in PASS*) ;; *) st=SHIP-FAILED;; esac
  [ "${KW_SMAX:-1}" = 1 ] && case "$VS" in PASS*) ;; *) st=SHIP-FAILED;; esac
fi
if [ "$st" = OK ]; then
  [ "$KSM" = ok ] || st=NO-KWIN
  [ "${KW_SMAX:-1}" = 1 ] && [ "$KSS" != ok ] && st=NO-KWIN
fi
# the controls (PROGRAM 4.3, owner 2026-12-22 23:16 item 4: "every judged route proves its judge can fail"): on a route this
# task judged OK, research/tools/ctl/route_ctl.sh at meas on ship's bits -- every delay line at 1 element must FAIL, one
# flipped expected word (from the C) must fail exactly its call -- with the meas run's settings (TBATCH 1.2 ms, arrays,
# the task's compiled simulators). Either BAD: status CONTROL-FAILED (the route is not judged). Not OK: ctl_fail=- ctl_flip=-.
CTL="ctl_fail=- ctl_flip=-"
if [ "$st" = OK ]; then
  CTL=$( ( [ -s "$G/memexp.txt" ] && export GATE_MEMEXP=$G/memexp.txt
           GENSIM_CACHE=$G/bin GATE_TBATCH=1200000 "$R/research/tools/ctl/route_ctl.sh" "$G/h/ship" "${K}_bench_gen" "$O/ctl" "$R/$V" \
             "$G/exp.txt" meas < /dev/null 2> "$O/ctl.err" | tail -1 ) )
  case $CTL in "ctl_fail="*" ctl_flip="*) ;; *) CTL="ctl_fail=BAD(tool:route_ctl.sh_printed_no_line) ctl_flip=BAD(tool:route_ctl.sh_printed_no_line)";; esac
  [ "$CTL" = "ctl_fail=ok ctl_flip=ok" ] || st=CONTROL-FAILED
  STAMP="$STAMP $("$R/research/tools/eventgraph/simagg.sh" "$O/ctl/ctl_stamps.tsv" 2>/dev/null | sed 's/^sim=/sim_ctl=/; s/ shadow=/ shadow_ctl=/')"
  log "controls: $CTL ($(tail -1 "$O/ctl/ctl.txt" 2>/dev/null))"
fi
echo "status=$st kernel=$K seed=$S kwin_meas_ps=${KM:-NA} lat_meas_ns=${LM:-NA} verdict_meas=${VM// /_} kwin_status_meas=${KSM:-NA} kwin_smax_ps=${KS:-NA} lat_smax_ns=${LS:-NA} verdict_smax=${VS// /_} kwin_status_smax=${KSS:-NA} $TM $TS lat_rec_ns=${LR:-NA} lat_repro=$LRP gs=$GST kw_task=v3 $KWT $CTL $STAMP" > "$O/result.txt"
log "RESULT $(cat "$O/result.txt")"
if [ "${KW_KEEP:-0}" != 1 ]; then
  find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
    -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
  find "$O" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
  rm -rf "$G/bq" "$G/bin"; git -C "$R" worktree prune 2>/dev/null
fi
exit 0
