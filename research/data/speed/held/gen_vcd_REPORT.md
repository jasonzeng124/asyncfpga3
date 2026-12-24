# gen_vcd helper REPORT (started 2026-12-22T09:12:58Z; FINAL 2026-12-22T11:43Z)
Goal: fullstack_dump.sh (and its whole_dump.sh, and the copy corner/fullstack_bands.sh) without iverilog / vvp: the
generator writes the same dump.vcd / run.log; consumers' outputs byte-identical.  Toolchain: TC=$SHARED/research_tc/npnr_a18,
cells/verify/toolchain.sh passed, nextpnr 8eb763d9512916cd (the two rebuilds used).

## STATE
- done (deliverables in keep/, MANIFEST.txt gives repo paths):
  - keep/gen_vcd.patch (md5 71035ba7, 115 files) -> research/data/speed/held/gen_vcd.patch, on top of gen_s6, gen_dyn_wide,
    gen_dyn_portb, gendyn_campaign (local commit 0db540a73b in wt).  Code: gen_sim.py (GENSIM_VCD=1 vcd_layout / vcd_code;
    no-model ps7_bench accepted only under GENSIM_VCD=1), rt.c (-vcd), new research/tools/eventgraph/gensim_dump.sh,
    fullstack_dump.sh + fullstack_bands.sh (both their sim lines and their whole_dump.sh), auto_size.sh stk_key (+ the
    generator's 7 sources).  Docs + evidence: research/data/speed/gen/vcd/ (README.md, vcd_cmp.py, scripts/, evidence/) and
    the Stage 7 section of research/data/speed/gen/README.md.  No vvp fallback, no switch.
  - gensim_switch.patch (md5 6e9f072a): no common file; both orders apply on a scratch index at 0db540a73b, same tree
    08981cb235 (final check 11:42Z in keep/MANIFEST.txt).  Memo keys moved: auto_size stk_key, suite_one dck_key
    (+ m36/m36s/m50): the same as gensim_switch's -> land in the same quiet window.
  - 7 farm-judged routes (sdf/fasm = ref rows; evidence/routes.txt): lfsrfind s1 x2, mul_example s1 (12 DSP48E1, RAMB18
    port B, keep.v alias), test_memory_12 s1 d1 (validation), gather s4 (DSP BCASC + RAMB18), lfsrfind s2 x4 (rebuilt),
    horner s2 x8 (27 DSP), branchloop s4 p8 (rebuilt).  All: run.log IDENTICAL; dump.vcd header/$dumpall/$dumpvars
    byte-identical and every variable's (time,value) list identical (0.03-0.25 % of steps list different variables in
    another in-step order: engine event order, read by no reader); every reader's output identical (24-30 files/route).
  - flow knobs: DUMP_FIELD=min, fullstack_bands slowmax + meas bands, GATE_PLUSARGS: same result.  -O1 = -O0 bytes.
  - whole_dump.sh: covered.  3 judged routes (lfsr s1, mul s1, horner s2 x8): run_whole.log IDENTICAL, dumps same per
    variable, eventgraph on the whole dumps IDENTICAL.  End to end via eventgraph's own NeedWhole on divmods s1 (period
    3228000 ps = 269 bench clocks): both arms redump, run_whole.log + whole dump + all 28 reader files IDENTICAL.  BUT that
    divmods rebuild is NOT the judged route (sdf 7553bb25 vs 009b91ac; board_rebuild says so and exits 0): path demo only.
  - negative controls: +1 ps on one ICBUF (bench lines identical, VCD + eventgraph nodes/arcs DIFFERENT); one dropped
    value line (VCD + 6 readers DIFFERENT); the first VCD code on mul (header DIFFERENT, run.log identical); refusal exit 3.
  - CPU (user+sys, whole script, fid cache warm, gen compiling): 7 routes 729 s vvp vs 219 s gen (3.3x; 1.2x-5.6x);
    sim phase 603 vs 95 s (6.4x; gcc -O0 ~10 s/route).  whole redump 214-360 s -> 6.5-9.6 s; eventgraph incl. redump on
    divmods 551 s -> 35 s wall.  maxRSS horner 4.47 -> 1.59 GB.  Both engines deterministic run to run.
  - found: eventgraph.py l.430 prints a set in hash order (check.txt 'in graph only:' differs between ANY two runs);
    comparisons pin PYTHONHASHSEED; not fixed (memo key).
  - incident: 11:09Z a temp file 'x' landed in /tmp/bot/repo (wrong cwd); removed within a minute, repo status clean.
  - wt2 and the rebuild worktrees removed + pruned.  wt ($WD/wt, detached 0db540a73b + uncommitted changes = the patch)
    kept for inspection: remove with  rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune
  - ALSO 2026-12-22T11:44:06Z: at the moved HEAD d80be21b5a (scratch index): its committed research/data/speed/held/{gen_s6,gen_dyn_wide,gen_dyn_portb,gendyn_campaign}.patch, then gen_vcd.patch, then research/data/speed/held/switch/gensim_switch.patch (md5 6e9f072a): all apply (the held patches' own whitespace warnings only).
- running: nothing (no process of this helper is left).
- next (research agent): land gen_vcd.patch with/after gensim_switch in one quiet window (no AUTO_CKPT flow in flight, no
  filed-not-submitted farm request); still vvp after both: SDF annotation gates, Dynamatic RTL checks, Dynamatic farm
  bodies pinned at 8acc13adfc, refused monitors, tools outside the flow (vcd/README.md).  Not shown: a farm run of the
  patched flow; the judged divmods route; dump equality on kernels outside these 7 + divmods.
- raw runs: /tmp/bot/runs/gen_vcd (wiped at job end; everything quoted is in keep/vcd/evidence).
