#!/usr/bin/env bash
# route_ctl.sh HWDIR DESIGN WORK VECFILE EXPFILE POINT [XRAY_SDF [XRAY4_SDF]] -- the two controls that show a judged route's judge can
# FAIL on that route (owner 2026-12-22 23:16 item 4: "every judged route gets one must-FAIL point (ours: every line at 1
# element ...) and one flipped expected word that must fail exactly that call. Seconds on the generator."; PROGRAM 4.3;
# design research/data/speed/held/switch_land/MUSTFAIL.md). Called ONCE per judged route, after its verdict, by the
# script that makes the verdict (research/tools/suite/suite_one.sh; research/data/kwin/kw_task.sh), never inside
# bench_gate.sh, draw() or rule() (their texts and git ids are memo keys: this is a new file).
#   HWDIR / DESIGN   the judged route (DESIGN_routed.json, DESIGN.fasm, DESIGN.bit, DESIGN.sdf; the untrimmed json / fasm
#                    when the route was trimmed by LUT INIT)
#   VECFILE EXPFILE  the route's vectors and the expected values the caller made FROM THE C (never from a run); with
#                    GATE_MEMEXP set (the C's arrays per call), the arrays too. The judge's other settings (GATE_NRUNS,
#                    GATE_TBATCH, GATE_PLUSARGS, GATE_RUNTS) are the caller's environment, as its verdict runs had them.
#   POINT            the delay-model point of one of the verdict's own runs, run through the same judge:
#                    max | min | worst | draw:K | env  -> research/tools/eventgraph/bench_gate.sh COL
#                    m50:K | m36:K | m36s:K            -> research/tools/corner/bench_gate_mNN.sh K (suite_one.sh DRAW_MODEL)
#                    meas | smax                       -> research/tools/margin/margin_gate.sh CORNER (kw_task.sh)
#   XRAY_SDF         the route's prjxray SDF (copied into each run's work dir; else bench_gate.sh makes it)
#   XRAY4_SDF        the route's prjxray SDF with all four corner values (cells/gls/fid/xray_delay.py with FAST_MAX: what
#                    research/tools/verdict/signoff_verdict.sh reads), for ctl_fail's static sign-off at all1; without it
#                    that sign-off cannot run and ctl_fail is BAD(tool:..)
# The controls (both with GATE_STOP_FIRST=1: the generator ends a run after its first failing batch):
#   ctl_fail  the MUST-FAIL point: the route with EVERY delay line its bits can shorten at 1 element (research/tools/auto/
#             trim_lines.py --list / --partial on the untrimmed route: LUT INIT only, no re-place / re-route; then the
#             bitstream, as research/tools/ouredge/mkrung.sh makes a rung's). Symmetric lines (LUT1 elements: no bits can
#             shorten them) stay at their length and are counted in ctl.txt; a route with no line to shorten is
#             BAD(no_line_to_shorten). At that point, both judges of the suite verdict run:
#               (b) THE STATIC SIGN-OFF, research/tools/verdict/signoff_verdict.sh on the all1 routed JSON (its trimmed
#                   INITs: every walk sees each shortened line at 1 element) with XRAY4_SDF, at SLOW and at FAST: it must
#                   show gating rows (NOT-CLEAN) at a corner. THIS DECIDES the control (v34.1c; journal 02:10 12-24,
#                   crcu8): the static check at both corners is the verdict that decides a race (PROGRAM 4.3), so the
#                   must-FAIL point has to show that judge failing on the error that matters, lines too short.
#                   Both corners CLEAN at all1 is BAD(static_CLEAN_at_all1:gls_<verdict>): the deciding judge cannot fail
#                   on this route -- also when the GLS below FAILs (then the static rule missed a failure the simulation
#                   saw). A NO-CHECK at either corner, or no XRAY4_SDF, is BAD(tool:..).
#               (a) THE SIMULATION at POINT (suite_one.sh calls it at vertex v1: chains at SLOW_MIN, every other arc at
#                   SLOW_MAX), with the route's vectors and expected values: recorded in ctl.txt ("verdict at all1"), a
#                   diagnostic beside (b), as the vertex runs are beside the verdict; a run that did not give a verdict
#                   is BAD(tool:..). It cannot decide: where the sizer left the lines near 1 element (crcu8 x2 s1: 22
#                   elements removed from 10 lines, 19 lines already at 1) all1 is almost the shipped route, which passes,
#                   and a vector set only fails where it exercises a short line.
#   ctl_flip  the ship route judged with ONE expected word flipped (research/tools/ctl/flip.py: call J = the route's md5
#             mod the calls, skipping calls whose word or flip is 00000000 / ffffffff; a void call flips a word of its
#             arrays). It must FAIL EXACTLY call J: the verdict "FAIL J/N ... | stopped at batch J," (batches 0 .. J-1 pass,
#             J fails); for a run the generator did not stop (the vvp fallback has no +STOPEXP) "FAIL (N-1)/N" and the same
#             run.log judged by bench_gate.sh's own verdict code against the UNFLIPPED values must PASS N/N. Anything else
#             is BAD(...).
#   A control that did not run (a tool failure, an empty or GENSIM- verdict) is BAD(tool:...), never ok: a route is
#   judged only when both say ok (the caller's status CONTROL-FAILED otherwise; never quietly SAME).
# Routes the generator refuses (DPORT / MREG ...): bench_gate.sh's vvp fallback runs both controls (stamped vvp/fallback;
# no stop, so the whole run: minutes to hours on vvp). They are not skipped: every judged route gets both controls.
# Each control's bench_gate.sh stamp (sim= shadow=) is one line of WORK/ctl_stamps.tsv (LABEL<TAB>sim=.. shadow=..) for the
# caller's simagg.sh; the 1-in-20 shadow check applies to them as to any run.
# Writes WORK/ctl.txt (the evidence: J, the words, the lines shortened, each verdict, wall seconds) and prints ONE line:
#   ctl_fail=ok|BAD(<why>) ctl_flip=ok|BAD(<why>)     (blank-free, for the caller's result line beside sim= / kwin=)
set -uo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; C=$(cd "$3" && pwd); VEC=$(readlink -f "$4"); EXP=$(readlink -f "$5"); PT=$6
XS=${7:-}; [ -n "$XS" ] && XS=$(readlink -f "$XS")
X4=${8:-}; [ -n "$X4" ] && X4=$(readlink -f "$X4")
R=$(cd "$(dirname "$0")/../../.." && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
ME=${GATE_MEMEXP:-}; [ -n "$ME" ] && ME=$(readlink -f "$ME")
: > "$C/ctl.txt"; : > "$C/ctl_stamps.tsv"
note() { echo "$*" >> "$C/ctl.txt"; }
blank() { echo "$*" | tr -s ' \t' '__' | tr -d '()' | cut -c1-120; }
case $PT in max|min|worst|draw:*|env) CD=${PT/:/_};; m50:*|m36:*|m36s:*|meas|smax) CD=env;;
  *) echo "ctl_fail=BAD(tool:POINT_${PT}_unknown) ctl_flip=BAD(tool:POINT_${PT}_unknown)"; exit 0;; esac
