# gen_annot helper -- the SDF annotation gate on the generator (brief: report by 16:30 UTC 2026-12-22)

## STATE (2026-12-22T13:43:42Z) -- DONE
- done: keep/gen_annot.patch (md5 9b76eebf), keep/gen_annot_repin.patch (600a3245), keep/switch_README_landing.md,
  keep/MANIFEST.txt, keep/annot/ (README + evidence + probe + scripts, = the patch's research/data/speed/gen/annot/),
  keep/annot_gate.py, keep/make_patch.out. Apply order: HEAD (four held patches landed 13:1x) + gensim_switch + repin +
  gen_vcd, then gen_annot.patch, then (re-pin decision) gen_annot_repin.patch; checked at e845f4f0d7+7, b685d00778+3,
  8cf1c24572 (there gen_vcd.patch itself fails on gen/README.md; gen_annot applies with or without it).
  Results: 14 routes (7 ours: x2 x4 x8+27 DSP, p8, 12 DSP + RAMB18 port B, DSP BCASC + RAMB18, tm12 rung; 7 Dynamatic: x2 x4
  x8, wide, port B, tm12 x4, fibcall) SAME verdict (both PASS) on the same WORK; 30 negative controls: the gate refuses 30,
  iverilog's gate fails 10 and misses 20 (README section 5); e2e: patched gls38.sh rc=0, patched bench_gate PASS 10/10
  with "annotate DONE sdf-warn/err 0". Worktree removed (the patch holds everything).
- running: nothing.
- next (research agent): landing per keep/switch_README_landing.md (same quiet window as gensim_switch / gen_vcd: eventgraph
  memo keys; re-pin together with repin.patch if possible).
