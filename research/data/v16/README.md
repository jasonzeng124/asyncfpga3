# Flow v16 (STAGED 2026-11-30, NOT filed)

**Definition:** flow v15 (research/data/v15/README.md) + the npnr bot's READY nextpnr + the T243 fix.
- **nextpnr:** patches/nextpnr-xilinx-async-timing.patch (sha256 007a56666e53a509; npnr/FOR-RESEARCH.md 17:18 UTC) with
  its five knobs, `NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1
  NEXTPNR_ASYNC_CTRL=0.95`. Until the farm image carries the patch (ASK: image), each task runs with
  `TC=$SHARED/research_tc/npnr_a13`: a copy of npnr's tc/a13 (the image's toolchain, symlinked, plus the patched
  nextpnr, sha256 d1eac53c4368a52a), taken into research's own space so the npnr bot's later builds cannot change it.
  Checked here: cells/verify/toolchain.sh passes on it (every fingerprint), and it carries the patch's literal
  NEXTPNR_ASYNC_DPATH (0 in the image's binary, 5 in this one). Each task checks both again and stamps the sha256.
- **SUITE_NRUNS_NONDEGEN=1** (audit T243): a memory kernel whose arrays after GATE_NRUNS transactions per call are the
  host's fill again, though one transaction changes them, is judged at the next count that is not (image_resize: 3).
  research/tools/suite/suite_one.sh carries the knob only once every v15 part is submitted (the freeze); the staged
  parts set it. The change is research/data/v16/suite_one_nondegen.patch (git apply from the repo root; opt-in, unset
  byte-identical behaviour); tested on image_resize (degenerate at 2, not at 3), test_stdint, fill, gather (unchanged),
  and the scan of every memory kernel at 0 / 1 / 2 transactions (only image_resize is degenerate).
- **Control:** flow v15's same (kernel, seed). **Prediction** (in each part's header): P geomean -3 .. -9 % against
  v15 over the kernels both judge, call latency the same or better, no PASS lost.
- **Filed when:** every v15 part is submitted, and npnr's seeds 2-4 (np_v14ab_tfc4) confirm its seed-1 gain.
- **Not in it:** frontend unrolling (BDC_FE_UNROLL=2; its first A/B, countloop s1 local, is running), BD_NOCARRY (not
  READY).

Staged parts: staged/suite13t_s5a_v16_{1a..4b}.sh, made from v15's by a script (the v15 body unchanged; the toolchain
block before KS=(...), the knobs, SUITE_NRUNS_NONDEGEN=1, state_v16, the task line stamps the nextpnr sha256).
