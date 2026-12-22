# T267 bar audit -- working notes (helper, route level)

Started 02:05 UTC 12-22. Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747.
Scratch /tmp/bot/t267/bar/. Deliverables here.

## 02:05-02:40 reading
- PROGRAM 21:20 / 22:37 bar: "same verdicts, per-call lines and edges as vvp on every suite kernel, both sides".
- gen README (stages 1-3), cvc README, vvp README, JOURNAL 23:44 -> 01:43 read.
- gen_suite farm body: NOT committed at 29c8542ff9. In progress at $SHARED/helpers/gen_suite/wt/research/data/speed/gen/suite/
  (gs_task.sh, mkref.py, edge_from.py, zz_dump2.v). Snapshot copied to /tmp/bot/t267/bar/snap_gen_suite/ at 02:2x UTC.
  It is OUR side only. No Dynamatic-side body, no CVC farm body found (research tree, cluster requests, $SHARED/helpers).
- CVC binary: $SHARED/research_tc/cvc_940440a4 (cvc_check.sh OK on this node).

## Reproduction route: Dynamatic fibcall s1 (x2), the farm's val_dyn_s1m/1 (EDGE 6880, FIRST_FAIL 6855)
- Tree: 8acc13adfc (vdyn.sh pins it: cells/gls 509229e0, tools/dyn38 931a6cd9) exported with git archive to
  /tmp/bot/t267/bar/t8; kernels/fibcall + validation fixtures copied from HEAD as vdyn.sh does. Manifest of
  $SHARED/dyn38/front_val/fibcall: OK. toolchain.sh: OK, nextpnr 6e5d224472232d5d (= the farm's).
- build38.sh: 29 s; Fmax 82.34 MHz, 1114 LUTs (= farm). bit md5 a32fc65b (farm 2e4c1701, gen stage 3 fdf58319): the .bit
  header holds the frames path and the build date/time, so bit md5 cannot match across builds; fasm 37d6c4af, sdf 5a54ae61.
- host/dynsil_ps7.v sha256 7ff8d4dd... = gen_sim.py's DYN_HOST_SHA pin.
- gls38.sh: 75 s. gen_sim.py code 0.36 s + gcc -O2 1.3 s (structure hash 8aec22a2971dbc40, 31401 delays).
- NB: my first harness used $RUNS for its output dir; the environment already sets RUNS=/tmp/bot/runs, so ~20 of the
  first outputs landed in /tmp/bot/runs/{vvp,gen,genF,cvc}. Moved back into /tmp/bot/t267/bar/dyn/runs/ at 02:22 UTC;
  /tmp/bot/runs is empty again (it was empty when I started). Variable renamed DR.

## 02:15-02:25 first results (fibcall s1, Dynamatic host)
- gen (merged, default) on all 66 (period, META) jobs: 15 s total CPU. Boundary at META 0: 6861 FAIL / 6862 PASS.
  6855 is a META-0-only failure: 6855 META 1 and META 2 PASS (gen; vvp agrees, below).
- vvp (8acc13adfc image): ~40 s user per run (not 47), 740 MB.
- CVC (cvc_940440a4, my own prep of the 8acc13adfc sources: DSP specify ifdef, sdf_annotate ifdef, static host tasks,
  NO generate-free LUT variants): compile 89 s user / 2.75 GB; run ~43-50 s user / 2.9 GB (no speed-up on this small
  route: the run is mostly start-up). **6880 META 0: FAIL (right=10, call 7 wrong result, call 11 HANG) where vvp and
  gen PASS.** 6855: FAIL right=7. 12145 and 13130: PASS. So CVC agrees far from the edge and differs AT the edge.
  To rule out my prep: rebuilding with research's own cvc_prep.py on HEAD's cells/gls (cvchead/) + a vvp image from
  the same HEAD sources (vvphead/).
- Net trace 6880 META 0 over [4.4, 5.1] us (my comparator tcmp.py; zz_tdump.v):
  - vvp vs gen -faithful: SAME (17175 nets, 207963 changes).
  - vvp vs gen default (merged wire+pin, the mode that makes verdicts): 3604 ICBUF-output nets (w*) absent from gen's
    trace and 278 present with other values -> DIFFERENT. research's cmp_trace.py says the same (3882 nets differ);
    with ONLY_N=1 it compares 3239 of 17175 nets and says IDENTICAL.
  - => gs_task.sh's trace step (default mode, no ONLY_N, no -faithful) cannot come out IDENTICAL on this route; fixing it
    with ONLY_N drops ~80 % of the nets (every routing wire); fixing it with -faithful traces a mode the judged runs do
    not use.
  - CVC with the dump module: segfault (signal 11), twice (windows [4.4,5.1] us and [0,0.1] us).
