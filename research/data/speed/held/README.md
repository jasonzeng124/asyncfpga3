# Held patches (not applied)

LANDED 2026-12-22 13:1x UTC, gensuite_a / b / c / v all submitted: gen_s6.patch (a81e2b3a33, own commit), then gen_dyn_wide +
gen_dyn_portb + gendyn_campaign (a5168e0168); research/data/speed/gen = tree 5ac8d6b4 = the gen_dyn helper's tested tree
96a221bff5. Still HELD: gen_vcd.patch, switch/gensim_switch.patch, switch/repin/repin.patch, gen_annot/gen_annot.patch (+ gen_annot_repin).
Checked 2026-12-22 14:2x UTC at HEAD 8cf1c24572+: they apply in this order, each with git apply --index: gensim_switch,
repin, gen_vcd (v2, md5 e8ee4e5b), gen_annot, gen_annot_repin. gen_vcd v1 (md5 71035ba7) stopped applying after gen_x7's
commit e6eaf83335 appended to research/data/speed/gen/README.md; v2 = v1 re-cut with that README conflict resolved
(both sections kept). Every other file of v2 is identical to v1's (checked by index listing).

Rule (journal 12-22): no generator change lands until gensuite_a / b / c / v are all "submitted". The four parts check
out HEAD when they are submitted, and all four must test the same generator (9ec2733f40's).

- gen_s6.patch (md5 9203e379; made against 9ec2733f40, also applies at b9653d2c1d): generator stage 6. The x DONE/HANG merge
  ("@ANE") is now modelled. RAMB18 port B becomes the default (GENSIM_PORTB is removed). Combinational BCASC, and z
  through a mux with an x select (with a refusal for every other z source). The evidence is inside the patch
  (research/data/speed/gen/stage6/), and the helper's working state is in gen_s6_STATE.txt. Census, ours side: 139
  -> 175 accepted, 0 refused. Dynamatic side: 171 accepted, 4 refused (image_resize x2 s1-s4, the WRAP38_PORTB host).
  Not shown: the annotation gate, Dynamatic's port B host, and routes_x.tsv beyond the routes checked.
  Lands in its own commit once gensuite_a AND gensuite_v are both submitted (M3 needs only gensuite_v).

- gen_dyn (helper, 2026-12-22 09:0x UTC; gen_dyn_MANIFEST.txt, gen_dyn_REPORT.md). Apply AFTER gen_s6.patch, in this
  order: gen_dyn_wide.patch (md5 6e82ce51), gen_dyn_portb.patch (7f02a4bc), gendyn_campaign.patch (29bc4362). Checked at
  44484e2272: all four apply, and research/data/speed/gen/ is then identical to the helper's tested tree (96a221bff5;
  only __pycache__ differs).
  - gen_dyn_wide: the generator accepts the wide_args Dynamatic host (xbingcd). s1 / s4 are SAME, a failing row and
    its call trace are byte-identical to vvp, and a control without the change HANGs.
  - gen_dyn_portb: evidence plus the census. The WRAP38_PORTB refusal was a wrong prediction: that flag does not touch
    dynsil_ps7.v (still the pinned sha), so no generator change was needed. image_resize x2 s1-s4: 108 / 108 sweep rows
    SAME, a fresh vvp vs generator byte compare at 5 periods (including a HANG and a wrong_array FAIL), whole-run
    traces IDENTICAL with port B active. Dynamatic census 175 / 175.
  - gendyn_campaign: the Dynamatic-side campaign body suite/dyn/dg_task.sh, with 226 routes that have references and
    requests gendyn_a (151 tasks) / gendyn_v (75), 2 cores, 16G, 360 min, ~136 core-h. Local runs: 24 routes, 23 SAME
    and 1 NO-CHECK as predicted (share_test_2 s1: its reference is a result line only). A +1 ps negative control comes
    out DIFFERS, caught only by the trace; rows and edge cannot see it below the 25 ps sweep step. Two body bugs were
    found locally and fixed: yosys cell names carry the build path, so the body now builds where the references did;
    and the edge columns of resumed references depend on which rows ran.
  - The requests are filed only after this whole set lands at HEAD and gensuite has drained (250 tasks per account).

