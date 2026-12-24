#!/usr/bin/env python3
"""mkreq.py ROUTES.TSV REQDIR NOTES.PY -- writes REQDIR/gensuite_{a,b,c,v}.sh from one template.
NOTES.PY defines TIME = {part: minutes}, TIMENOTE = {part: text}, LOCAL (text), PRED = {part: text}."""
import sys, textwrap
routes, reqdir, notes = sys.argv[1:4]
ns = {}; exec(open(notes).read(), ns)
n = {}
for l in open(routes):
    if l.startswith('#'): continue
    f = l.rstrip('\n').split('\t')
    if f[1] in 'abcv' and len(f[1]) == 1:
        n[f[1]] = n.get(f[1], 0) + 1
def wrap(s):
    return '\n'.join('# ' + x for x in textwrap.wrap(s, 118))
COMMON = ("Task i = route i of part {P} in research/data/speed/gen/suite/routes.tsv (mkroutes.py at this commit; the "
  "longest edge task first). Body research/data/speed/gen/suite/gs_task.sh (its header says each step): the route rebuilt "
  "as edge_task.sh does (sdf md5 = the spec's, else NO-CHECK REBUILD-FAILED); {RUNGS}; the GLS environment as "
  "margin_gate.sh meas builds it, without iverilog; gen_flow's gensim.sh build (gen_sim.py, then gcc -O1 once per "
  "structure hash + code key; GENSIM-REFUSED exit 3 = that rung NO-CHECK); every judged "
  "(rung, META) run with bench_gate.sh's plusargs (TBATCH as edge_task.sh sets it); the verdict by bench_gate.sh's own "
  "code, kept as edge_task.sh keeps it (the last line of stdout + stderr: 52 reference verdicts are bench_gate's "
  "ValueError on an x output); the edge replayed from the generator's verdicts (edge_from.py) against the reference's; "
  "a FRESH vvp net-trace window (3 us, the depth-1 nets of tb_ps.dut, cmp_trace.py) on ship and on the first failing "
  "rung, compared on every scalar net with the binary as the runs used it (the generator's default is -faithful at this "
  "commit; with a collapse default gs_task.sh compares the n nets and adds a -faithful run). "
  "{CMP} Status per route: SAME (every compared run, the edge and both traces the same, nothing unchecked) / DIFFERS "
  "(anything compared differs) / NO-CHECK (the reason quoted; a generator refusal as it printed it). Routes that "
  "research/data/speed/gen/census.tsv says the generator refuses are not filed (routes.tsv part R: 28 RAMB18 PORTB=1 -- "
  "stage 5 models it only behind GENSIM_PORTB=1, checked on fill x2 s1 -- and 8 DSP48E1 BCASC=1 at this commit; mkroutes.py moves them back when the census changes). Known refusal at run "
  "time, not in the census: an x in the bench's DONE / HANG string merge "
  "(lfsrfind s1's d4, whose reference verdict is bench_gate's ValueError on an x output; 43 of the filed routes have such a run, "
  "most at the first failing rung, which the edge needs; routes_x.tsv lists them for gensuite_x.sh). gcc on the farm: /usr/bin/gcc 13.3.0 "
  "(results/np_np_probe_walkc/1/summary.txt; oracle_mem.sh compiles there too), the bot node's version; the generated "
  "code needs libc and libm only. TC = $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as every reference edge.")
