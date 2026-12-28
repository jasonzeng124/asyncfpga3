#!/usr/bin/env python3
"""mkreq_x2.py BODY LOCALCHECK -- writes research/data/speed/gen/suite/requests_NOT_FILED/gensuite_x2{c,r,a}.sh from one body
(x2/x2_body.sh) and routes_x2.tsv (run at the repo root).  LOCALCHECK: a text file pasted into each header."""
import collections, sys
SU = 'research/data/speed/gen/suite'
body = open(sys.argv[1]).read(); lc = open(sys.argv[2]).read().rstrip('\n')
Q = collections.defaultdict(list)
for l in open(SU + '/routes_x2.tsv'):
    if l.startswith('#'): continue
    f = l.rstrip('\n').split('\t'); Q[f[0]].append(f)
SPEC = {
 'gensuite_x2c': dict(mem='32G', time=720, what=(
  "part c's 38 routes AT FULL LEVEL (GS_LADDER=1: the rungs remade by ke_iter.sh / ladder.py with rows.tsv's fasm md5s, and\n"
  "# EVERY judged (rung, META) run ALSO run by a FRESH vvp exactly as edge_task.sh's judge() runs it -- margin_gate.sh meas,\n"
  "# its TBATCH / META_SEED: that whole log is the reference; the generator's run.log must equal it byte for byte, and its\n"
  "# verdict and benchres too; the edge replayed on both engines' verdicts must agree) + part b's NO-CHECK route (b/5\n"
  "# iterative_sqrt s2 u8, file reference, its @ANE refusal now modelled).  quadrec s1 u8 is split in two tasks (A: 10 runs;\n"
  "# B: d5_m0 alone, GS_TB=36384 = the stored search's TBATCH, GS_TRACE_PS=300000 because the 3 us d5 window OOMed\n"
  "# gensuite_c/6); merge A + B with x2/gs_merge.py.  GS_NOREF (no vvp started, REF-CUT-SHORT by name): horner s2 u8 d8_m0\n"
  "# (~715 h of vvp by the model; the route's first failing rung) and digitdiv s1 x2 d6_m0 (~51 h; below the first failure).\n"
  "# Covers gen_x7's 18 part-c x-field runs compared on the verdict line only by gensuite_c: 17 at full level here (x2/xruns_x2.tsv\n"
  "# names each run's task); horner s2 d8_m0 cannot be (GS_NOREF)"),
  pred="REF-CUT-SHORT on horner s2 u8 and digitdiv s1 x2 (GS_NOREF, by name) and on any run the deadline cuts; c/6\n# quadrec s1 only after gs_merge.py; fold64 s1 x4 (gensuite_c DIFFERS on the verdict of d6_m0, whose STORED row is a\n# cut-short vvp: suite/cut_short.tsv, gen_x7) SAME against the fresh vvp only if its vvp (5.4 h by the model; gen_x7: 8-13 h locally) ends within the ~8.6 h the deadline leaves, else REF-CUT-SHORT on d6_m0 alone (gen_x7's local full vvp, due ~19:30-20:00 UTC 12-22, answers it separately); the rest SAME (per-call lines below ship never compared on\n# part c before: any DIFFERS there is new information, not a regression)",
  time_why="720 (the cap): gensuite_c's longest task took 6 h 18 (horner s2), x3 > 720; the fresh vvp adds to it"),
 'gensuite_x2r': dict(mem='16G', time=600, what=(
  "the 36 routes census.tsv refused at 9ec2733f40 (RAMB18 port B: fill, iir, image_resize, mul_example, share_test_2,\n"
  "# vector_rescale, video_filter; DSP48E1 B cascade: gather, memsum), accepted since gen stage 6 (a81e2b3a33); file\n"
  "# references (ref2/ = mkref.py v2 of each route's farm edge task: verdict / benchres md5, per-line md5s, completeness)"),
  pred="SAME on all 36 (stage 6's RAMB18 port B and DSP48E1 BCASC: image_resize 108/108 SAME in gen_dyn_portb, fill x2 s1);\n# a REFUSED run (named) would make that route NO-CHECK",
  time_why="600: never run under gs_task.sh; the larger of two fits to gensuite_v / b's walls against the reference edge task's\n# CPU (1097 s + 0.086 x CPU; 0.34 x CPU) gives at most 144 min (video_filter s4), x3 = 432; 600 for the fits' spread\n# (residuals -71..+178 min; mul_example s1 x2 took 19 min locally at JOBS=1, the model says 19)"),
 'gensuite_x2a': dict(mem='16G', time=360, what=(
  "parts a and v with no full-level SAME, file references (ref2/): (1) gensuite_v's 5 NO-CHECK routes (prime s2 / s3 x2,\n"
  "# usqrt s1 / s3 u4, bit_count s4 p8: each one or two runs refused on the x-merged DONE/HANG status, which stage 6 models),\n"
  "# run with gensuite_v's fixture prelude; (2) {NA} part-a routes: gensuite_a's landed tasks not SAME at full level ({NAL}) and,\n"
  "# of those not landed when routes_x2.tsv was made, the ones routes_x.tsv predicts NO-CHECK (an x-output reference run,\n"
  "# refused before stage 6) ({NAP}). RE-RUN x2/mkroutes_x2.py and x2/mkreq_x2.py ONCE gensuite_a HAS LANDED: part a is then\n"
  "# exactly the routes gensuite_a did not call SAME at full level"),
  pred="SAME on the 5 part-v routes (their refused runs' vvp verdict is bench_gate's ValueError on an x output: stage 6 must\n# print the same x-merged status for the verdict line to match); part a as gensuite_x.sh predicted (SAME)",
  time_why="360: part v history (gensuite_v, the same 5 tasks): at most 53 min wall (prime s2), x3 = 160; part a: the larger of\n# two fits to gensuite_v / b's walls against the reference edge task's CPU (1097 s + 0.086 x CPU; 0.34 x CPU), at most {AMAX} min, x3;\n# gensuite_a's two FAILED tasks (varshift s1 x4, iterative_sqrt s3 x4: died at 42 / 53 min in the rule phase with no result) have\n# no history: their kernels' gensuite_a walls reach 98 min (twoloops s4 x4) and varshift s1 has the largest reference CPU, x3 ~ 300-360.\n# mem 16G as gensuite_a: both FAILED with no exit code in the farm's preemption waves (12:32Z and 14:31-14:42Z: loopexit_ab 5 / 6\n# logged 'CANCELLED DUE TO PREEMPTION'; so_ab 18-21 and gensuite_a 8 / 24 ended in the same window), not by OOM"),
}
for q, L in sorted(Q.items()):
    if q == 'none': continue
    sp = SPEC[q]; n = len(L)
    est = [float(f[11]) for f in L if f[11] != 'NA']
    pa = [f for f in L if f[2] == 'a']
    sp = dict(sp, what=sp['what'].replace('{NA}', str(len(pa))).replace('{NAL}', str(sum(1 for f in pa if 'not landed' not in f[12])))
              .replace('{NAP}', str(sum(1 for f in pa if 'not landed' in f[12]))),
              time_why=sp['time_why'].replace('{AMAX}', str(max([int(f[11]) for f in pa if f[11] != 'NA'] or [0]))))
    hdr = ("#!/bin/bash\n#CLUSTER array=1-%d cores=2 mem=%s time=%d\n"
           "# %s (prepared 2026-12-22 by a helper of research, NAME=gsx; NOT FILED; FILED <UTC> by research): the generated simulator\n"
           "# (research/data/speed/gen/ AT THIS COMMIT: after gen stage 6 + gen_dyn_*, and gen_x7, i.e. HEAD e6eaf83335 or later) against vvp\n"
           "# with gs_task.sh v2 (audit T268 Q4 4a-4c fixed: an rc other than 0 or the generator's NAMED refusal = FAILED, never SAME;\n"
           "# the lines before a refusal compared; cut-short references refused as REF-CUT-SHORT, gen_x7's suite/cut_short.tsv\n"
           "# included; a harness failure -- a fresh vvp that fails, cmp_trace.py OOM-killed as on gensuite_c/6 -- = TOOL-FAILED, not\n"
           "# DIFFERS; trace windows capped at GS_TRACE_MAXCH=40 M vvp-side changes, ~9 GB for cmp_trace.py), our side of the owner's bar (PROGRAM 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines\n"
           "# and edges as vvp on every suite kernel).  Tasks: %s.\n"
           "# Task i = line i of request %s in research/data/speed/gen/suite/routes_x2.tsv (x2/mkroutes_x2.py; columns req task part\n"
           "# kernel seed form spec ref mode runsel xenv est_min source).  Status per route (result.txt): SAME / DIFFERS / FAILED /\n"
           "# TOOL-FAILED / REF-CUT-SHORT / NO-CHECK (gs_task.sh v2's header).  TC = $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as\n"
           "# every reference edge; toolchain.sh first.  gcc on the farm: /usr/bin/gcc 13.3.0.\n"
           "# time: %s.  GS_DEADLINE = start + (time - 45) min: no fresh vvp runs past it (cut = REF-CUT-SHORT), no trace window starts\n"
           "# 20 min after it (not run = NO-CHECK); the task still writes its result.  Model wall per task (2 cores): sum %d min\n"
           "# over %d priced tasks, max %d min: ~%d core-h.\n"
           "# PREDICTION (written before filing): %s.\n"
           "%s\n") % (n, sp['mem'], sp['time'], q, sp['what'], q, sp['time_why'], sum(est), len(est), max(est) if est else 0,
                     round(sum(min(e, sp['time']) for e in est) * 2 / 60), sp['pred'], lc)
    b = body.replace('NAME=__NAME__; TLIM=__TLIM__', 'NAME=%s; TLIM=%d' % (q, sp['time']))
    open('%s/requests_NOT_FILED/%s.sh' % (SU, q), 'w').write(hdr + b)
    print(q, n, 'tasks')
