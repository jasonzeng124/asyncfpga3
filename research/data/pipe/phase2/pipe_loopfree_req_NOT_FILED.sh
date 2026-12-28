#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=8G time=30
set -uo pipefail
# pipe_loopfree (DRAFT by helper pipe 2026-12-23, NOT FILED): PROGRAM 5 item 11 ask 2 -- loop-free kernels as a
# pipeline, routed, 4 placer seeds per form: straight (tasks 1-12: the helper's local 4 seeds, repeated on the farm as a
# reproduction check -- the flow is deterministic, same seed = same numbers to the ps locally) and cmpchain (13-24: only
# seed 1 ran locally, where both pipe forms were SLOWER than today's, 0.34x / 0.56x).  Needs keep/pipe.patch committed first (research/tools/pipe/*,
# research/data/pipe/{straight,cmpchain}48.hex); nothing it touches is a memo key (no cells/gls, cells/verify,
# research/tools/eventgraph change; cells/flow_pipe.sh is made in the task's own checkout and never committed).
# Task i: kernel = straight (1-12) / cmpchain (13-24); form = today, pipe4, pipe2 in blocks of 4; NEXTPNR_SEED = ((i-1) % 4) + 1.
#   today  bdc/emit.py's soak top of the kernel, as the flow emits it;
#   pipeK  research/tools/pipe/pipe_emit.py (wraps bdc/emit.py unchanged): fusion cap K, slack matching (every
#          input-to-output path the same number of stages), an output link on the result with a 6-element request delay.
# Per task (pipe_task.sh): npnr_a21 checked (sha e5015ac1c00ecc25, toolchain.sh BD_NPNR_REQUIRE=a21); sizes from the route
# (tight.sh: placeholder route, tighten.py's proposal, pad-only rounds until tighten / skew / arb_fork have no VIOLATION;
# verify/resize.sh refuses a loop-free kernel: its rule F line is "not audited"); routed GLS (gls_stream.py: the kernel
# boundary forced in the routed netlist as bdc/fusion_bench.py does, prjxray delays at SLOW_MAX and FAST_MIN, the
# annotation gate) in SEQ order (today's bench: the next call after the last result's RTZ) and PIPE order (testbench
# define BD_PIPE_CALLS: each argument re-offered as soon as its channel returned to zero), 48 calls each checked against
# the kernel's C (research/tools/suite/oracle.sh); controls: checker (call 7's expected value flipped -> WRONG1) and design
# (every kernel delay but the output link's request delay cut, routed once -> WRONG / WEDGE at SLOW_MAX in both orders).
# Result tokens: summary.txt's STREAM lines (per_call_ps, interval_ps, lat_ps, lag_max_ps per corner and order) and
# "VERDICT OK|FAIL|FAIL-port-lag|CONTROL-FAILED(..)|NO-CHECK ctl_checker= ctl_design=".
# Read: per form, mean and range over the 4 seeds of per_call_ps (SEQ for today, PIPE for pipeK) at each corner; the A/B
# = today SEQ / pipeK PIPE per call, per seed (same seed both arms: different netlists, so the placements differ anyway).
# time 30: 3 x the slowest local task (pipe2, 7-8 min on one shared core; cmpchain pipe2 ~9 min) + margin; mem 8G (local peak < 2 GB).
# PREDICTION (helper pipe, before filing): straight tasks reproduce keep/RESULTS.txt row for row (same seed = same ps);
# cmpchain seeds 2-4: both pipe forms slower than today in PIPE order (pipe2 0.3-0.5x, pipe4 0.45-0.7x of today's rate).
# LOCAL CHECK (helper pipe, CPU 55, checkout 8e9feae83f + the patch's files): straight seeds 1-4 x 3 forms: VERDICT OK on all
# 12 with the final design control (seed-1 pipe forms re-checked by hand: ctl_extra.txt); cmpchain seed 1: today OK, pipe2 OK,
# pipe4 CONTROL-FAILED (its design control passed: a control that cannot fail on that route).  keep/RESULTS.txt.
FORMS=(today pipe4 pipe2); KS=(straight cmpchain)
K=${KS[$(( (TASK - 1) / 12 ))]}; F=${FORMS[$(( ((TASK - 1) % 12) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
export TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/pt$TASK
mkdir -p "$TMPDIR"
research/tools/pipe/pipe_task.sh build/frontend/$K/comp/handshake_transformed.mlir "$F" "$S" \
    research/data/pipe/${K}48.hex "$RUNS/pt" > "$OUT/task_log.txt" 2>&1
rc=$?
cp "$RUNS/pt/summary.txt" "$RUNS/pt/size/tight.log" "$RUNS/pt/size/sizes_final.vh" "$RUNS/pt"/stream_*.txt \
   "$RUNS/pt/ctl_checker.txt" "$RUNS/pt/neg/stream.txt" "$RUNS/pt/toolchain.txt" "$OUT/" 2>/dev/null
grep VERDICT "$OUT/summary.txt"
exit $rc