PART = {
 'a': dict(mem='16G', what="every x2 / x4 / p8 route flow v30 ships (research/data/headline38/ours_v30.tsv) whose edge task "
   "left per-run outputs on claude/cluster (tfedge_cut1 / cut2 / comp1-4)",
   rungs="each judged rung's bits by mkrung.sh from the reference's trims (fasm md5 = the reference's)",
   cmp="Compared with the reference (research/data/speed/gen/suite/ref/K_sS_FORM.ref, mkref.py: each judged run's "
       "verdict.txt and benchres.txt md5 -- the content stays on claude/cluster -- the rungs' trims and md5s, the result "
       "line): verdict and benchres (BENCHRES / MEMPORT / RUNT lines + 'RAMB18 lines: N', the requests' form) by md5, "
       "per run. vvp does not run the searches again.", env='', pre=''),
 'b': dict(mem='32G', what="every x8 route u8m ships (research/data/headline38/ours_u8m.tsv) whose edge ran on the farm "
   "(research/data/unroll8/farm/edge_K_sS); mem 32G as u8edge_u8fm.sh (an x8 rebuild met an oom_kill at 16G)",
   rungs="each judged rung's bits by mkrung.sh from the reference's trims (fasm md5 = the reference's)",
   cmp="Compared as in gensuite_a.sh: verdict and benchres md5 per run against the reference "
       "(research/data/speed/gen/suite/ref/K_sS_u8.ref). vvp does not run the searches again.", env='', pre=''),
 'c': dict(mem='32G', what="every shipped route whose edge kept only rows.tsv (the p8 and x8 local edges, and the two farm "
   "tasks the headline took from local reruns): GS_LADDER=1",
   rungs="the rungs made again as edge_task.sh steps 3-4 make them (ke_iter.sh, ladder.py; every rung's fasm md5 must "
         "equal rows.tsv's)",
   cmp="Compared with rows.tsv (no per-run file was kept): each run's verdict line (160 characters); ship META 0 is "
       "ALSO judged by a fresh vvp (margin_gate.sh, as edge_task.sh judges it), whose verdict and benchres must equal "
       "the generator's, so per-call lines are checked on ship only (level=verdicts+ship in result.txt). mem 32G for "
       "the x8 rebuilds.", env='GS_LADDER=1 OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2} ', pre=''),
 'v': dict(mem='16G', what="the validation kernels' shipped routes (research/data/validation/edge_tasks.txt, whose edges "
   "ran as val_edge_a1 / a2 / b1 / b2 / c1; owner 2026-12-22 02:05 UTC: they join the suite once their table is "
   "recorded). The body first copies the validation fixtures and vectors as vedge.sh does",
   rungs="each judged rung's bits by mkrung.sh from the reference's trims (fasm md5 = the reference's)",
   cmp="Compared as in gensuite_a.sh (research/data/speed/gen/suite/ref/val_K_sS_FORM.ref). vvp does not run the "
       "searches again.", env='',
   pre='''V=research/data/validation
# no "is a suite kernel" guard: once research/data/validation/merge/suitejoin.patch is applied the 21 are suite kernels
# and cloud/fixtures holds the same files (its emission check: 24/24 byte-identical); this copies the fixture the
# validation edge was routed from, before or after the merge
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \\
  && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \\
  || { echo "status=NO-CHECK reason=fixture-copy-$K-$F spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ -f $V/vec/$K.hex ]; then
  [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=NO-CHECK reason=vec-copy spec=$SPEC" > "$OUT/result.txt"; exit 0; }
fi
'''),
}
# part x: the routes the run-time x refusal leaves NO-CHECK (routes_x.tsv beside routes.tsv), each run as its own part
import os
_rx = os.path.join(os.path.dirname(routes), 'routes_x.tsv')
if os.path.exists(_rx):
    n['x'] = sum(1 for l in open(_rx) if l.strip() and not l.startswith('#'))
    PART['x'] = dict(mem='32G', what="the filed routes whose reference has a judged run with an x output "
      "(research/data/speed/gen/suite/routes_x.tsv: 27 of part a, 1 of b, 6 of c, 9 of v), which gensuite_a / b / c / v can "
      "only call NO-CHECK while the generator refuses such a run (bench.c: 'bs[1] is x: the DONE/HANG string merge is not "
      "covered', exit 4). NOT TO BE FILED until the generator covers that case. Task i = line i of routes_x.tsv, run "
      "exactly as its own part runs it (part v's fixture prelude, part c's GS_LADDER=1); mem 32G for the b / c routes",
      rungs="the rungs as the route's own part makes them", cmp="Compared as the route's own part compares.",
      env='env $XENV ', pre='if [ "$PART" = v ]; then\n' + PART['v']['pre'] + 'fi\n')
