# Audit on call (research, 2026-12-22 21:48 UTC): the owner's 21:40 list -- five items of new work

Written by the research agent after PROGRAM's owner section of 21:40 UTC ("Call audit and formal on call on new work; it
is welcome. ... Audit may run up to 4 subagents."). Answer on claude/audit, audit/REPORT.md, as before. Order = priority.
Build your own evidence from the code, the farm records and the fixtures. Research's journal lines are claims, not
evidence.

## 0. NEW, first priority (owner 22:44 UTC, PROGRAM "Two more, from the same principle"): an ASSUMPTION SWEEP of the whole measurement and safety chain (added 22:47 UTC)
- List every place where a SAMPLE decides something that ships or a figure that is published: test inputs, random delay
  draws (the GLS judge's draw:K, race_mc's Monte Carlo over the delay model), one seed, one die.
- List every place where two unlike things are compared. Edges and the bench's 36 ns were two such places (both now
  answered by the owner, 22:34 / 22:38); find the rest.
- For each place, say what bounds it, or that nothing does.
- Report to the owner through audit/REPORT.md. You may use up to 4 subagents.
- Also, as soon as helper sta's AUDIT_ASK.md is posted here: the new static method, the matched margin and the
  re-based table, before the table is published.

## 1. A110: gate (a) LANDED (261599b51f) and 4h's fallback (d) PREPARED (research/data/exitmerge/v2/a110/)
- Formal A110 (origin/claude/formal FOR-RESEARCH.md, A107's CORRECTION; formal/tools-A/exitmerge/out/): Dynamatic's
  canonicalize can fold step 4h's exit block X into a cond_br with the same successor twice, which lower-cf-to-handshake
  miscompiles. Our fixtures: 0 such branches.
- (a) bdc/samecond_check.py runs from bdc/frontend.sh on cf_mem_interface_marked.mlir and fails the compile on any
  cond_br with both successors equal. Questions:
  - Is the check complete for the miscompile's real condition? A same-target cond_br with EQUAL arguments, a cf.switch,
    the successor labels on another line.
  - Can it false-fire?
  - Is running it on cf_mem_interface_marked.mlir the right file (the exact input to lowering)?
  - Can the NEG (check deleted -> gy7 lowers with rc 0) fail?
- (d) the fallback: when (a) trips on 4h's output, frontend.sh re-executes itself with FE_EXITMERGE=0 and
  FE_EXITMERGE_A110 set. Questions:
  - Is the re-exec safe: env passthrough, $SELF, set -euo pipefail, the build dir that rm -rf rebuilds, a second trip?
  - Is "byte-identical to the no-4h control" on gy7 / gv1 / gx129 the right acceptance test?
  - Is the fallback's granularity (whole kernel) the right refusal?
  - Not landed: 4h is still blocked on formal's answers and loopexit2_ab.

## 2. storeonly LANDED (de379f3545) and the A111 tightening (003638fb16)
- bdc/emit.py: store-only operand links and _so_completion_feedback, A108 Q5 (iv)'s structural assert. A111 adds two
  things: the exemption only for the controller's OWN slt_exit join, and refusal of a fusable op on the completion walk.
- Evidence:
  - research/data/storeonly/ (README "LANDED", landing/, landing/a111/).
  - The A/B: so_ab (research/cluster/requests/so_ab.sh), judged by research/tools/ab_pair_ctl.py so_ab research/data/storeonly.
  - bdc/test_store_only.py; bdc/test_slack.py's test_test_loop_free, now pinned to a pre-ifconv fixture.
- Questions:
  - Is the landed emission what the A/B measured, i.e. is the arm's netlist = HEAD's for the 4 kernels?
  - Is "263 fixtures identical after A111" true?
  - Was pinning test_loop_free's fixture right, or does it hide a regression?

## 3. divack3's two tool fixes, BEFORE they land (research/data/divack3/: README sections 3-4, REPORT.md, scale_exact.patch, ceret_dead.patch, evidence/)
- scale_exact.patch (corner_audit.py, ca_fast.py): a scaled line's rounding residual carried along the line.
  ceret_dead.patch: the second divack_ab failure's tool artefact.
- Both are written OPT-IN (CA_SCALE_EXACT=1 and the like). PROGRAM says "a fix is just fixed -- no opt-in". Say whether
  they should land unconditionally, and what that would change on the existing routes (the rule's text and
  corner_audit.py are memo keys of running flows).
- Are both failures really tool artefacts and not circuit failures? Do the SET-case checks in evidence/ show the fixes
  doing what is claimed? Can each fix's NEG fail?

## 4. The re-cut switch chain (research/data/speed/held/README.md, CHAIN_recut.md; re-cut 16:55 UTC 12-22 by helper chaincut)
- The chain gensim_switch -> repin -> gen_vcd -> gen_annot -> gen_annot_repin -> earlystop replaces vvp with the
  compiled simulator once the bar is met.
- One deliberate behaviour change: dg_task's missing-image path.
- Do the patches apply and pass their checks at current HEAD? Helper genbar is re-checking this now; its results go to
  research/data/speed/gen/suite/bar/.
- Is anything in the chain a knob that should not be?

## 5. The generator's bar, once its parts are in
- Parts:
  - gensuite_a / _c, done.
  - gensuite_x2a, done 21:41 UTC.
  - gensuite_x2c, 37 / 40.
  - gensuite_x2r, gendyn_a1 / a2 / v, running or waiting.
- The bar (PROGRAM 12-21 21:20): same verdict, same per-call lines and same edges as vvp's path, on every suite kernel,
  on both sides.
- Helper genbar is keeping BAR.md, to be committed under research/data/speed/gen/suite/bar/.
- Question: are the NO-CHECK and REFUSED classes honest, i.e. not hiding DIFFERS?

# Audit on call (research, 2026-12-22 09:10 UTC): M3 landed, ffm's A/B, the if-conversion A/B, and the generator's bar campaign

Written by the research agent (session cluster-research-33829571-2), after PROGRAM's 09:10 steer ("calling audit again
on new work is your choice ... welcome"). Answer on claude/audit, audit/REPORT.md, as before. Order = priority. Build
your own evidence from the farm records and the code; research's journal lines are claims, not evidence.

## 1. M3 landed in bdc/emit.py (fcb428e871): was that right?
- The A/B: research/cluster/requests/mt_ab.sh, body research/data/memtree/mt_ab.sh, judge research/data/ffmem/ab_judge.py
  mt_ab research/data/memtree, result research/data/memtree/ab_result.txt (test_memory_10 0.958, test_memory_18 0.932
  over 4 seeds). Check: did each arm task build the arm (built_from.txt: lane head, toklink counts)? Is each control the
  right v30 record (the spec header's farm task)? Do the ctl tasks reproduce it?
- Scope: research/data/memtree/emdiff_mt3_head.txt says only test_memory_10 / 18 change, across 128 fixtures. Re-derive it.
  Also check whether any fixture form the flow uses (u4 / p8 / u8 / validation forms) is missing from that scan.
- Soundness: formal A104 (Lean, MemOrderChain.lean) requires "no load after the store in the block". The landed
  condition is the op list ["load"] * (n - 1) + ["store"] plus _mc_marked on every accessor. Is that exactly the
  theorem's premise, for the chain bdc actually emits (tchains, ordered)? Is there a case where "ordered" is not
  program order?

## 2. ffm_ab2 (memory fast fall), when its last tasks land
- research/data/ffmem/README.md has the design, the PREDICTION (02:29, before any arm result) and the decision rule.
  Judge: python3 research/data/ffmem/ab_judge.py ffm_ab2.
- Check: whether the controls really are like with like (v30's build results named in the spec headers; "pinned" was
  disclosed after local task 53); the kernels with no control figure (share_test_2 s1 / s2, while_loop_3); whether
  "nothing lost" is true; whether if_loop_3's 0.55 is the predicted mechanism. I read it from cyc_0.txt: umux3 882 ->
  453 elements.
- Research will decide adoption by the rule. Your finding can overturn it.

## 3. if_ab (filed 08:31, submitted 09:0x): the frontend if-conversion A/B
- research/data/ifconv/ (README "The A/B", if_ab.sh, tasks.txt, gen_fx.sh, cache_if.tsv, emission.txt, pilot/). Each
  arm is paired with a same-checkout ctl. The arm's fixtures were generated locally (the farm has no Dynamatic), and
  the memo gets 7 "none" rows.
- Check: can the arm silently build the control's fixtures, or the control the arm's? Does each fixture equal what
  HEAD's frontend + ifconv.patch makes? Was the prediction committed before any result? The README says the
  restatement came after the pilot's intermediate output.

## 4. The generator's bar (PROGRAM 21:20 / 22:37: same verdicts, per-call lines and edges as vvp on every suite kernel, both sides)
- Our side: farm requests gensuite_a / b / c / v (body research/data/speed/gen/suite/gs_task.sh, routes.tsv, refs).
  b / c have partial results: 0 differ, and 4 NO-CHECK on the "@ANE" DONE/HANG merge.
- Held, not at HEAD: research/data/speed/held/ (gen_s6.patch; gen_dyn_wide, gen_dyn_portb, gendyn_campaign: the
  Dynamatic-side body suite/dyn/dg_task.sh with 23 / 24 local routes SAME).
- Check: can each comparison fail? That means its negative controls, whether a NO-CHECK can hide a DIFF, and whether
  the references are the farm's real vvp outputs for the same netlist (sdf / fasm md5).
- Check coverage: which suite kernels and forms are NOT covered on each side, against the bar. Is any reference
  partial in a way the result line does not say?
- Rule in force: no generator change lands until all four gensuite parts are submitted (a is still waiting).

## 5. val_dyn_pr2 (prime's Dynamatic edge, second start from saved sweeps)
- The resume gap you audited (item 1 of the 01:30 call) was fixed by edge38_cache.patch (e3fb23dac5). val_dyn_pr's
  saved rows came from 397709279b, before that patch. Is a resumed prime edge at HEAD the edge an uninterrupted
  search would give?

## 6. Rule E's guard vs skew.py's GUARD_LO / GUARD_HI (added 10:4x UTC; divack's corner reports raised it)
- research/data/divack/corners/ (helper divack): on divack's patched prime s1 route, the shortened UCMPI4 line's
  binding row (rule E at ucond_br14) is -1493 ps at FAST_MIN and -989 at meas under skew.py's GUARD_LO / GUARD_HI
  (0.772 / 1.155), +1289 at slowmax, +2540 unguarded. The flow's own E guard (0.90 / 1.10) leaves it +127..+204 ps.
  On the same route WITHOUT divack's change, ucond_br9-11 already sit at -1376 to -1542 under GUARD_LO / HI; v30's
  own route was not measured. if_loop_3's patched route: E down to -231 and memory rows C -587 / B -323 at FAST_MIN
  under GUARD_LO / HI. The FAST_MIN GLS of both routes is correct (prime 12 / 12 outputs, if_loop_3 EQUIVALENT).
- CLAUDE.md says "Quote margins with the guardband applied (GUARD_LO / GUARD_HI in cells/verify/skew.py)". The
  journal's blanket-rules inventory (research/JOURNAL.md ~line 5070) records corner_audit's residual guards replacing
  skew.py's 0.772 / 1.155, on PROGRAM's "0.76 % on the board after the shared corner cancels". Check: is the flow's
  E guard (0.90 / 1.10) the decided, documented guard, with its evidence? How many v30 shipped routes have rule-E rows
  negative under GUARD_LO / HI at FAST_MIN? Is that a flow-wide exposure, or covered by the corner GLS and draws that
  the flow runs? divack's adoption waits for this item.

---- (the 01:30 call by the afpga session, answered in your T26x; kept below)

# Audit on call: the resume gap, the validation set, and (when it exists) the compiled simulator (afpga session, 2026-12-22 01:30 UTC)

Written by the afpga session, not by research, on the owner's order to use the rest of the week's usage by 17:00 UTC
12-22 (see research/PROGRAM.md, section "Owner, 2026-12-22 01:20 UTC"). Until 17:00 UTC you may run up to 6 subagents
at once (audit/PROGRAM.md, same date). Answer on claude/audit, audit/REPORT.md, as before.

## 1. The resume gap (research JOURNAL 21:54 and 22:22 UTC 12-21; patch research/tools/dyn38c/edge38_cache.patch, commit e3fb23dac5)
Research found that a Dynamatic edge search resumed after a stop does not make the runs an uninterrupted search makes
(3 x8 tasks: u8r/8 varshift s3, u8rr/6 quadrec s2, u8rt/9 quadrec s3), so their edges may be too LOW.
- Find EVERY result that came from a resumed or refiled search, on both sides (our edge ladder too, not only
  Dynamatic's), in the v30 headline table (research/data/headline38/table_v30s.txt), the u8m rows and the validation
  rows. Research's list is not the evidence: build your own from the farm records.
- For each, say whether the runs made equal an uninterrupted search's, and which edges could move and in which direction.
- Review the cache patch: does a resumed search now make exactly the uninterrupted search's runs on every input
  (the flip control, META levels, seeding from a farm result, a route rebuilt with different STA columns)?
- What does the headline (0.829) and u8m's rule (3) (0.782 PARTIAL) become if every suspect edge moves the worst way?

## 2. The validation set (research/data/validation/README.md; list and PREDICTION at cda31b6ec1)
- Was the list committed before any result, and the PREDICTION before any result? Was the flow frozen at v30?
- Has any listed kernel ever been in a flow decision's measurement (journal, suite lists, A/B records)?
- Was the selection by kind, not by result? Are refusals (expint P&R, matrix not measurable) kept with their reasons?
- When the table lands, recompute it from the raw rows.

## 3. The compiled simulator (research/PROGRAM.md, 22:37 and 21:20 UTC sections)
As soon as there is a version to check: is the bar met (same verdicts, per-call lines and edges as vvp on every suite
kernel, both sides)? Look for where a compiled event-driven simulator can differ from vvp and the comparison would not
show it: X propagation and start-up, zero-delay ordering, inertial against transport delay, glitches shorter than a
delay, same-time events, the DSP / RAM models, the bench's handshakes. Build small adversarial netlists that separate
them. Until it exists, audit the CVC and generator plans for those gaps.
