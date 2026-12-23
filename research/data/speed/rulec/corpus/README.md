# research/data/speed/rulec/corpus -- frozen sizing rounds for the C++ rule (owner 2026-12-22 22:20 UTC)

One file per round, NAME.tar.xz (scratch is near its file limit), listed in INDEX.tsv (md5, bytes, the reference
rule's CPU per band, proposal size). Packs live at $SHARED/helpers/rulepar/keep/corpus/ (see MANIFEST.txt).

## What a pack holds (NAME/)
- in/seed1/pnr/{soak_xray.sdf, soak_routed.json, sizes.vh}: the rule's inputs as size_step.sh hands them to
  corner_audit (the routed design's prjxray-delay SDF, its routed JSON, the route's current line sizes);
  in/extra/: what else the source dir had (nextpnr.sdf, status.txt, the original flow run's ca_B.txt stdout) -- not
  read by corner_audit.
- knobs.txt: name, kind, nextpnr (patch set : fingerprint, or UNSTAMPED / see:FILE), note, source dir, reference_tree
  (the commit and checkout that made the outputs), run_root (the absolute path the outputs contain), bands, the full
  env, the argv (TREE / RUN / BAND placeholders), the merge command, python version, start / end with load, rc per step.
- rule_0.20/, rule_0.31/: corner_audit.py's outputs at each band (sizes.vh, lines.tsv, negative_sized.tsv, report.txt,
  verify.txt, tighten.log, skew.log, arb_fork.log, and its corner SDF soak.sdf + soak_routed.json);
  stdout_B.txt, time_B.txt (/usr/bin/time: wall, user, sys, maxrss; CA_JOBS=1).
- rule/{sizes.vh, negative_sized.tsv}: merge_rules.py of the two bands (per line the larger proposal) = what
  size_step.sh turns into chains.tsv.
- MANIFEST.md5: md5 of every file above.

## How it was made
tools/gen_round.sh NAME SRC KIND NEXTPNR NOTE: copies SRC's inputs, runs corner_audit.py of the reference tree (HEAD
e1a3615e58, the rule's files byte-identical at bae54b94a8) at bands 0.20 and 0.31 with the flow's env and argv
(size_step.sh / auto_size.sh rule(), flow v30) one after the other with CA_JOBS=1, then merge_rules.py; packs.
The same code on the same inputs gives the same bytes (self-compare: OUTCOME=SAME EXACT=SAME ROWS=SAME LOGS=SAME).

## Rounds (rounds.txt)
- horner s2 x8, in-place sizer rounds r1-r5 (r5 the clean final round), and usqrt (iterative_sqrt) s1 x2 r1-r4,
  fibcall r1 / r3 (validation kernel): the rule helper's 12-21 round dirs (/tmp/bot/speed/rule/rounds), npnr_a18.
- lfsrfind s4 x8 r1: u8b_v30 task 18 round 1 (a trip task), npnr_a18.
- branchloop s1 p8 (pred8v29, rebuilt by rv8): npnr_a18.
- memory kernels: test_memory_10, test_memory_12, u4_test_memory_12 (x4), fill, if_loop_3, loop_path_1_1; others:
  prime_1_0, ns_search_1_0, quadrec s4 (x?), from local helper runs. (u4_twoloops_1_0 was dropped: its source dir
  was cleaned before packing.)
- CAVEAT: rounds marked UNSTAMPED in knobs.txt come from local helper routes whose nextpnr was not recorded with the
  route. They are valid as rule inputs (the rule reads only the SDF / JSON / sizes), NOT as routed results: quote no
  timing from them.

## How to check a candidate (a port, or a changed Python rule)
1. Produce CAND/ laid out like a pack: CAND/rule_0.20/{sizes.vh,negative_sized.tsv,lines.tsv,...}, CAND/rule_0.31/...,
   CAND/rule/{sizes.vh,negative_sized.tsv}. For a Python tree: tools/cand_run.sh TREE NAME.tar.xz CAND.
2. tools/rulec_cmp.py NAME.tar.xz CAND [--cand-root RUNROOT] [--cand-tree TREE] [-v]
   OUTCOME (the bar, owner 22:23 / 22:25 UTC): per line SAME / NEAR (one element longer where the reference's
   lines.tsv says "bound by K (X ps left)" with X <= 1) / TRACE (any other one-element difference: trace it to a port
   bug, or to the Python's rounding -- then the port's value stands) / DIFF (two or more elements, a line or a
   negative row one side lacks, a negative's margin off by more than 1 ps). Exit 0 iff SAME or NEAR, 1 TRACE, 2 DIFF.
   EXACT / ROWS / LOGS: byte comparison after replacing run roots and trees by @RUN / @TREE (information; --exact
   makes EXACT decide).
3. tools/controls.sh: the tool's controls on usqrt_s1_x2_r1 (results in ctl/controls.txt): pos (the held stack tree)
   must be SAME; neg2 (one line one element longer, not at a boundary) and neg3 (HEAD with --a-frac 0.02) must fail;
   neg1 (--a-min 51, a 1 ps change) and hs2 (PYTHONHASHSEED=2: Python's set order only) are information.
