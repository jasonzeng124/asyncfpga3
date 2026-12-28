# gen_s5 REPORT (helper of the research agent; stage 5 of research/data/speed/gen: registered DSP48E1, RAMB18 port B, BCASC)

## STATE (updated 04:34 UTC 2026-12-22) -- DONE; nothing running
- Deliverables in keep/ (MANIFEST.txt):
  - gen_s5.patch: stage 5. Applies to repo HEAD 276ed3535a.
  - prim/: runall_s5.patch and cases_s5.py.
  - combo/: the gen_prim stack, in both orders.
  - b0/gen_s5b.patch: stage 5b, on top of stage 5.
  - checks/ and b0/checks/.
- Worktrees left for inspection: $WD/wt (detached at 7df5a771a7, the edits are uncommitted) and $WD/bq/wt (the
  board_rebuild lane's worktree). To remove: `rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune` (same for $WD/bq/wt).
- Not done (next steps, if wanted):
  - BCASC in combinational cells (ours: gather, memsum x2; 8 routes);
  - port B on a second route (another bd_mem2p kernel: iir, image_resize, vector_rescale ...), then drop the
    GENSIM_PORTB opt-in and set census flag 1;
  - the WRAP38_PORTB Dynamatic host (image_resize x4).

## Results (details: README "Stage 5" in keep/gen/README.md, "Stage 5b" in keep/b0/gen/README.md)
- Registered DSP48E1 (prims.v g_reg: AREG = ACASCREG = BREG = BCASCREG = 1, CREG = MREG = 0; (ZMUX, PREG) in
  (0,0) (5,0) (1,1) (5,1)). Rebuilt Dynamatic routes, nextpnr 6e5d224472232d5d. run.log, judge38 and every dump are
  byte-identical to vvp:
  - dot2 s1: 12000 m0 PASS, 6475 m0 PASS, 6450 m0 FAIL, 6475 m2 FAIL, 6450 m1 FAIL;
  - memsum s1: 6825 m0 PASS, 6825 m2 PASS, 6800 m0 FAIL, 6825 m3 FAIL;
  - digitsum s1: 5375 m0 PASS, 5350 m0 FAIL.
  - dot2 whole-run trace: 11072 nets / 2670690 changes identical.
  - TCLK_P netlist-edit control (vvp PASS -> FAIL right=2): the generator equals vvp.
  - harness dspreg 8/8.
- Stage 5b (BREG = BCASCREG = 0 and BCASC = 1 in registered cells):
  - share_test_2 s1: identical at 8050 m0 PASS, 8025 m0 FAIL, 8050 m1 PASS;
  - share_test_2 s2: identical at 7675 m0 PASS, 7650 m0 FAIL;
  - harness dspreg_b0 8/8 and dspreg_bcasc 4/4;
  - the stage 5 references and the stage 1-4 regression are unchanged with this code.
- RAMB18 port B, opt-in GENSIM_PORTB=1:
  - harness ramb18b 10/10; the ramb18b_nc netlist edit 5/5 equal to vvp;
  - our fill x2 s1, rebuilt (nextpnr 8eb763d9512916cd): run.log byte-identical. The TSU_DIB netlist-edit control
    gives 156 port B SETUP lines in vvp (a FAIL), and the generator is identical to it.
  - prims.v quirks: the port-A-side collision check never fires on even wakes of the merged @(clk); viol prints
    "DDRB" for ADDRB.
- Model-defect controls:
  - port B parity reversed: caught by the harness walks, NOT by the fill route;
  - CEA2 ignored: caught by the harness, NOT by dot2;
  - a functor fanout-order swap: caught by neither.
- Regression with the final code: fibcall x3, fill x3, loop_path x3, bs1 full judge, horner s2 x8, quadrec s4 x8 all SAME.
- gen_prim stack (fix_vvp_functor_order with 2 hunks hand-resolved, + fix_collapse_default_off): dot2 5/5 and memsum 4/4
  identical; harness dspreg / ramb18b / ramb18 / dsp48e1 SAME.
- Census:
  - Dynamatic OK 88 -> 167 with stage 5, 171 with 5b; left refused: image_resize x4 (WRAP38_PORTB host). The census
    evidence does not record BCASC, so the predicted-OK rows may still hide BCASC cells; with stage 5 alone those are
    refused, loudly.
  - Ours: 139 OK; 28 PORTB opt-in; 8 BCASC refused.
