# The wide-args Dynamatic host (xbingcd x2) on the generator (helper gen_dyn, 2026-12-22 07:1x-07:5x UTC)

**Change (gen_dyn_wide.patch, on top of gen_s6.patch).** The generator now accepts the Dynamatic validation routes built
with research/data/validation/dyn/wide_args.patch (DYN38_WIDE_ARGS=1). Of the routes that exist, these are xbingcd
x2 s1-s4: expint, the only other kernel listed in wide_args.txt, has no route (BUILD-FAILED x4). Before this change,
gen_sim.py refused those routes: "GENSIM_DYN_HOST: not the checked file".

**Why the host differs (checks/host_diff.txt).** Under DYN38_WIDE_ARGS=1, host38.py writes a dynsil_ps7.v with sha256
08166748..., not the pinned 7ff8d4dd... It differs only in the argument-vector stride:
- call j's words are vmem[vs*j + k], where vs = (nwords > 2) ? nwords : 2, set right after +NWORDS;
- the vector count stops at the first x in vmem[vs*nvf + vs - 1];
- one added source line (the vs assignment, line 218) moves every later line down by one. That matters because the
  bench prints host line numbers: in the $readmemh WARNINGs at lines 225 and 230 (not 224 and 229), which open every
  run.log, and in the $finish lines.

xbingcd takes two 64-bit arguments, so NWORDS = 4 and vs = 4.

**Code.**
- gen_sim.py pins the second sha (DYN_HOST_WIDE_SHA) and emits `#define DYN_WIDE 1` for it. The structure hash gets a
  'wide' tag, so narrow hosts keep their hash.
- bench_dyn.c:
  - vs = 2, or max(2, NWORDS) under DYN_WIDE;
  - vm(i), which reads vmem[i] with Verilog's out-of-range value (all x);
  - HL(n), which gives the host line numbers, +1 under DYN_WIDE.
- A narrow host's generated C, delays and outputs are unchanged (checks/narrow_regression.txt). For image_resize s1 the
  structure hash stays e9d3248d64eeb034, and net_gen.c and delays.bin are byte-identical to gen_s6's. Four runs (6315 m0
  and m2 PASS, 6290 m0 HANG, 3600 m0) give log, judge and dumps byte-identical to the gen_s6 binary's.

## Checks against vvp (nextpnr 6e5d224472232d5d, the Dynamatic image's; worktree at 28e87d405c = gen_s6 + this change)
suite/dyn/dg_task.sh (gendyn_campaign.patch) ran on part v routes 25 (xbingcd s1 x2, reference val_dyn_s1m/6) and 24
(xbingcd s4 x2, val_dyn_s4n/57). It applied VAL plus wide_args.patch exactly as vdyn.sh does.
- **Route check:** route.txt without its bit field, edge38's sta.txt and the gls provenance lines are byte-identical to
  the references'. The references were built with 8acc13adfc's tools; these were rebuilt at 28e87d405c.
- **Replay:** edge38.sh ran with the binary at DYN38_J = 4 (edge_sim.py). s1 gave 29/29 rows SAME, with the same row
  set and edge.txt. These validation references keep no flip.judge.
- **Fresh vvp of run_baked.vvp at EDGE and FIRST_FAIL (META 0):** run.log, judge38 and dumps are byte-identical. That
  includes the two WARNING lines with host lines 225 / 230.
  - s1 8035 PASS and 8010 PASS. FIRST_FAIL 8010 PASSes at META 0 and FAILs at META 1, where call 9 gives the wrong
    result.
  - vvp takes 330-353 s a run; the generator takes 1.9 s.
- **The failing run, s1 8010 m1 (checks/vvp_fail_m1.txt):** this is the reference's FAIL row. A fresh vvp against the
  binary gives run.log (17 lines), judge38 (FAIL, call 9 result c1ef66dc where the C oracle gives c1ef7edc) and dumps
  byte-identical. vvp takes 389 s; the generator takes 2.1 s.
- **Traces:**
  - the 3 us window from t = 0 at 8010 m0 is IDENTICAL: 37439 nets, 3169583 changes;
  - the failing call 9 at 8010 m1, a 3 us window from its start (17.44-20.44 us), is IDENTICAL: 2885730 changes
    (checks/trace_fail_m1.txt).
- **s4 (checks/dg_task_xbingcd_s4.txt): SAME.**
  - route check passed; 28/28 rows with the same row set and edge.txt;
  - fresh vvp at EDGE 8365 m0 (PASS) and FIRST_FAIL 8340 m0 (FAIL, wrong_result = 1) identical;
  - the trace from FIRST_FAIL's first failing call (4.43-7.43 us) IDENTICAL: 2733426 changes.

## Negative control (checks/negctl_nowide.txt)
The control is the same net_gen.c with `#define DYN_WIDE 1` deleted, which gives stride 2 and the narrow host's line
numbers. It uses the same delays and the same paths, and is compared with the same fresh vvp logs:
- at 8035 m0 and 8010 m0: log DIFF and judge DIFF;
- the readmemh WARNINGs name lines 224 / 229;
- call 1 loads the wrong words (args 3928f89f,fae84927 instead of 00000001,00000000) and HANGs, giving FAIL (right = 1,
  hang = 1) where vvp PASSes 13 / 13.

The binary with DYN_WIDE equals vvp on the same runs.

## Not shown
- expint, the other wide kernel, has no route (BUILD-FAILED x4 at val_dyn); its wide host is the same file (the host
  does not depend on the kernel: the same sha on xbingcd s1 and s4).
- NWORDS 3 or 5-8; the vm() out-of-range branch, since no route has more than 2048 calls of 4 words.
- META > 2. Nothing here bears on silicon.
