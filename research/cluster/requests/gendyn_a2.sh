#!/bin/bash
#CLUSTER array=76-151 cores=2 mem=16G time=360
# gendyn_a2 (2026-12-22T16:13Z, research): HALF of the withdrawn gendyn_a (research/data/speed/gen/suite/dyn/withdrawn/gendyn_a.sh), tasks 76-151 of
# part a with the SAME task numbers (routes_dyn.tsv rows), split so that each half fits the account's 250-task limit:
# gendyn_a (151 tasks) waited from 13:47 while smaller requests filed after it were submitted. Results: results/gendyn_a2/N.
# Body below = gendyn_a.sh's, unchanged; dg_task.sh at THIS checkout (v2 since 580cd40472).
# gendyn_a (prepared 2026-12-22 by a helper of research, NAME=gen_dyn; FILED by research 2026-12-22 13:46 UTC): the generated
# simulator (research/data/speed/gen/ AT THIS COMMIT, no pinned copy) against vvp, the DYNAMATIC side of the owner's bar
# (PROGRAM 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines and edges as vvp on every suite kernel, both
# sides), on flow v30's Dynamatic front (research/data/headline38/dyn_v30best.tsv: 151 routes OK + nested_loop s3 MISSING, no route) (151 routes). Task i = route i of part a in research/data/speed/gen/suite/dyn/routes_dyn.tsv
# (mkroutes_dyn.py at this commit; the reference's sim_wall_s longest first).
# NEEDS, AT THE FILING HEAD: research/data/speed/held/gen_s6.patch APPLIED (port B by default: image_resize's 4 routes
# and every other RAMB18 PORTB route) and the gen_dyn deliverables APPLIED: gen_dyn_wide.patch (gen_sim.py + bench_dyn.c:
# the dyn/wide_args.patch host, xbingcd), gen_dyn_portb.patch (dynportb/ + census) and gendyn_campaign.patch (suite/dyn/
# with dg_task.sh, routes_dyn.tsv, ref/, edge_sim.py; this file). Without gen_s6 the image_resize tasks come out NO-CHECK
# (RAMB18 PORTB refused); without gen_dyn_wide the xbingcd tasks (part v) come out NO-CHECK GENSIM-REFUSED.
# Body research/data/speed/gen/suite/dyn/dg_task.sh (its header says each step):
#   1. the route rebuilt as its reference's request built it: build38.sh + gls38.sh from $SHARED/dyn38/FRONT/K (manifest
#      checked) with the route's env (WRAP38_PORTB=1 for dynedge38_v22pb's; VAL = vdyn.sh's set-up incl. dyn/wide_args /
#      narrow_args.patch, applied to THIS task's tree), on the image's nextpnr 6e5d224472232d5d (TC default; NOT
#      npnr_a18). The route counts as the reference's when route.txt without its bit field, edge38's sta.txt (dyn_sta.py
#      on both SDFs at four bands, critical path listed) and gls provenance's GLS lines are byte-identical to the
#      reference's; else NO-CHECK REBUILD-DIFFERS (the .bit md5 is not reproducible: xc7frames2bit writes the frames
#      path and the date / time into the header);
#   2. gen_sim.py code with GENSIM_HOST=dyn38 and gcc -O1 ONCE (one netlist serves every period and META seed);
#   3-4. edge38.sh itself, with sweep38.sh running the binary (gen_flow's gensim_flow_dyn.patch hunks, applied to copies
#      in the task's work dir, never to the tree), DYN38_J = the J that reproduces the reference's rows (edge_sim.py: 4 on
#      213 of the 222 references with rows); compared: every row (columns 1-12), the row SET, edge.txt (text line + TSV
#      row without sim_wall_s), flip.judge;
#   5. per-call lines: a FRESH vvp of gls38's run_baked.vvp at EDGE and FIRST_FAIL (META 0) against the binary, run.log +
#      judge38 + every memory dump byte for byte; a 3 us net-trace window from the start of FIRST_FAIL's first failing
#      call (every depth-1 net of tb_ps.dut, cmp_trace.py); one more fresh vvp at the first differing row, if any (it
#      says whether the generator or the reference's older GLS version differs).
# Status per route: SAME / DIFFERS / NO-CHECK (reason=). References: suite/dyn/ref/K_sS_FORM.ref (mkref_dyn.py: the farm
# task's result / route / sta / edge / sweep_sorted / flip.judge / gls provenance, byte for byte, from
# origin/claude/cluster at fe726f6ca8; part a's 16 K = 8 rows from research/data/pred8v29/dyn_local, share_test_2's 4
# from dynedge38_st2.tsv, a result line only). gcc on the farm: /usr/bin/gcc 13.3.0 (as gensuite_*).
# time: 360 = ~3.5x the longest estimated task: collatz64 s3 p8, ~104 min (build + gls from the reference's phases.txt, 300 s where
# unknown; the generator's search at 2 % of the reference's vvp sweep wall over 2 cores, measured 1.3-1.5 % on
# fibcall / image_resize; the two fresh vvp in parallel = the longer of the reference's EDGE / FIRST_FAIL row walls;
# the trace's vvp = FIRST_FAIL's row wall; +2 min). mem=16G: local maxrss 0.85-2.5 GB (the largest: xbingcd x2, 2652
# LUTs, two vvp at once); the references' requests ran 4 vvp at 16G, these run at most 2 at once. cores=2: JOBS=2.
# Cost by the same model: part a ~87 core-h (43 h of task wall over 151 tasks) (the local runs: 66-2421 s wall a route, within the model;
# the longest task of both parts, collatz64 s2 p8 = part a 1, took 40 min at DG_J=2).
# Farm limits: 151 tasks x 2 cores; at most 300 cores and 250 tasks per account in flight: file it when the gensuite
# parts have drained (gendyn_a 151 + gendyn_v 75 = 226 tasks; at 2 cores, 150 run at a time under the 300-core cap).
# LOCAL CHECK (bot node, load ~25-30 on 16 CPUs, worktrees at 589f52e759 + gen_s6.patch + gen_dyn_wide.patch + these
# files, 2026-12-22; suite/dyn/README.md tabulates them, suite/dyn/local/ has one file per run):
#   SAME on 23 routes (part a 96 image_resize s1 x2 WRAP38_PORTB, 147 mul_example s4, 81 ipow s4, 132 branchloop s1,
#   136 lfsrfind s1, 124 while_loop_3 s3, 143 gather s2, 150 loop_path s2, 151 memsum s1, 108 single_loop s4, 22 digitsum
#   s2, 127 lfsrfind s2 x4, 109 countloop s2 x4, 113 while_loop_3 s1 p8; part v 50 fibcall s1, 53 crcu8 s1 (narrow_args),
#   25 / 24 xbingcd s1 / s4 (wide_args), 71 test_memory_12 s2, 74 / 73 test_memory_12 s3 x2 / x4, 34 bit_count s4 p8):
#   every reference source, front and form; each: route check passed, every replayed row, the row set, edge.txt and
#   flip.judge the same, 2/2 fresh vvp byte-identical, the 3 us trace IDENTICAL; 66-2036 s wall at DG_J=1-2, maxrss
#   0.8-3.3 GB. Part a 105 share_test_2 s1: NO-CHECK reference-result-line-only, as predicted (vvp 2/2, trace identical).
#   Part a 1 collatz64 s2 p8 (the longest task; resumed reference, partial replay): 74/74 reference rows SAME, EDGE /
#   FIRST_FAIL equal, vvp 2/2, trace IDENTICAL, 40 min wall at DG_J=2 -> NO-CHECK under the delivered rule (it ran the
#   revision before it and printed DIFFERS(edge) on the passes-below-FIRST_FAIL count, 3 vs 2).
#   Negative control DG_NEG=1 (+1 ps on the ICBUF of the trace window's busiest net, in the binary's delay table) on part
#   v task 50: status=DIFFERS in 226 s (ICBUF #998 -> w998, D 463 -> 464 ps; rows 39/39,
#   edge and vvp 2/2 stay SAME: 1 ps is below the 25 ps sweep grain; the trace finds it: 1 net differs, w998 at 6862738 ps
#   (vvp) vs 6862739 ps).
#   Found on the way: the first body built in OUTDIR/b, and a 150 / a 113 came out REBUILD-DIFFERS(sta.txt) on 4 hop
#   names that carry yosys's source path (".../dyn38/loop_path_s2/v/handshake_cmpi_0.v:33$2476..."; every delay equal);
#   dg_task.sh now builds in OUTDIR/dyn38/K_sS as run38.sh did, and both are SAME byte for byte.
# PREDICTION (written before filing): SAME on every route except: NO-CHECK on share_test_2 s1-s4 (part a; the reference
# is a result line only) and on the 5 K = 8 references whose rows no J reproduces (collatz64 s1-s4, iterative_division
# s1: local runs resumed by 8acc13adfc's resume; their rows are still compared one by one, a DIFF there is still DIFFERS,
# and so are EDGE / FIRST_FAIL / STA / the controls; not the count of passes below FIRST_FAIL nor runs, which depend on
# the rows a search ran: collatz64 s2 locally = 74/74 reference rows SAME, 8 more rows, EDGE / FIRST_FAIL equal).
# A REBUILD-DIFFERS NO-CHECK is possible on routes whose reference ran 8acc13adfc's or older tools (the validation set,
# dynedge38_b*/c): fibcall / crcu8 / xbingcd rebuilt identically at this checkout.
# READ: result.txt per task; rows.tsv / vvp_cmp.txt / trace_cmp.txt for a DIFFERS (its differing runs' logs are kept).
set -uo pipefail
PART=a; NAME=gendyn_$PART
read -r N PT K S F < <(grep -v '^#' research/data/speed/gen/suite/dyn/routes_dyn.tsv | awk -F'\t' -v p="$PART" -v t="$TASK" '$2 == p && $1 == t {print $1, $2, $3, $4, $5}')
[ -n "${K:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK-in-part-$PART" > "$OUT/result.txt"; exit 0; }
[ -f research/data/speed/gen/suite/dyn/dg_task.sh ] || { echo "status=NO-CHECK reason=dg_task.sh-not-in-this-checkout" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED kernel=$K seed=$S" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: $K s$S $F (nextpnr $(sha256sum "${TC:-$HOME/dev2/lib/fpgatoolchain}/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
DG_J=${JOBS:-2} research/data/speed/gen/suite/dyn/dg_task.sh "$PART" "$TASK" "$RUNS/dg" > "$OUT/dg.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/dg
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=NO-CHECK reason=dg_task.sh-left-no-result kernel=$K seed=$S" > "$OUT/result.txt"
for f in rows.tsv rows_sum.txt notes.txt cost.tsv log.txt vvp_cmp.txt edge_sim.txt route.txt sta.txt gls_provenance.txt refonly.txt; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
for f in edge.txt flip.judge sweep/sweep_sorted.tsv; do [ -f "$E/edge/$f" ] && cp "$E/edge/$f" "$OUT/gen_$(basename "$f")"; done
[ -f "$E/trace/cmp.txt" ] && cp "$E/trace/cmp.txt" "$OUT/trace_cmp.txt"
tail -5 "$E/build.log" "$E/gls.log" "$E/edge.log" > "$OUT/tails.txt" 2>/dev/null
# the runs that differ: both logs and judges (at most 4 rows, 400 kB each)
if grep -q 'status=DIFFERS' "$OUT/result.txt"; then
  mkdir -p "$OUT/diff"
  awk -F'\t' '$3 == "DIFF" {print $1 "_m" $2}' "$E/rows.tsv" | head -4 | while read -r n; do
    for d in edge/sweep extra; do [ -f "$E/$d/p$n.log" ] && head -c 400000 "$E/$d/p$n.log" > "$OUT/diff/gen_p$n.log" && cp "$E/$d/p$n.judge" "$OUT/diff/gen_p$n.judge"; done
  done
  for f in "$E"/vv/vvp/*.log "$E"/vv/vvp/*.judge "$E"/vv/gen/*.log "$E"/vv/gen/*.judge; do [ -f "$f" ] && head -c 400000 "$f" > "$OUT/diff/$(basename "$(dirname "$f")")_$(basename "$f")"; done
fi
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
