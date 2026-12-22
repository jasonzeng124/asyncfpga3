TIME = {'a': 600, 'b': 720, 'c': 720, 'v': 720}
_m = ("Model (research/data/speed/gen/suite/cost/cost3.py: the reference edge task's own phase profile minus vvp and the "
      "knife-edge rule, plus gcc -O2 per judged rung, 70 s measured, the generated runs and two trace windows; 2 cores): ")
TIMENOTE = {
 'a': "600 = ~3x the longest task. " + _m + "longest fold64 s2 x4 ~195 min; the reference edge tasks (tfedge_cut1 / cut2 / "
      "comp1-4, with vvp) ran 6-305 min. Local wall: test_memory_12 s4 1315-1580 s (with its rebuild), lfsrfind s1 1245-2049 s (rebuild reused).",
 'b': "720 (the cap; 3x is more). " + _m + "longest varshift s3 x8 ~350 min; the reference x8 edges ran 115-555 min on 2 "
      "cores (u8edge requests, mem 32G).",
 'c': "720 (the cap). " + _m + "fold64 s1 x4 ~200 min among the 2 routes with a profile; the 36 local edges kept none, "
      "and part c adds the knife-edge rule and a full vvp judge of ship (x8: up to ~2 h).",
 'v': "720 (the cap; 3x is more). " + _m + "longest ns_search s3 x2 ~257 min; val_edge_a1 / a2 / b1 / b2 / c1 ran 7-540 "
      "min. Local wall: test_memory_12 s4 1315-1580 s (with its rebuild), lfsrfind s1 1245-2049 s (rebuild reused).",
}
LOCAL = "bot node, 2026-12-22, J=1, load 80-100 on 16 CPUs; outputs research/data/speed/gen/suite/local/. GENERATOR: the body runs the generator of the checkout it runs from (no pinned copy); result.txt records gen= (commit), gen_mode= (collapse or faithful, read from rt.c) and gen_md5= (gen_sim.py + the C runtime). The checks below ran the committed stage-4 generator (collapse default, the body's own recipe at -O2) unless marked; with gen_prim's patches the default is faithful and the trace step compares the default run on every net: test_memory_12 s4 x2 on stage 4 + fix_vvp_functor_order + fix_collapse_default_off (gen_md5 fc0f9d57, an approximation of gen_prim_combined.patch, which was not delivered yet), built through gen_flow's gensim.sh at -O1 as these requests build: SAME (5/5 runs, edge, traces 2/2 IDENTICAL on every net). Generator stage 4 (this tree at 7df5a771a7): test_memory_12 s4 x2 (part v) SAME (5/5 runs by md5, edge, traces 2/2 IDENTICAL in both modes); lfsrfind s1 x2 NO-CHECK (8/9 runs SAME; d4_m0 refused at run time, an x in the DONE/HANG merge, so the edge is incomplete; ship trace IDENTICAL); dot2 s4 x2 (part a; 2 RAMB18, a DSP48E1 multiply) SAME (5/5 runs, edge, traces 2/2); branchloop s4 p8 in part c's mode SAME (9/9 runs: 8 verdict lines + ship against a fresh vvp judge; the 6 rungs remade with rows.tsv's fasm md5s; edge; traces 2/2; 3619 CPU s, rebuild 2007, ke_iter 483). Stage 3: test_memory_12 s4 SAME; negative control lfsrfind s1 with GS_NEG=1 (+1 ps on one ICBUF in ship's table) DIFFERS: every run and the n-net trace stayed the same, only the -faithful trace saw it (w9997 at 862 vs 861 ps)."
PRED = {
 'a': ("SAME on the routes whose reference runs have no x output; NO-CHECK on up to 27 whose reference has a run with "
       "bench_gate's ValueError on an x output (mostly the first failing rung, which the edge needs; lfsrfind s1's d4 was "
       "refused at run time: 'bs[1] is x: the DONE/HANG string merge is not covered'); DIFFERS on none. About 62 of 89 "
       "SAME. The 36 routes census.tsv refuses (RAMB18 PORTB, DSP48E1 BCASC) are not in this request (routes.tsv part R)."),
 'b': ("SAME on the 9 routes with no x-output run (quadrec s4 x8 and horner s2 x8 ship were byte-identical in stages 1 "
       "and 3), NO-CHECK on iterative_sqrt s2 (an x-output run); DIFFERS on none."),
 'c': ("every verdict line SAME and the fresh vvp ship judge equal to the generator's on the 32 routes with no "
       "x-output run; NO-CHECK on the 6 with one; DIFFERS on none. The rungs remade by ke_iter.sh / ladder.py match "
       "rows.tsv's fasm md5s (a mismatch is a NO-CHECK, not a DIFFERS). This mode ran locally once (branchloop s4 p8, stage 4): SAME, 3619 CPU s."),
 'v': ("SAME on the 51 validation routes with no x-output run (no validation route has RAMB18 port B), NO-CHECK on "
       "the 9 with one and on any DSP48E1 configuration the generator refuses (census.tsv does not cover validation); "
       "DIFFERS on none."),
}
for _p in PRED:
    PRED[_p] += (" These hold for the generator with gen_prim's combined patch (faithful default; runs ~10-40 % slower, under 1 % of a task). Filed on the stage-4 generator without it, a DIFFERS at a same-ps RAMB18 CLK/EN or FF tie would be one of gen_prim's bugs 1-3, not a new finding.")