gate() {   # gate HW WORK EXPFILE [MEMEXP]: the route's judge at POINT, GATE_STOP_FIRST=1; prints its verdict line
  local h=$1 w=$2 e=$3 m=${4:-$ME}
  rm -rf "$w"; mkdir -p "$w"; [ -n "$XS" ] && [ -s "$XS" ] && cp "$XS" "$w/xray.sdf"
  ( if [ -n "$m" ]; then export GATE_MEMEXP=$m; else unset GATE_MEMEXP; fi
    export GATE_STOP_FIRST=1 GENSIM_CACHE=${GENSIM_CACHE:-$HW/gls_cache/gensim}
    case $PT in
      m50:*|m36:*|m36s:*) "$R/research/tools/corner/bench_gate_${PT%%:*}.sh" "$h" "$D" "$w" "$VEC" "$e" "${PT#*:}";;
      meas|smax) "$R/research/tools/margin/margin_gate.sh" "$h" "${D%_bench_gen}" "$VEC" "$e" "$w" "$PT";;
      *) "$R/research/tools/eventgraph/bench_gate.sh" "$h" "$D" "$w" "$VEC" "$e" "$PT";;
    esac < /dev/null 2>&1 | tail -1 )
}
stamp() { local s; s=$(head -1 "$2/$CD.simstamp.txt" 2>/dev/null); printf '%s\t%s\n' "$1" "${s:-sim=none shadow=-}" >> "$C/ctl_stamps.tsv"; }
NE=$(grep -c . "$EXP")
IDENT=$(cat "$HW/$D.sdf" "$HW/$D.fasm" 2>/dev/null | md5sum | cut -c1-32)
note "route_ctl $(date -u +%FT%TZ) HW $HW design $D point $PT calls $NE ident $IDENT memexp ${ME:--} nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)"