- switch/ (gen_switch helper, 2026-12-22 ~10:1x UTC): gensim_switch.patch (sha256 40d1ee79..., one patch, ours + Dynamatic),
  to apply AFTER the four patches above, in its own commit. switch/MANIFEST.txt gives each file's final repo path; README.md
  and callsites.txt REPLACE research/data/speed/gen/flow/'s at landing. It has no knob and no fallback (GENSIM_SRC is
  removed), and a refusal ends the task with status=GENSIM-REFUSED. It changes the suite_one draw key and auto_size's
  full-stack key (one miss each). The landing checklist is in switch/README.md. Checks re-run on the switched tree are
  byte-identical to vvp (draws x5, the tm12 s4 edge ladder, a validation build, Dynamatic sweep38 at 5 periods,
  dg_task a136), with zero vvp calls (PATH shims); the negative control DIFFERS.
  Still vvp after it: fullstack_dump.sh, corner/fullstack_bands.sh and whole_dump.sh (gen_vcd's), the SDF annotation
  gates, Dynamatic's RTL checks, and the Dynamatic farm bodies until they are re-pinned from 8acc13adfc.
- switch/repin/ (dynrepin, 2026-12-22): repin.patch re-pins the Dynamatic farm bodies (vdyn.sh, vdynr.sh, dynedge38_u8 / u8b,
  dynedge38_u4b_body, local job_dyn.sh) from 8acc13adfc's vvp to the switch commit (research/tools/dyn38c/pin38.sh, found by
  content), with edge38_cache_gensim.patch v2 (no resume across pins). Apply AFTER gensim_switch.patch, own commit, under
  switch/README.md's landing item 5 (gendyn_a / v SAME first; pin38_show must name the switch commit). 6 farm routes SAME locally.
- gen_vcd.patch (helper gen_vcd, 2026-12-22; md5 71035ba7, 119 files incl. research/data/speed/gen/vcd/): the full-stack
  dump (fullstack_dump.sh, its whole_dump.sh, corner/fullstack_bands.sh) on the generator, no vvp, no switch. Applies after
  gen_s6 / gen_dyn_wide / gen_dyn_portb / gendyn_campaign, in either order with gensim_switch.patch (same tree, checked).
  7 judged routes (x2, x4, x8 + 27 DSP48E1, p8, mul_example, gather, test_memory_12): run.log identical; dump.vcd identical
  per variable; 24-30 reader outputs identical per route; negatives (+1 ps ICBUF, one value line dropped) caught.
  CPU 3.3x less. Moves the same memo keys as gensim_switch: land both in ONE quiet window. With it, take the one-line fix
  the helper found but could not make (a memo key): eventgraph.py's "in trace only / in graph only" lines print sets in
  hash order (check.txt differs between runs on one dump; P, nodes, arcs do not) -> sorted(). gen_vcd_REPORT.md,
  gen_vcd_MANIFEST.txt, gen_vcd_README_stage7.md.
- gen_annot/ (helper gen_annot, 2026-12-22): gen_annot.patch puts the SDF annotation gate on the generator in gls38.sh and
  bench_gate.sh (GATE_ANNOTATE), with no switch back to iverilog. Arc-placement accounting: every SDF arc is placed, or
  named and refused. SAME verdict as iverilog's gate on 14 routes (ours x2 / x4 / x8 + 27 DSP48E1 / p8 / DSP + RAMB18
  port B / cascade / tm12 rung; Dynamatic x2 / x4 / x8 / wide / port B / tm12 x4 / fibcall). Of 30 injected defects it
  refuses 30; iverilog's gate fails 10 and passes 20, among them dropped arcs or INTERCONNECTs that silently become nominal
  or 0 ps, and a COND arc gen.py bakes unconditionally. It also found that the old gls38 rule passes a MISSING annot.sdf.
  gen_annot_repin.patch moves pin38.sh's values to include it; land it as ONE re-pin with repin.patch (its values hold
  only if gen_vcd lands first, else take them from pin38_show at landing). Same memo keys as gensim_switch / gen_vcd:
  the same quiet window. NOT shown: CARRY4 / DSP48E1 / RAMB18 arc completeness, a wrong delay band (passes both gates), a
  farm run.