XHEAD = '''NAME=gensuite_x; TASK_X=$TASK
IFS=$'\\t' read -r XI PART TASK XK XS XF XR < <(awk -F'\\t' -v t="$TASK_X" '!/^#/ && $1 == t' research/data/speed/gen/suite/routes_x.tsv)
[ -n "${PART:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK_X-in-routes_x.tsv" > "$OUT/result.txt"; exit 0; }
echo "gensuite_x task $TASK_X = part $PART task $TASK ($XK s$XS $XF; the reference's x-output runs: $XR)" > "$OUT/x.txt"
XENV=; [ "$PART" = c ] && XENV="GS_LADDER=1 OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2}"
'''
BODY = r'''set -uo pipefail
PART={P}; NAME=gensuite_$PART
IFS=$'\t' read -r N PT K S F SPEC REF SRC TCS GSS RN < <(grep -v '^#' research/data/speed/gen/suite/routes.tsv | awk -F'\t' -v p="$PART" -v t="$TASK" '$2 == p && $1 == t')
[ -n "${{SPEC:-}}" ] || {{ echo "status=NO-CHECK reason=no-route-$TASK-in-part-$PART" > "$OUT/result.txt"; exit 0; }}
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || {{ echo "status=NO-CHECK reason=toolchain.sh-FAILED spec=$SPEC" > "$OUT/result.txt"; exit 0; }}
# the generator's path in the flow (gen_flow, research/data/speed/gen/flow/): research/tools/eventgraph/gensim.sh, taken
# into THIS task's tree from the committed patch when the checkout does not have it yet (after the switch commit it
# does); gs_task.sh builds through it when present (gen_path=gensim.sh in result.txt), else by the same recipe (own)
GFP=research/data/speed/gen/flow/gensim_flow_ours.patch
if [ ! -f research/tools/eventgraph/gensim.sh ] && [ -f $GFP ]; then
  git apply --include=research/tools/eventgraph/gensim.sh $GFP > "$OUT/gensim_apply.txt" 2>&1 \
    && echo "gensim.sh applied from $GFP (sha256 $(sha256sum < $GFP | cut -c1-16))" >> "$OUT/gensim_apply.txt" \
    || echo "gensim.sh NOT applied: gs_task.sh builds by its own recipe (gen_path=own)" >> "$OUT/gensim_apply.txt"
fi
{PRE}echo "$NAME task $TASK: $K s$S $F $SPEC ref $REF from $SRC (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
{ENV}GS_J=${{JOBS:-2}} research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" "$RUNS/gs" > "$OUT/gs.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/gs
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=NO-CHECK reason=gs_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"
for f in rows.tsv edge.txt notes.txt cost.tsv log.txt exp.txt ladder.txt ke_iter.out; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
tail -3 "$E/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
[ -d "$E/vvp_ship" ] && {{ mkdir -p "$OUT/vvp_ship"; cp "$E"/vvp_ship/verdict.txt "$E"/vvp_ship/benchres.txt "$OUT/vvp_ship/" 2>/dev/null; }}
mkdir -p "$OUT/g"
for d in "$E"/g/*/; do n=$(basename "$d"); mkdir -p "$OUT/g/$n"
  for f in verdict.txt benchres.txt gensim.err nocheck.txt gen.log mkrung.txt key.txt trace/cmp.txt; do [ -f "$d/$f" ] && cp "$d/$f" "$OUT/g/$n/$(basename "$f")"; done
done
# the generator's whole log of a run that differs (the reference's is on claude/cluster), at most 6, 400 kB each
awk -F'\t' '$3 == "DIFFERS" {{print $1 "_m" $2}}' "$E/rows.tsv" 2>/dev/null | head -6 | while read -r n; do head -c 400000 "$E/g/$n/run.log" > "$OUT/g/$n/run.log"; done
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
'''
for p, d in PART.items():
    if p not in n: continue
    hdr = ['#!/bin/bash', '#CLUSTER array=1-%d cores=2 mem=%s time=%d' % (n[p], d['mem'], ns['TIME'][p])]
    hdr.append(wrap("gensuite_%s (prepared 2026-12-22 by a helper of research, NAME=gen_suite; FILED <UTC> by research): "
                    "the generated simulator (research/data/speed/gen/ AT THIS COMMIT, no pinned copy: result.txt gives gen= gen_mode= gen_md5= gen_path= opt=; built through gen_flow's gensim.sh, applied into the task's tree from research/data/speed/gen/flow/gensim_flow_ours.patch while the switch commit has not landed) against vvp, our side of the "
                    "owner's bar (PROGRAM 2026-12-21 21:20 / 22:37, glsval_61's: the same verdicts, per-call lines and edges "
                    "as vvp on every suite kernel), on %s (%d routes). " % (p, d['what'], n[p])
                    + COMMON.format(P=p, RUNGS=d['rungs'], CMP=d['cmp'])))
    hdr.append(wrap('time: ' + ns['TIMENOTE'][p]))
    hdr.append(wrap('LOCAL CHECK: ' + ns['LOCAL']))
    hdr.append(wrap('PREDICTION (written before filing): ' + ns['PRED'][p]))
    body = BODY.format(P=p, PRE=d['pre'], ENV=d['env'])
    if p == 'x':
        assert body.count('PART=x; NAME=gensuite_$PART\n') == 1
        body = body.replace('PART=x; NAME=gensuite_$PART\n', XHEAD)
    open('%s/gensuite_%s.sh' % (reqdir, p), 'w').write('\n'.join(hdr) + '\n' + body)
    print('gensuite_%s.sh: %d tasks, mem %s, time %d' % (p, n[p], d['mem'], ns['TIME'][p]))
