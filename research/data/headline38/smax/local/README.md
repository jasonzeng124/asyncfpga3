# Local SLOW_MAX rows for the headline's SLOW_MAX column (2026-12-10)

assemble_smax.sh reads these alongside the farm's smax_ours / smax_dyn outputs.

- smax_dyn_18/: smax_dyn task 18 (if_loop_1 s2). The farm task FAILED on its node in 3 s with an empty log, so this is a local
  rerun with the same task.sh at the request's commit 7dcd0d03c2 (image nextpnr 6e5d224472232d5d).
- ours_share_test_2_sN/ (N = 1-4): our edge at SLOW_MAX for share_test_2. These are smax_ours's body run locally: the v22 spec, the
  worktree at b355d91c1a + smax_tools.patch, OE_CORNER=smax, and the flow's nextpnr npnr_a18 8eb763d9512916cd. board_rebuild
  reproduced each spec's sdf (rebuild.txt). result.txt gets ` corner=smax` appended, as smax_ours appends it.
  share_test_2 is in no farm task list because it had no Dynamatic row until the S9 DSP cascade model (6becb0d785).
- dyn_share_test_2_sN/: Dynamatic's edge at SLOW_MAX for share_test_2. These are run38.sh at 6becb0d785 (the S9 model) with
  DYNSIL_BAND=1.0 and every cell at 1.0, using the front export, on image nextpnr 6e5d224472232d5d. result.txt gets ` band=1.0`
  appended, as smax_dyn appends it. gls_provenance.txt is the band line from gls.log.

Caveat for share_test_2's Dynamatic rows, the same as at meas (headline38 README): nextpnr writes no SDF arc for a registered
DSP48E1. The model uses a nominal 1000 ps clock-to-out, which is NOT scaled to SLOW_MAX.