# ---- ctl_fail: every line at 1 element ----
ctl_fail() {
  local t0=$SECONDS A=$C/all1 J0 F0 L n1 ns nr v P DB PX
  J0=$HW/${D}_routed.untrimmed.json; F0=$HW/$D.untrimmed.fasm
  [ -s "$J0" ] && [ -s "$F0" ] || { J0=$HW/${D}_routed.json; F0=$HW/$D.fasm; }
  rm -rf "$A"; mkdir -p "$A"
  python3 "$R/research/tools/auto/trim_lines.py" --list "$J0" > "$C/lines.tsv" 2> "$C/lines.err" \
    || { echo "BAD(tool:trim_lines_--list_failed_$(blank "$(tail -1 "$C/lines.err")"))"; return; }
  L=$(awk -F'\t' '$2 == "trimmable" && $3 >= 2 {printf "%s=1 ", $1}' "$C/lines.tsv")
  n1=$(awk -F'\t' '$2 == "trimmable" && $3 >= 2' "$C/lines.tsv" | wc -l)
  ns=$(awk -F'\t' '$2 == "symmetric"' "$C/lines.tsv" | wc -l)
  note "ctl_fail: $n1 line(s) to 1 element ($(awk -F'\t' '$2 == "trimmable" && $3 >= 2 {s += $3 - 1} END {print s + 0}' "$C/lines.tsv") elements removed), $ns symmetric line(s) kept, $(awk -F'\t' '$3 < 2' "$C/lines.tsv" | wc -l) line(s) already at 1"
  [ "$n1" -gt 0 ] || { echo "BAD(no_line_to_shorten:${ns}_symmetric)"; return; }
  # shellcheck disable=SC2086
  python3 "$R/research/tools/auto/trim_lines.py" --partial "$J0" "$F0" "$A/${D}_routed.json" "$A/$D.fasm" $L > "$C/all1_trim.log" 2>&1 \
    || { echo "BAD(tool:trim_failed_$(blank "$(tail -1 "$C/all1_trim.log")"))"; return; }
  nr=$(grep -c '^REFUSED' "$C/all1_trim.log"); [ "$nr" = 0 ] || note "ctl_fail: $nr trim(s) refused (all1_trim.log)"
  P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
  PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$A/$D.fasm" \
    > "$A/$D.frames" 2> "$C/all1_frames.log" &&
  "$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$A/$D.frames" \
    --output_file "$A/$D.bit" > "$C/all1_bit.log" 2>&1 || { echo "BAD(tool:all1_bitstream_failed)"; return; }
  rm -f "$A/$D.frames"; cp "$HW/$D.sdf" "$A/"; cp "$HW/toolchain.txt" "$A/" 2>/dev/null
  # (b) the static sign-off on the all1 JSON, beside the simulation (a)
  local SOP="" SV
  if [ -n "$X4" ] && [ -s "$X4" ]; then
    "$R/research/tools/verdict/signoff_verdict.sh" "$A/${D}_routed.json" "$X4" "$C/so_all1" > "$C/so_all1.txt" 2> "$C/so_all1.err" < /dev/null &
    SOP=$!
  fi
  # the kernel's Verilog beside the routed JSON: the judge's runt and memory-port monitors read it (gen_runt_mon.py,
  # gen_memport_mon.py: "want exactly one *_kernel_bench.v beside" the JSON)
  cp "$HW"/*_kernel_bench.v "$A/" 2>/dev/null
  note "ctl_fail: all1 fasm $(md5sum < "$A/$D.fasm" | cut -c1-8) (ship $(md5sum < "$HW/$D.fasm" | cut -c1-8)), built in $((SECONDS - t0)) s"
  v=$(gate "$A" "$C/g_all1" "$EXP"); stamp ctl_fail "$C/g_all1"
  note "ctl_fail: verdict at all1: $v ($((SECONDS - t0)) s)"
  if [ -n "$SOP" ]; then wait "$SOP"; SV=$(tail -1 "$C/so_all1.txt" 2>/dev/null)
  else SV="no_XRAY4_SDF"; fi
  case "$SV" in "so_slow="*" so_fast="*) ;; *) SV="so_slow=NO-CHECK(${SV:-signoff_verdict.sh_printed_no_line}) so_fast=NO-CHECK(-)";; esac
  note "ctl_fail: static sign-off at all1: $SV ($((SECONDS - t0)) s)"
  case "$v" in
    FAIL\ *|PASS\ *) ;;
    "") echo "BAD(tool:empty_verdict)"; v=;;
    *) echo "BAD(tool:$(blank "$v"))"; v=;;
  esac
  if [ -n "$v" ]; then
    case "$SV" in
      *NO-CHECK*) echo "BAD(tool:all1_signoff_$(blank "$SV"))";;
      *NOT-CLEAN*) echo ok;;
      *) echo "BAD(static_CLEAN_at_all1:gls_$(blank "${v%% cycles*}"))";;
    esac
  fi
  rm -f "$A/$D.bit" "$A/${D}_routed.json"; find "$C/g_all1" -type f \( -name 'netlist*.v' -o -name '*.sdf' -o -name 'delays.bin' -o -name '*.vvp' \) -delete 2>/dev/null
}
# ---- ctl_flip: one expected word flipped ----
rejudge() {   # rejudge RUNDIR EXPFILE MEMEXP: bench_gate.sh's own verdict code (cut as its shadow() cuts it) on RUNDIR/run.log
  local d=$1 t; t=$(mktemp -d "$C/.rj.XXXXXX")
  awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' "$R/research/tools/eventgraph/bench_gate.sh" > "$t/verdict.py"
  grep -q 'print("%s %d/%d cycles %d %s%s%s"' "$t/verdict.py" || { echo "TOOL verdict_code_not_found"; rm -rf "$t"; return; }
  grep -v '^BENCHSTOP ' "$d/run.log" > "$t/run.log"
  ( cd "$t" && python3 verdict.py "$2" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$d/fid/equiv.txt" | head -1)" "$3" "" 2>&1 | tail -1 )
  rm -rf "$t"
}
ctl_flip() {
  local t0=$SECONDS FE=$C/exp_flip.txt FM=- f J K OV NV v k s r m=$ME
  [ -n "$ME" ] && FM=$C/memexp_flip.txt
  f=$(python3 "$R/research/tools/ctl/flip.py" "$EXP" "${ME:--}" "$IDENT" "$FE" "$FM" 2>&1 | tail -1)
  note "ctl_flip: $f"
  case "$f" in J\ *) ;; *) echo "BAD($(blank "${f:-tool:flip.py_printed_nothing}"))"; return;; esac
  read -r _ J K OV NV _ _ <<< "$f"
  case $K in mem:*) m=$FM;; esac
  v=$(gate "$HW" "$C/g_flip" "$FE" "$m"); stamp ctl_flip "$C/g_flip"
  note "ctl_flip: verdict with call $J's word $OV -> $NV ($K): $v ($((SECONDS - t0)) s)"
  case "$v" in
    PASS\ *) echo "BAD(flip_at_call_${J}_passed)"; return;;
    FAIL\ *) ;;
    "") echo "BAD(tool:empty_verdict)"; return;;
    *) echo "BAD(tool:$(blank "$v"))"; return;;
  esac
  k=$(echo "$v" | sed -n 's/^FAIL \([0-9]*\)\/\([0-9]*\) .*/\1/p')
  s=$(echo "$v" | sed -n 's/.*| stopped at batch \([0-9]*\),.*/\1/p')
  if [ -n "$s" ]; then
    [ "$s" = "$J" ] && [ "$k" = "$J" ] && { echo ok; return; }
    echo "BAD(flip_at_call_${J}_failed_at_batch_${s}_with_${k}_passing)"; return
  fi
  # not stopped (vvp fallback): exactly one call failed, and with the C's own values the same run passes every call
  r=$(rejudge "$C/g_flip/$CD" "$EXP" "$ME"); note "ctl_flip: not stopped; the same run.log against the unflipped values: $r"
  [ "$k" = $((NE - 1)) ] && [[ $r == "PASS $NE/$NE "* ]] && { echo ok; return; }
  echo "BAD(flip_at_call_${J}:_${k}/${NE}_passing,_unflipped_$(blank "${r%% cycles*}"))"
}
T0=$SECONDS
ctl_fail > "$C/.fail" & ctl_flip > "$C/.flip" & wait
CF=$(tail -1 "$C/.fail"); CP=$(tail -1 "$C/.flip"); rm -f "$C/.fail" "$C/.flip"
note "ctl: ctl_fail=${CF:-BAD(tool:no_output)} ctl_flip=${CP:-BAD(tool:no_output)} wall $((SECONDS - T0)) s"
echo "ctl_fail=${CF:-BAD(tool:no_output)} ctl_flip=${CP:-BAD(tool:no_output)}"
