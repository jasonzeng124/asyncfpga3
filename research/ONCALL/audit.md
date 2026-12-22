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
