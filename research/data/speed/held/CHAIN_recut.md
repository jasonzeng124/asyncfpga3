# The held switch chain, re-cut at origin/claude/research 58f809b309 (helper chaincut, 2026-12-22)

Base: origin/claude/research's head at the start, **58f809b309** (tree c9451d21). The local branch head 95c9c952ed (+ JOURNAL /
LOCK only) gives the same patches (checked: they apply there too). Cause: 580cd40472 (gs_task.sh v2 + dg_task.sh v2 +
README sections) and 91df5da8b9 (dynroute: route_id.sh in vdynr.sh / job_dyn.sh) touched files the chain edits.
Method: each held patch applied in order with `git apply --3way --index` in a private worktree, conflicts resolved by hand,
then each re-cut = `git diff` between consecutive trees (same index style as the held patch: --full-index for
gensim_switch / gen_annot / gen_annot_repin, short for the others). Nothing committed or filed.

## Order, checksums, trees
Apply each with `git apply --index` at the repo root, in this order (each fails without its predecessors, as before).
| # | repo path | re-cut md5 | held md5 | re-cut sha256 (16) | files | tree after it (at 58f809b309) |
|---|---|---|---|---|---|---|
| 1 | research/data/speed/held/switch/gensim_switch.patch | 5b2ed403 | 6e9f072a | ff3dfec5f4699a43 | 15 | a19ec01ad7996849c8e16052a55bbc00820c0d18 |
| 2 | research/data/speed/held/switch/repin/repin.patch | 2c83a8b4 | c69ab49f | 114f534794140cc4 | 11 | 480da1a448baa8ab7ab8c8efa3da21e322268988 |
| 3 | research/data/speed/held/gen_vcd.patch | b83abb30 | e8ee4e5b | 32b6e1839db6f505 | 119 | f05a97ae697228445c279c44c3f10c7d95ccfaf1 |
| 4 | research/data/speed/held/gen_annot/gen_annot.patch | 9b76eebf (= held) | 9b76eebf | 8707ce0b21062bd4 | 30 | 45c4a949c969591d94e07ad41ed21a9c6227fdd9 |
| 5 | research/data/speed/held/gen_annot/gen_annot_repin.patch | 600a3245 (= held) | 600a3245 | e1c65dd8b373b6cb | 1 | 71a595290c1fe2909f9dcc1d12db411ea6128b76 |
| 6 | research/data/speed/held/earlystop/earlystop.patch | 53f6e7c4 | ceff1e7c | c4eaeeebfa3a2cfd | 10 | **6d8281f6088065fb00019fefc33d20865e4c4925** |
- Full md5 / sha256: `md5sum` / `sha256sum` of keep/*.patch (apply_check.txt has the trees). At 95c9c952ed the trees are
  94b9a0d0, 7ae7848f, 07b41b0b, 53cb72ab, 2281a5f6, **23cc54917a4352703f96f4b7e3a498cd5958ae9e** (final).
- earlystop_dg_task_v2.patch is superseded: its one line (DYN38_STOP=0 on dg_task's edge38 call, with its comment) is now
  earlystop.patch's dg_task.sh hunk, byte for byte (checked against HEAD's dg_task.sh + that patch).
- switch/patches.sha256 (gensim_switch line) and switch/repin/repin.sha256 must be replaced with keep/'s copies. held/README.md
  quotes the old md5s (gen_vcd e8ee4e5b, earlystop ceff1e7c, gensim_switch sha256 40d1ee79): update at landing. gen_vcd.patch's
  own evidence text still says it was checked against gensim_switch md5 6e9f072a (a historical record; left as is).

## Combined re-pin (research/tools/dyn38c/pin38.sh after the whole chain = earlystop's values, unchanged)
Recomputed for the re-cut trees with each patch's own procedure (pin38_ok / pin38_gen on the tree; earlystop's
scripts/pinvals_wt.py on the working files): every stage's values are the held ones, because no pin input moved between the
held chain's base eb80b68bc0 and 58f809b309 (research/tools/dyn38, cells/gls, the generator's 7 files + gensim.sh +
annot_gate.py are blob/tree-identical stage by stage; only dyn38c gained route_id.sh, which is not a pin input).
- after repin (N2): PIN38_DYN38 2744ccba93..., PIN38_GLS 57c2c91a99..., PIN38_GEN c30c6bdca5ebe829, tag g47e4e62e (as held)
- after gen_annot_repin (N5): PIN38_DYN38 60592854c5..., PIN38_GEN 35dfb3e139c80512, tag gdb6ba9fb (as held)
- **ONE combined re-pin, the values that must stand at landing (after earlystop, N6):**
  PIN38_DYN38=b2786ad715ffbebdc71920098851a8f302e3764d  PIN38_GLS=57c2c91a99d3f5a46f7b4cfb76dcba3710b39343
  PIN38_GEN=ec32884a1133f3f5  PIN38_NEXTPNR=6e5d224472232d5d  PIN38_TAG=g481dfbbf
  (PIN38_FILES = the 7 generator files + eventgraph/gensim.sh + gen/annot_gate.py, as gen_annot_repin sets it.)
  If the six land as separate commits in one quiet window, pin38_commit finds the earlystop commit (the only one where all
  three hold); `pin38_show` at landing must print it. If anything else touching dyn38 / cells/gls / those files lands first,
  recompute (pinvals_wt.py or pin38_show).
- Memo-key subtrees after the chain: research/tools/eventgraph 0395071571, cells/gls 57c2c91a99 (untouched),
  research/tools/dyn38 b2786ad715, research/tools/suite c270d8499c, research/tools/ouredge aec744ca0e, research/tools/corner
  672f40818d: all IDENTICAL to the held chain's final tree (at eb80b68bc0). research/data/speed/gen (b5f704c3 vs 28699d17)
  and research/tools/dyn38c (4b26a48b vs 8b015687) differ only by HEAD's own commits (v2 files / README, route_id.sh).
  corner_audit.py and the rule text: untouched.

## What changed, re-cut vs held (keep/recut_vs_held.txt has the line diffs)
1. gensim_switch.patch -- the only patch whose CHANGES differ (2 files; the other 13 files' results are blob-identical to the
   held chain's):
   - suite/gs_task.sh: v2 moved `LAD=${GS_LADDER:-0}` above fin(); the switch's GS_LADDER=1 refusal now sits right after
     v2's `[ -s "$REF" ]` line, without re-adding LAD. Kept: v2's rows-only-reference check and every other v2 line. The
     refusal is still needed under v2 (its fresh-vvp runs are margin_gate.sh -> bench_gate.sh, i.e. the generator after the
     switch); its comment now says so ("every judged run, and ship's TBATCH"); the reason string is unchanged.
   - suite/dyn/dg_task.sh: hunk 1 (no gensim_flow_dyn.patch on a switched tree) applied unchanged. Hunk 2 (compile the vvp
     reference image run_baked.vvp, since gls38.sh no longer builds it) kept, placed between v2's PER line (with v2's GREF
     period) and v2's counter line (VVD/VVR/VVT/VVF kept). ONE semantic change: an image that is not built no longer does
     `fin NO-CHECK` on the spot; it writes a note and lets its fresh vvp runs fail, which v2 counts as TOOL-FAILED (cmprun
     rc 3). Reason: v2's status order is DIFFERS > FAILED > TOOL-FAILED > NO-CHECK and the rows / edge are compared BEFORE
     step 5, so an early NO-CHECK would hide a DIFFERS or FAILED; and v2's stub harness (cmpstep_dg.sh) has no image, so the
     held line turns every control into NO-CHECK (evidence/dg_heldhunk_contrast.txt). The check is not dropped: a missing
     image still can never give SAME.
2. repin.patch: the same +/- lines; only @@ offsets / index ids moved (job_dyn.sh +4 lines from dynroute). vdynr.sh and
   job_dyn.sh merged 3-way with 91df5da8b9: repin's hunks (pin tag in NAME / state dir, header, results line) and dynroute's
   (route_id.sh identity in the saver, raw-md5 fallback) are both present, each with its own +/- lines unchanged
   (evidence/repin_merge_check.txt).
3. gen_vcd.patch: the same +/- lines; the gen/README.md hunk now appends "## Stage 7" after HEAD's new last section
   ("gs_task.sh v2 and gensuite_x2", 580cd40472), both kept (the same resolution as v2 of this patch after gen_x7).
4-5. gen_annot.patch, gen_annot_repin.patch: byte-identical to the held files.
6. earlystop.patch: the same +/- lines; the dg_task.sh hunk is cut against v2 (+ the re-cut switch): @@ 300 and v2's
   context lines (GREF / GFL) instead of v1's.

## Checks (private worktree $SHARED/helpers/chaincut/wt; outputs in keep/evidence/, scripts in ../scripts/)
- Apply (apply_check.txt): `git apply --check` then apply, each patch in order, on a scratch index at 58f809b309, at
  95c9c952ed and at ce1dacd0f9 (origin's head at 16:52Z, 4 commits later; none touches a chain file); and with
  `git apply --index` in the worktree at 58f809b309: every step OK, trees as in the table. The HELD patches fail at
  58f809b309 (gensim_switch on dg_task.sh and gs_task.sh, gen_vcd on gen/README.md; the rest on their predecessors).
- Syntax (syntax_check.txt): bash -n on all 55 touched .sh, python3 -m py_compile on all 13 touched .py: 0 failures.
  edge38_cache_gensim.patch applied to the final edge38.sh still gives its recorded sha256 2a4ecd83...
- dg_task.sh v2 controls (negctl_dg/, the patch's own suite/dyn/v2/negctl_dg.sh with this helper's work dir, through
  cmpstep_dg.sh on the RE-CUT dg_task.sh; the harness cuts from `erc=$?` to the end, so it runs the switch's re-cut
  reference-image block): summary.tsv BYTE-IDENTICAL to the recorded suite/dyn/v2/negctl_dg/summary.tsv (16 controls +
  the documented limit, v1 and v2 columns). The same harness with the HELD hunk (dg_heldhunk_contrast.txt): clean,
  srow (a row differs), vvp_fail, gen_crash all -> NO-CHECK "vvp-reference-image-not-built"; re-cut: SAME / DIFFERS /
  TOOL-FAILED / FAILED as v2 records.
- gs_task.sh v2 controls (negctl_gs/, suite/x2/tools/negctl_v2.sh through cmpstep_v2.sh on the re-cut gs_task.sh, which
  also cuts the verdict code from the chain's bench_gate.sh, earlystop's): summary.tsv BYTE-IDENTICAL to the recorded
  suite/x2/evidence/negctl_v2/summary.tsv, 38/38 as-expected.
- gs GS_LADDER=1 refusal (gs_ladder_refusal.txt; stub spec/ref, OE_CORNER=slow as the marker of the next check): re-cut
  gs_task.sh -> NO-CHECK reason=GS_LADDER=1-needs-a-vvp-bench_gate.sh(...); HEAD's v2 on the same switched tree -> passes
  it (reason=corner-slow...); GS_LADDER=0 unaffected in both.
- gen_annot's 30 injected defects (annot_negfinal_recut.txt: its scripts/negfinal.sh with the re-cut tree's annot_gate.py on
  copies of the helper's 30 control dirs, /tmp/bot/tmp/gen_annot): all 30 blocks identical to annot/evidence/negctl.txt
  (generator gate FAIL 30/30; the stored iverilog gate lines FAIL 10 / PASS 20).
- earlystop's wrong-stop-table controls, binaries rebuilt by the re-cut tree's gensim.sh on copies of the helper's dirs:
  Dynamatic xbingcd s1 x2 8035 m0 (es_neg_dyn_xbingcd_8035.out): N1 "VERDICT GENSIM-FAILED stop rule" (judge38 rc 2),
  N1b VERDICT FAIL, N2 PASS 13/13 with the log == the recorded run's (build-dir path normalised; same binary key
  ad643b5f5ea688e4_353a6a762e2c). Ours quadrec s4 x8 d6 META 0 (es_neg_ours_quadrec_d6.out): N1 "GENSIM-FAILED stop rule"
  rc 3, N1b "FAIL 1/10 cycles 22", N2 "PASS 10/10 cycles 512" with run.log == the recorded one (tree path normalised).
  Same outcomes as results/dyn/neg_dyn_xbingcd_8035.out and results/ours/quadrec_s4/neg_d6.out.
- pin38 (pin_checks.txt): each stage's pin38.sh (N2, N5, N6) accepts its own tree only and refuses 8acc13adfc, 58f809b309
  and the other stages; on N6, PIN38_GEN off by one digit / PIN38_GLS = 8acc13adfc's / PIN38_DYN38 = N5's -> REFUSED.
  The final pin also holds on the chain at ce1dacd0f9.
- repin's merged files (repin_merge_check.txt): vdynr.sh, job_dyn.sh carry repin's +/- lines and dynroute's +/- lines
  each unchanged.
- End to end, Dynamatic (e2e/dg_a136*): dg_task.sh v2 part a 136 = lfsrfind s1 x2 (ref dynedge38_v20s_c/5, 8acc13adfc's vvp
  pipeline) at the re-cut final tree 6d8281f6, Dynamatic nextpnr 6e5d224472232d5d (toolchain.sh OK), JOBS=1: status=SAME
  rows 30/30 rowset same, edge same, flip same, fresh vvp 2/2 identical (image compiled by the switch's block: note
  present), trace IDENTICAL over 8064 nets; gls provenance carries gen_annot's GENANNOT DONE line (0 refused); no stop38.txt
  (DYN38_STOP=0). 266 s wall. Same verdicts as the switch helper's dg_a136 at the held switch tree.
- End to end, ours (e2e/gs_mul1*): gs_task.sh v2, mul_example s1 x2 (RAMB18 port B + DSP48E1), file reference
  ref2/mul_example_s1_x2.ref, npnr_a18 nextpnr 8eb763d9512916cd (toolchain.sh OK), GS_J=2: status=SAME runs 5/5 (FIRST_FAIL
  ke1 a MEMORY-wrong FAIL run, full: gs_task never sets GATE_STOP_FIRST), edge same, traces 2/2 IDENTICAL; generator
  gen_md5 aadbb125 (the chain's: gen_vcd + earlystop sources). 1074 s wall. Same as gsx's x2t_mul1 (SAME 5/5, traces 2/2)
  with HEAD's generator 195dfdd5.

## NOT shown
- No farm run; no commit, so pin38_commit / pin38_show (they walk commits) and the repin bodies that check out the pin commit
  (vdyn.sh, vdynr.sh resume, dynedge38_u8*/u4b, job_dyn.sh) were NOT run on the re-cut chain; vdynr.sh / job_dyn.sh's merge
  is checked by bash -n and the +/- line identity only.
- Controls NOT re-run because every file they exercise is blob-identical to the held chain's at the same stage: the switch's
  refusal stubs / draws / edge ladder / vbuild / sweep38 checks, repin's 6 farm routes and its stale-state guard, gen_vcd's
  7 routes and its negatives, gen_annot's 14 routes. Their recorded outcomes carry over only by that identity.
- One route per side end to end (both seed 1, both x2); the dg_task / gs_task status code under the switch is shown on
  real runs only on SAME paths (the TOOL-FAILED fall-through for a missing vvp image ran in the stub harness only).
- The v2 header comment of dg_task.sh still says gls38.sh builds run_baked.vvp (as v1's did under the held switch); not
  changed, documentation only.
