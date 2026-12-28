TIME = {'a': 600, 'b': 720, 'c': 720, 'v': 720, 'x': 720}
_m = ("Model (research/data/speed/gen/suite/cost/cost3.py: the reference edge task's own phase profile minus vvp and the "
      "knife-edge rule, plus gcc per judged rung and the generated runs; 2 cores): ")
_f = ("Farm-like local task at 9ec2733f40 (below): dot2 s4 x2, 772 s wall at JOBS=2 against its farm edge task's "
      "1068 CPU s (tfedge_cut1/15).")
TIMENOTE = {
 'a': "600 = ~3x the same kind's history scaled by the farm-like task: dot2 s4 took 772 s here against its farm edge task's 930 s elapsed (0.83x); part a's longest edge task (fold64 s2 x4, tfedge_comp3/1) ran 236 min, so ~196 min, x3 = ~590. The model (cost3.py, gcc 35 s at -O1) gives 191 min for it. ",
 'b': "720 (the cap; 3x is more). " + _m + "longest varshift s3 x8 ~350 min; the reference x8 edges ran 115-555 min on 2 "
      "cores (u8edge requests, mem 32G). " + _f,
 'c': "720 (the cap). " + _m + "fold64 s1 x4 ~200 min among the 2 routes with a profile; part c adds the knife-edge rule "
      "and a full vvp judge of ship (x8: up to ~2 h). Local: branchloop s4 p8 in this mode 3610 s wall, 3619 CPU s (rebuild "
      "2007, ke_iter 483) at J=1 on stage 4. " + _f,
 'v': "720 (the cap; 3x is more). " + _m + "longest ns_search s3 x2 ~257 min; val_edge_a1 / a2 / b1 / b2 / c1 ran 7-540 "
      "min. Local: test_memory_12 s4 1315-1580 s wall with its rebuild. " + _f,
 'x': "720 (the cap): its routes are parts a / b / c / v's, up to an x8 rebuild and part c's ladder.",
}
LOCAL = ("FARM-LIKE TASK AT 9ec2733f40 (2026-12-22, bot node, load ~90 on 16 CPUs): a fresh worktree at 9ec2733f40, "
  "build/frontend filled from cloud/fixtures/frontend as the farm fills it and nothing else, cwd its root, TASK=86 JOBS=2 "
  "OUT RUNS SHARED set (TMPDIR on /tmp), this request's body as committed (research/data/speed/gen/suite/requests_NOT_FILED/"
  "gensuite_a.sh): task 86 = dot2 s4 x2 (2 RAMB18 on port A and a DSP48E1 multiply: the functor-order fix acts on the "
  "RAMB18 CLK / EN arcs): SAME in 772 s wall (JOBS=2; 1446 CPU s: rebuild 1010, mkrung 90, env 187, gensim.sh gen 2 + gcc -O1 103 for 3 structures, runs 13, fresh vvp trace windows 41): 5/5 runs by verdict and benchres md5, edge ke / ke1 the same, traces 2/2 IDENTICAL on every net (10029 nets, 130814 and 129541 changes); result.txt gen=9ec2733f40 gen_mode=faithful gen_md5=184db0e5 gen_path=gensim.sh opt=-O1; gensim_apply.txt: applied from the patch. GENERATOR at 9ec2733f40 = stage 5 + 5b + gen_prim's combined fixes (vvp functor order, "
  "-faithful default), sha256: gen_sim.py 6612355ba546c74f9a68b5a4fd10ad21c7ce63cc3b0e560397eb33e4ef95571b, netparse.py "
  "a5a31e9e3696795fb944efb6354f1ba9c6ed54ac945347e7bf92ddd3e17d0c0e, ext.py "
  "085c9419acf5c12308a74ecec56561e9f17f3918bf956d3e5596cb381060f100, rt.c "
  "0244c21a1b49a63cd7380c6c7358d3ec10d7bcdba8cecb8722c488db042078ed, rt_ext.c "
  "c9d65be22344bb6236d127b6adb15ad2cad73fdb5aef6a4b80e3dc83b7907d3a, bench.c "
  "bbae2fd4f0d87dfb61b02adb02ddac7bb9abd05e3e2fbcc1bdcbc47edceb3290, bench_dyn.c "
  "a12172a669122bc2c7f12b9f1a2f1b5eeab11fc28c33ec7697aebb3a4cac4b5f; gensim.sh from gen_flow's gensim_flow_ours.patch "
  "57127930d91196d0a3fbc1ffcb4bec65eb440af38443ffaf5ab092d5ade42953 (research/data/speed/gen/suite/gen_sha256.txt). "
  "EARLIER CHECKS on older generators (research/data/speed/gen/suite/local/): stage 4 + gen_prim's two patches through "
  "gensim.sh at -O1: test_memory_12 s4 x2 SAME (5/5 runs, edge, traces 2/2 on every net); stage 4 (own build, -O2): dot2 "
  "s4 SAME, test_memory_12 s4 SAME, branchloop s4 p8 in part c's mode SAME (9/9 runs, the 6 rungs remade with rows.tsv's "
  "fasm md5s, edge, traces 2/2), lfsrfind s1 NO-CHECK (d4_m0 refused at run time: the x refusal); stage 3: negative "
  "control lfsrfind s1 with GS_NEG=1 (+1 ps on one ICBUF of ship's table) DIFFERS (only the every-net trace saw it), "
  "mul_example s1 NO-CHECK (RAMB18 PORTB refused).")
_g = (" The generator at this commit already has gen_prim's order fixes, so a DIFFERS is a finding to minimize "
      "(research/data/speed/gen/prim/'s harness), not a known bug.")
PRED = {
 'a': ("SAME on the 62 routes with no x-output run; NO-CHECK on the 27 of routes_x.tsv (one of their judged runs, mostly "
       "the first failing rung, is refused at run time, so the edge cannot be replayed; their other runs are still "
       "compared and a difference there is still a DIFFERS); DIFFERS on none. The 36 routes census.tsv refuses (28 RAMB18 "
       "PORTB, 8 DSP48E1 BCASC) are not in this request (routes.tsv part R)." + _g),
 'b': ("SAME on the 9 routes with no x-output run (quadrec s4 x8 and horner s2 x8 ship were byte-identical in stages 1 "
       "and 3), NO-CHECK on iterative_sqrt s2 (routes_x.tsv); DIFFERS on none." + _g),
 'c': ("every verdict line SAME and the fresh vvp ship judge equal to the generator's on the 32 routes with no x-output "
       "run; NO-CHECK on the 6 of routes_x.tsv; DIFFERS on none. The rungs remade by ke_iter.sh / ladder.py match rows.tsv's "
       "fasm md5s (a mismatch is a NO-CHECK, not a DIFFERS). This mode ran locally once (branchloop s4 p8, stage 4): SAME."
       + _g),
 'v': ("SAME on the 51 validation routes with no x-output run (no validation route has RAMB18 port B), NO-CHECK on the 9 "
       "of routes_x.tsv and on any DSP48E1 configuration the generator refuses (census.tsv does not cover validation); "
       "DIFFERS on none." + _g),
 'x': ("filed before the generator covers the x merge: all 43 NO-CHECK (the refusal). Filed after: SAME on all 43 "
       "(verdicts, per-call lines, the edge, traces), DIFFERS on none; a ValueError reference verdict is bench_gate's own "
       "output on an x, so the generator must print the same x for the verdict line to match."),
}