- earlystop/ (helper earlystop, 2026-12-22): earlystop.patch (md5 ceff1e7c, 10 files) stops a generator GLS run at its first
  failing batch (ours) / first wrong call (Dynamatic), decided INSIDE the bench (bench.c / bench_dyn.c, from the run's own
  oracle file: +STOPEXP), so the bytes up to the stop are the full run's and the stop point is deterministic. The verdict
  code re-judges a stopped log and refuses a stop it does not confirm ("GENSIM-FAILED stop rule": bench_gate.sh exit 3,
  judge38.py exit 2), never a silent FAIL. Same PASS/FAIL word; a stopped verdict ends "| stopped at batch J, its first
  failing batch (GATE_STOP_FIRST): WHY" / "| stopped at call J, its first wrong call (DYN38_STOP)".
  - Ours: opt-in GATE_STOP_FIRST=1, set only in edge_task.sh's judge() (suite draws, the sizer, ab_judge, suite tables and
    gs_task read failing draws' k/n / latency and keep full runs). Dynamatic: sweep38.sh DYN38_STOP default 1 (edge38.sh
    unchanged, so edge38_cache_gensim / edge38_scan and their sha256 still apply); dg_task.sh runs edge38 with DYN38_STOP=0.
  - Cut at eb80b68bc0 + the held chain. At HEAD 91df5da8b9 the held chain itself no longer applies (gensim_switch's
    dg_task.sh hunks after dg_task v2; gen_vcd's gen/README.md hunk); when it is re-cut, take earlystop.patch's dg_task.sh
    hunk from earlystop_dg_task_v2.patch (the same one line, DYN38_STOP=0 on the edge38 call, cut against 91df5da8b9's
    dg_task.sh). Its other nine files and pin38's inputs are unchanged between eb80b68bc0 and 91df5da8b9.
  - Apply AFTER gen_annot_repin.patch (checked: applies to the held chain's files in order at eb80b68bc0), its own commit,
    in the SAME quiet window as gensim_switch / gen_vcd / gen_annot: it changes bench.c / bench_dyn.c / rt.c / rt_ext.c
    (gensim.sh's code key: one gcc per route structure; suite_one.sh's draw key) and research/tools/dyn38 (pin38). It
    re-pins pin38.sh itself (PIN38_DYN38 b2786ad7..., PIN38_GEN ec32884a1133f3f5), values that hold only on top of the
    whole held chain in order: else recompute (earlystop scripts/pinvals_wt.py, or pin38_show at landing) and check that
    pin38_show names the landing commit. Supersedes research/tools/oestop/bench_gate_stop.patch and
    research/tools/dyn38c/sweep38_stop.patch (vvp-era 5 s / 10 s polls; no live body applies them).
  - Unchanged: every PASS run, every run with the stop off, edge_task's result.txt (EDGE, FIRST_FAIL, status), edge38's
    EDGE / FIRST_FAIL / negctl / flip. Changed, failing runs only: run.log / .log loses what follows the stop; benchres,
    rows.tsv columns 3-4 (k/n, cycles, latsum over the batches run), sweep rows' counts and wall_s, edge.txt sim_wall_s.
  - Comparers: gs_task.sh and dg_task.sh see no difference against today's references (full runs). References made AFTER
    landing from edge tasks hold stopped FAIL runs: compare those with the stop on (byte-identical by construction) or as
    a prefix (README section 4). mkref.py / mkref_dyn.py should record which kind a reference is.
  - Evidence (research/data/speed/search/earlystop/README.md): ours (npnr_a18 8eb763d9512916cd; edge_task.sh's judge
    path) on quadrec s4 x8 d6 (PASS) / d7 / d8 (HANG),
    fold64 s1 x4 d5 and digitsum s4 x2 d3 (FIRST_FAIL rungs; d3 stops on runs that disagree) / d2 (PASS): same verdict
    word, stopped log = a byte prefix of the full run's, PASS runs byte-identical, today's tree == the full arm; run CPU
    quadrec d7 0.35 s vs > 1794 s (killed; vvp never finished it), fold64 d5 0.58 vs 36.6 s, digitsum d3 0.19 vs 1.48 s.
    Dynamatic: 3 edge38 searches (crcu8 / xbingcd / lfsrfind) SAME (EDGE, FIRST_FAIL, negctl, flip), 0 / 5.3 / 12.6 % of
    simulated time saved; image_resize arrays SAME. gs_task.sh from the patched tree vs digitsum's vvp reference: SAME 9/9.
    Negative controls both sides: a defective stop table -> GENSIM-FAILED; guard removed -> FAIL; real table -> identical.
  - Found on the way, NOT fixed (memo key): bench_gate.sh's verdict code crashes on mism_st=X ("ValueError: invalid literal
    for int() with base 16: 'X'"; 186 recorded farm runs); with the stop, 21 of them give a FAIL line instead (a crash
    and a FAIL are both "not PASS" to edge_task's pass()).
  - NOT shown: a farm run; edge_task.sh end to end with the stop (only its judge path); the stop's memexp / FILL / MEMCHK /
    mism bit 2 / x-sig / RAMB18 and Dynamatic COLLISION / echo branches on a real run (code reading + the verdict guard).

## RE-CUT (2026-12-22 ~17:0x UTC, helper chaincut; CHAIN_recut.md, chaincut/): the chain applies again at HEAD
After gs_task.sh / dg_task.sh v2 (580cd40472) the held chain stopped applying (gensim_switch on dg_task.sh, gen_vcd on
gen/README.md). Re-cut at 58f809b309 and re-checked at ce1dacd0f9; applies in order at this commit (checked by the research
agent in a scratch worktree). Order and md5 (first 8):
- switch/gensim_switch.patch 5b2ed403
- switch/repin/repin.patch 2c83a8b4
- gen_vcd.patch b83abb30
- gen_annot/gen_annot.patch 9b76eebf
- gen_annot/gen_annot_repin.patch 600a3245
- earlystop/earlystop.patch 53f6e7c4
- The actual changes differ only in gensim_switch.patch:
  - gs_task.sh: the GS_LADDER=1 refusal now sits after v2's reference check.
  - dg_task.sh: v2's lines are kept. A failed vvp reference-image build no longer stops at once with NO-CHECK: the
    failed fresh-vvp runs count as TOOL-FAILED. The held line would have hidden a DIFFERS, which v2 ranks above
    TOOL-FAILED.
- repin / gen_vcd / earlystop: the same +/- lines, with new context. gen_annot / gen_annot_repin: byte-identical.
  earlystop_dg_task_v2.patch is superseded (removed).
- Combined re-pin: unchanged since eb80b68bc0. At landing, earlystop's values stand: PIN38_DYN38 b2786ad7...,
  PIN38_GLS 57c2c91a..., PIN38_GEN ec32884a1133f3f5, PIN38_NEXTPNR 6e5d224472232d5d.
- Re-run on the re-cut tree, matching the recorded outcomes:
  - syntax: 55 sh, 13 py;
  - negctl_dg (17) and negctl_v2 (38 / 38), byte-identical summaries;
  - gen_annot's 30 injected defects;
  - earlystop's wrong-table controls;
  - end to end: dg_task lfsrfind s1 x2 SAME (nextpnr 6e5d224472232d5d) and gs_task mul_example s1 x2 SAME
    (8eb763d9512916cd).
- Not shown: a farm run; pin38_commit / pin38_show (need a commit); the re-pinned Dynamatic bodies' resume path,
  checked by syntax and line identity only.
