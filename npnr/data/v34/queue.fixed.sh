#!/usr/bin/env bash
# queue.sh [STEP...] -- v34's checks, one after the other (each flow under scratch/arm.lock, nice 10, taken by the lane
# script / run_task.sh per run, so another helper's runs may come between).  Steps: a d b c e1 e2 e3 (default: all, in
# that order).  Log: runs/v34/queue.log; per-lane outputs in runs/v34/NAME (lane_v34.sh), runs/holddyn/v34_* (d).
#  a  countloop s1, tc/v34c, no env                      -> vs runs/m6/cl_m6c (and M5's cl_c)
#  d  Dynamatic mul_example s2 (task 152), tc/v34, NEXTPNR_HOLD_FIX=1 + NEXTPNR_HOLD_REPORT; and fix off; dsp_cmp.sh
#  b  countloop s1, tc/v34 (flow build)                  -> vs runs/m5/cl_f
#  c  countloop s1, tc/v34c, NEXTPNR_CYCLE=cycle_step.sh (CYC_R=wt/v29, sel2's measuring tree) -> vs sel2_s1
#  e1 tc/v34t NEXTPNR_SIZER_INPROC_FAIL=2:rule           -> vs runs/m5/cl_fb and (a)
#  e2 tc/v34t NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:..N127..:1 -> vs runs/m5/cl_neg and (a)
#  e3 tc/v34t NEXTPNR_SIZER_INPROC_RACE_NEGCTL=..N81..:1 -> vs (a)
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/v34; R=$D/runs/v34; M=$D/repo/npnr/data
SPEC=$M/cyc/specs/countloop_s1.spec; RES=$D/runs/m5/res; SD=lane/sizer/bq_countloop_1; HW=lane/hw/bq_countloop_1
L=$R/queue.log
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$L"; }
lane() { # NAME TC REF... -- [VAR=VALUE...]
  local n=$1 t=$2; shift 2; local refs=(); while [ $# -gt 0 ] && [ "$1" != -- ]; do refs+=("$1"); shift; done; shift
  log "$n start: tc/$t env $* ($(uptime | sed 's/.*load/load/'))"
  "$S/lane_v34.sh" "$SPEC" "$n" "$D/tc/$t" "$RES" "$@" > "$R/$n.out" 2>&1; local rc=$?
  log "$n end rc=$rc: $(tail -1 "$R/$n.out" | cut -c1-160)"
  log "$n final: $(bash "$M/m5/final_md5.sh" "$R/$n/$HW" countloop); $(cat "$R/$n/time.txt")"
  log "$n rounds: $(grep -h 'in-process rounds: [0-9]' "$R/$n/pnr.log" | sed 's/.*sizer: //' | tr '\n' ' ')"
  for ref in "${refs[@]}"; do
    python3 "$M/m5/cmp_round.py" "$ref/$SD" "$R/$n/$SD" --final "$ref/$HW" "$R/$n/$HW" > "$R/$n.vs_$(basename "$ref").cmp" 2>&1
    log "$n vs $(basename "$ref"): $(tail -1 "$R/$n.vs_$(basename "$ref").cmp")"
  done
}
steps=("$@"); [ ${#steps[@]} -gt 0 ] || steps=(a d b c e1 e2 e3)
for st in "${steps[@]}"; do
  case $st in
    a) lane cl_v34c v34c "$D/runs/m6/cl_m6c" "$D/runs/m5/cl_c" -- ;;
    b) lane cl_v34 v34 "$D/runs/m5/cl_f" -- ;;
    c) lane cy_v34c v34c -- NEXTPNR_CYCLE=$M/cyc/cycle_step.sh CYC_R=$D/wt/v29
       C=$R/cy_v34c/$SD/cyc; F=$D/runs/cyc4/fx/sel2_s1
       log "c selection: $(cat "$C/selection.txt" 2>/dev/null)"
       log "c cycle lines: $(grep -h 'cycle: ' "$R/cy_v34c/pnr.log" | cut -c1-220 | tr '\n' '|')"
       ln -sf ../pnr.log "$R/cy_v34c/lane/pnr.log"
       bash "$D/scratch/cyc4/sig.sh" "$R/cy_v34c/lane" > "$R/cy_v34c.sig" 2>&1 || true
       diff "$D/scratch/cyc4/sig_sel2_s1.txt" "$R/cy_v34c.sig" > "$R/cy_v34c.sigdiff" 2>&1
       log "c sig vs sel2_s1 (scratch/cyc4/sig_sel2_s1.txt): $(grep -c '^[<>]' "$R/cy_v34c.sigdiff") differing lines"
       python3 "$M/m5/cmp_round.py" "$F/sizer/bq_countloop_1" "$R/cy_v34c/$SD" --final "$F/hw/bq_countloop_1" "$R/cy_v34c/$HW" > "$R/cy_v34c.vs_sel2_s1.cmp" 2>&1
       log "c vs sel2_s1 (pass 2's rounds and the shipped route): $(tail -1 "$R/cy_v34c.vs_sel2_s1.cmp")" ;;
    d) for v in fix off; do
         E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/v34_m152_fix/hold_np.tsv)
         log "d $v start ($(uptime | sed 's/.*load/load/'))"
         bash "$M/holddyn/run_task.sh" "v34_m152_$v" 152 "$D/tc/v34" "${E[@]}" > "$R/d_$v.out" 2>&1
         log "d $v: $(tr '\n' ' ' < "$R/d_$v.out" | cut -c1-900)"
       done
       H=$D/runs/holddyn
       bash "$M/holddyn/dsp_cmp.sh" "$H/v34_m152_off" "$H/v34_m152_fix/hold_np.tsv" > "$R/d_cmp_before.txt" 2>&1
       log "d before (v34's report vs hold_fast.py on the fix-off route): $(tail -3 "$R/d_cmp_before.txt" | tr '\n' ' ')"
       bash "$M/holddyn/dsp_cmp.sh" "$H/v34_m152_fix" "$H/v34_m152_fix/hold_np.tsv.after.tsv" > "$R/d_cmp_after.txt" 2>&1
       log "d after (v34's report vs hold_fast.py on the repaired route): $(tail -3 "$R/d_cmp_after.txt" | tr '\n' ' ')" ;;
    e1) lane fb_v34t v34t "$D/runs/m5/cl_fb" "$R/cl_v34c" -- NEXTPNR_SIZER_INPROC_FAIL=2:rule
        log "e1 fallback lines: $(grep -h 'IN-PROCESS ROUND FAILED\|TEST' "$R/fb_v34t/pnr.log" | cut -c1-220 | tr '\n' '|')" ;;
    e2) lane neg_v34t v34t "$D/runs/m5/cl_neg" "$R/cl_v34c" -- NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1
        log "e2 lines: $(grep -h 'NEGATIVE CONTROL\|TEST' "$R/neg_v34t/pnr.log" | cut -c1-220 | tr '\n' '|')" ;;
    e3) lane rneg_v34t v34t "$R/cl_v34c" -- NEXTPNR_SIZER_INPROC_RACE_NEGCTL=BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1
        log "e3 lines: $(grep -h 'TEST\|races in C++' "$R/rneg_v34t/pnr.log" | cut -c1-220 | tr '\n' '|')" ;;
    *) log "unknown step $st" ;;
  esac
done
log "queue done: ${steps[*]}"
