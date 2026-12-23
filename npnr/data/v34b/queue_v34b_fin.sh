#!/usr/bin/env bash
# queue_v34b_fin.sh [STEP...] -- queue_v34b.sh plus the step clog, for the last checks: (g) was started beside the
# first queue's (c) lane, both waiting on scratch/arm.lock, so that whichever gets the lock first runs (other helpers'
# lanes share the lock and the 22:30 stop is near); the first queue was then stopped.
# queue_v34b.sh [STEP...] -- v34b's builds and checks, one after the other (each lane under scratch/arm.lock, taken by
# the lane script / run_task.sh, nice 10; builds -j3 nice 10).  Log: runs/v34b/queue.log; lanes in runs/v34b/NAME
# (lane_v34b.sh), runs/holddyn/v34b_* (d).  Lanes that a later step compares run with LANE_NOPRUNE=1 and are pruned by
# the step "prune" (cl_v34bc is kept whole: KEEP).
#  bc / bf / bt  build tc/v34bc, tc/v34b, tc/v34bt (build_v34b.sh) + toolchain.sh with claude/npnr's and resR1's script
#  a   countloop s1, tc/v34bc, no env, resR1                         -> vs pyR1, and M5b's cl_p / cl_cA round files
#  py  countloop s1, tc/a21 (the Python step every round), resR1     -> (a)'s reference
#  b   countloop s1, tc/v34b (flow), resR1                           -> M5b's cl_fA / v34's cl_v34 md5s
#  c   countloop s1, tc/v34bc, NEXTPNR_CYCLE=cycle_step.sh, CYC_R=wt/v29 -> v34's cy_v34c md5s, sig_sel2_s1.txt
#  ds  stage mul_example (stage_m152.sh); d  mul_example s2 (task 152), tc/v34b, fix on / off; dsp_cmp.sh
#  e1 e2 e3 e4  tc/v34bt hooks (forced failure; NEGCTL N127; RACE_NEGCTL N81; XRAY_RC_NEGCTL=unresolved + FAIL=3:nojson)
#  g   countloop s1, tc/v34b (flow), res34 (the pin 5b6a08845e)       -> vs pyG
#  pyg countloop s1, tc/a21, res34                                   -> (g)'s reference
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/v34b; R=$D/runs/v34b; M=$D/repo/npnr/data
SPEC=$M/cyc/specs/countloop_s1.spec; RES=$D/runs/m5b/resR1; RES34=$D/runs/v34b/res34
SD=lane/sizer/bq_countloop_1; HW=lane/hw/bq_countloop_1
L=$R/queue.log
log() { echo "$(date -u +%FT%TZ) $*" | tee -a "$L"; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
cmp_lanes() { # A B (lane names or paths) -- cmp_round over the rounds and the final route
  local a=$1 b=$2; case $a in /*) ;; *) a=$R/$a;; esac; case $b in /*) ;; *) b=$R/$b;; esac
  local o=$R/$(basename "$b").vs_$(basename "$a").cmp
  python3 "$M/m5b/cmp_round.py" "$a/$SD" "$b/$SD" --final "$a/$HW" "$b/$HW" > "$o" 2>&1
  log "$(basename "$b") vs $(basename "$a"): $(grep -E '^VERDICT' "$o" | tail -1) $(grep -c 'DIFFERS' "$o") DIFFERS line(s) ($o)"
}
lane() { # NAME TC RESDIR [VAR=VALUE...]
  local n=$1 t=$2 res=$3; shift 3
  log "$n start: tc/$t res $(basename "$res") env $* ($(uptime | sed 's/.*load/load/'); $(free -g | awk '/Mem/{print $7}') GB avail)"
  LANE_NOPRUNE=1 "$S/lane_v34b.sh" "$SPEC" "$n" "$D/tc/$t" "$res" "$@" > "$R/$n.out" 2>&1; local rc=$?
  log "$n end rc=$rc: $(tail -1 "$R/$n.out" | cut -c1-160)"
  lanelog "$n"
}
lanelog() { # NAME -- the lane's summary lines
  local n=$1
  log "$n final: $(bash "$M/m5/final_md5.sh" "$R/$n/$HW" countloop); $(cat "$R/$n/time.txt")"
  log "$n rounds: $(grep -h 'in-process rounds: [0-9]' "$R/$n/pnr.log" | sed 's/.*sizer: //' | tr '\n' ' ')"
  log "$n summary: $(grep -h '^round' "$R/$n/$SD/summary.txt" | sed 's/ seconds [0-9.]*//' | tr '\n' '|')"
  log "$n fell back: $(grep -c 'IN-PROCESS ROUND FAILED' "$R/$n/pnr.log") round(s); $(grep -h 'IN-PROCESS ROUND FAILED' "$R/$n/pnr.log" | cut -c1-400 | tr '\n' '|')"
}
build() { # V
  log "build $1 start ($(uptime | sed 's/.*load/load/'))"
  /usr/bin/time -f "%e s wall" -o "$R/build_$1.time" "$S/build_v34b.sh" "$1" > "$R/build_$1.out" 2>&1; local rc=$?
  log "build $1 rc=$rc $(cat "$R/build_$1.time"): $(tail -1 "$R/build_$1.out")"
  for t in repo:$D/repo resR1:$RES; do
    ( cd "${t#*:}" && BD_TOOLCHAIN_LOG=/dev/null TC=$D/tc/$1 cells/verify/toolchain.sh ) > "$R/toolchain_$1_${t%%:*}.txt" 2>&1
    log "toolchain.sh $1 (${t%%:*}'s): rc $? $(grep -c ' ok' "$R/toolchain_$1_${t%%:*}.txt") ok, $(grep -ci 'missing\|FAIL' "$R/toolchain_$1_${t%%:*}.txt") missing/FAIL; $(grep -m1 -i sha256 "$R/toolchain_$1_${t%%:*}.txt" | cut -c1-120)"
  done
}
steps=("$@")
for st in "${steps[@]}"; do
  case $st in
    bc) build v34bc ;;
    bf) build v34b ;;
    bt) build v34bt ;;
    a) lane cl_v34bc v34bc "$RES"
       log "a race lines: $(grep -h 'races in C++' "$R/cl_v34bc/pnr.log" | sed 's/.*races in C++/races in C++/' | cut -c1-200 | tr '\n' '|')"
       cmp_lanes "$D/runs/m5b/cl_p" cl_v34bc; cmp_lanes "$D/runs/m5b/cl_cA" cl_v34bc ;;
    py) lane py_a21R1 a21 "$RES"; [ -d "$R/cl_v34bc" ] && cmp_lanes py_a21R1 cl_v34bc ;;
    b) lane cl_v34b v34b "$RES"; cmp_lanes "$D/runs/m5b/cl_fA" cl_v34b
       log "b residue lines: $(grep -c 'residue' "$R/cl_v34b/pnr.log")" ;;
    c) lane cy_v34bc v34bc "$RES" NEXTPNR_CYCLE=$M/cyc/cycle_step.sh CYC_R=$D/wt/v29
       C=$R/cy_v34bc/$SD/cyc
       log "c selection: $(cat "$C/selection.txt" 2>/dev/null)"
       log "c cycle lines: $(grep -h 'cycle: ' "$R/cy_v34bc/pnr.log" | cut -c1-220 | tr '\n' '|')"
       ln -sf ../pnr.log "$R/cy_v34bc/lane/pnr.log"
       bash "$D/scratch/cyc4/sig.sh" "$R/cy_v34bc/lane" > "$R/cy_v34bc.sig" 2>&1 || true
       diff "$D/scratch/cyc4/sig_sel2_s1.txt" "$R/cy_v34bc.sig" > "$R/cy_v34bc.sigdiff" 2>&1
       log "c sig vs sel2_s1 (scratch/cyc4/sig_sel2_s1.txt): $(grep -c '^[<>]' "$R/cy_v34bc.sigdiff") differing lines: $(grep '^[<>]' "$R/cy_v34bc.sigdiff" | cut -c1-80 | tr '\n' '|')" ;;
    ds) log "ds start"; bash "$S/stage_m152.sh" > "$R/stage_m152.out" 2>&1; log "ds: $(tr '\n' ' ' < "$R/stage_m152.out" | cut -c1-900)" ;;
    d) for v in fix off; do
         E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/v34b_m152_fix/hold_np.tsv)
         log "d $v start ($(uptime | sed 's/.*load/load/'))"
         bash "$M/holddyn/run_task.sh" "v34b_m152_$v" 152 "$D/tc/v34b" "${E[@]}" > "$R/d_$v.out" 2>&1
         log "d $v: $(tr '\n' ' ' < "$R/d_$v.out" | cut -c1-900)"
       done
       H=$D/runs/holddyn
       bash "$M/holddyn/dsp_cmp.sh" "$H/v34b_m152_off" "$H/v34b_m152_fix/hold_np.tsv" > "$R/d_cmp_before.txt" 2>&1
       log "d before (the fix run's report vs hold_fast.py on the fix-off route): $(tail -3 "$R/d_cmp_before.txt" | tr '\n' ' ')"
       bash "$M/holddyn/dsp_cmp.sh" "$H/v34b_m152_fix" "$H/v34b_m152_fix/hold_np.tsv.after.tsv" > "$R/d_cmp_after.txt" 2>&1
       log "d after (the report vs hold_fast.py on the repaired route): $(tail -3 "$R/d_cmp_after.txt" | tr '\n' ' ')" ;;
    e1) lane fb_v34bt v34bt "$RES" NEXTPNR_SIZER_INPROC_FAIL=2:rule
        [ -d "$R/cl_v34bc" ] && cmp_lanes cl_v34bc fb_v34bt ;;
    e2) lane neg_v34bt v34bt "$RES" NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1
        log "e2 lines: $(grep -h 'NEGATIVE CONTROL' "$R/neg_v34bt/pnr.log" | cut -c1-300 | tr '\n' '|')"
        [ -d "$R/cl_v34bc" ] && cmp_lanes cl_v34bc neg_v34bt ;;
    e3) lane rneg_v34bt v34bt "$RES" NEXTPNR_SIZER_INPROC_RACE_NEGCTL=BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1
        log "e3 lines: $(grep -h 'TEST\|NEGATIVE' "$R/rneg_v34bt/pnr.log" | grep -v 'TEST BUILD' | cut -c1-300 | tr '\n' '|')"
        [ -d "$R/cl_v34bc" ] && cmp_lanes cl_v34bc rneg_v34bt ;;
    clog) # the c lane of the first queue run (stopped while that lane waited for the lock)
        while ! grep -q "lane rc=" "$R/cy_v34bc/info.txt" 2>/dev/null; do sleep 20; done
        log "cy_v34bc end (the first queue's lane): $(grep 'lane rc=' "$R/cy_v34bc/info.txt" | cut -c1-160)"; lanelog cy_v34bc
        C=$R/cy_v34bc/$SD/cyc
        log "c selection: $(cat "$C/selection.txt" 2>/dev/null)"
        log "c cycle lines: $(grep -h 'cycle: ' "$R/cy_v34bc/pnr.log" | cut -c1-220 | tr '\n' '|')"
        ln -sf ../pnr.log "$R/cy_v34bc/lane/pnr.log"
        bash "$D/scratch/cyc4/sig.sh" "$R/cy_v34bc/lane" > "$R/cy_v34bc.sig" 2>&1 || true
        diff "$D/scratch/cyc4/sig_sel2_s1.txt" "$R/cy_v34bc.sig" > "$R/cy_v34bc.sigdiff" 2>&1
        log "c sig vs sel2_s1 (scratch/cyc4/sig_sel2_s1.txt): $(grep -c '^[<>]' "$R/cy_v34bc.sigdiff") differing lines: $(grep '^[<>]' "$R/cy_v34bc.sigdiff" | cut -c1-80 | tr '\n' '|')" ;;
    glog) log "g refusals: $(grep -h 'IN-PROCESS ROUND FAILED' "$R/pin_v34b/pnr.log" | sed 's/.*sizer: //' | cut -c1-500 | tr '\n' '|')" ;;
    e4log) # the e4 lane of the first queue run, which went on alone when that queue was stopped (to run g before py)
        while ! grep -q "lane rc=" "$R/ref_v34bt/info.txt" 2>/dev/null; do sleep 20; done
        log "ref_v34bt end (the first queue's lane): $(grep 'lane rc=' "$R/ref_v34bt/info.txt" | cut -c1-160)"; lanelog ref_v34bt
        log "e4 lines: $(grep -h 'did not resolve\|routed JSON' "$R/ref_v34bt/pnr.log" | cut -c1-300 | tr '\n' '|')"
        [ -d "$R/cl_v34bc" ] && cmp_lanes cl_v34bc ref_v34bt ;;
    e4) lane ref_v34bt v34bt "$RES" XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson
        log "e4 lines: $(grep -h 'did not resolve\|routed JSON' "$R/ref_v34bt/pnr.log" | cut -c1-300 | tr '\n' '|')"
        [ -d "$R/cl_v34bc" ] && cmp_lanes cl_v34bc ref_v34bt ;;
    g) lane pin_v34b v34b "$RES34" ;;
    pyg) lane py_a21pin a21 "$RES34"; [ -d "$R/pin_v34b" ] && cmp_lanes py_a21pin pin_v34b ;;
    prune) touch "$R/cl_v34bc/KEEP"
           for n in "$R"/*/info.txt; do o=$(dirname "$n"); [ -f "$o/KEEP" ] || "$D/repo/npnr/tools/prune_lane.sh" "$o" | tee -a "$L"; done ;;
    *) log "unknown step $st" ;;
  esac
done
log "queue done: ${steps[*]}"
