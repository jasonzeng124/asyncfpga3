# Flow v15 (FILED 2026-11-30 17:53 UTC: research/cluster/requests/suite13t_s5a_v15_1a..4b, the eight staged parts byte for byte)

**Filed** after the local m50 test passed on a memory kernel: dot2 s1 under the staged v15_1a (local_part.sh v15m50) shipped
it 12 rule-CLEAN (P 26416 ps), and its four m50 draws (K 10101-10104, the RAM / FF strata drawn: 0/2/0, 1/3/1, 3/0/3,
2/1/2) each PASS 8 / 8 with arrays checked, EQUIVALENT, no pulse under 1 ns (narrowest 4931 ps); straight s1 had passed
earlier with v14's route to the byte. Control: flow v14's same (kernel, seed). The prediction is in each part's header.
Flow code under the parts' paths stays frozen on claude/research until all eight parts are submitted (each checks out
the head when the runner submits it).

**2026-11-30 17:23 UTC: CA_PAD_STALL_PS=10 added** (the rule-E pad runaway fix, research/data/padstall/; each task applies
corner_audit_padstall.patch in its own checkout, beside gls_rule_portb.patch; the two apply together and each reverses
cleanly, checked in a scratch worktree, and the per-task block is idempotent). Its farm A/B (suite13t_s5a_v14ps, 29 of 52
tasks in at this time): 29 of 29 PASS rule-clean; the runaway routes fall (sqrtsub s2 34312 -> 17602, s4 36328 -> 18665,
if_loop_2 s3 37189 -> 21024, if_loop_1 s3 -12.6 %); routes whose audits never stalled rebuild v14's to the ps; two moved
the other way (sqrtsub s1 +13.0 %, fill s4 +14.2 %: a stall short of a runaway, then another line). P geomean -11.1 % over
16 pairs, call latency -4.2 % over 29 (pair_cmp.py --clean against every v14 part and resume). It fixes a defect that
padded lines to 32-72 elements on ~8 % of v14's routes, so it goes in now rather than in a later flow.

**2026-11-30 13:2x UTC, the definition that will be filed** (staged/ rewritten from flow v14's eight parts): flow v14 +
the store token (=2 + TOKLINK; farm A/B v14st2: geomean -13.2 % over 37 pairs) + the second RAM port (FIFO=3 + 2PORT +
OPLINK=2 + TOKLINK_DEPTH=2; farm A/B v14tp running, items 56 / 57 on silicon at 1.81-2.07x) + DRAW_MODEL=m50.
- Each part's body is v14's, except: the export line (the six knobs, m50), the task label, state_v15, time 720, 32G.
- Left out: the fusion cap 8 (A/B: no gain), the chain band (previews: no gain), the RAM-band rule (spends margin, no
  A/B). (CA_PAD_STALL_PS was left out here at 13:2x; added since, above.)
- Filed when no v14 part or resume is left to submit, after gls_rule_portb.patch (and corner_audit_padstall.patch) are
  committed.
- Before that, the m50 draw path through suite_one.sh is being run once end to end (local v15m50 straight / dot2).

## The earlier plan (2026-11-29): flow v14 + the delay chains sized and drawn at the rest's band

`staged/` holds eight farm parts made from flow v14's (as amended: AUTO_PNR_RETRY=1) with three changes: the sizing rule
puts the chains 0.02 below the rest at every corner (CA_CHAIN_BAND_REL=0.02, AUTO_RULE_CORNERS="0.21 0.32"), the draws
put the chains at the rest's band +- 0.02 (DRAW_MODEL=m36s, research/tools/corner/bench_gate_m36s.sh), and their own
state directory ($SHARED/state_v15). **They are filed only if BOARD-QUEUE item 48 says that, within one session, a
kernel sits at the rings' band** (reading (S) of research/JOURNAL.md 2026-11-29 05:36: August's ring / kernel gap was
the two sessions). If item 48 says a kernel moves with the die while the rings' and kernels' bands differ (reading
(C)), the independent chain band the rule and the draws use today is right, and v15 is withdrawn unfiled.
Local preview: research/tools/suite/local_part.sh research/data/v15/staged/suite13t_s5a_v15_1a.sh collatz v15p.

**2026-11-29 evening: item 48 says (S)** (claude/board results/2026-11-29-item48-aug-collatz: the August collatz loop
at 1.0005 x August while the rings sat at 0.9238, and the kernel simulated at the rings' measured band matched the
board within 0.4 %). So the chain band goes into v15. **Plan (not filed yet):** v15 = flow v14 + CA_CHAIN_BAND_REL=0.02
(AUTO_RULE_CORNERS "0.21 0.32") + **DRAW_MODEL=m50** in place of m36s (research/tools/corner/bench_gate_m50.sh: m36s's
chains / rest / CARRY4 / F7 plus item 50's RAMB / FF bands and per-route strata) + whatever the farm A/Bs
suite13t_s5a_v14st2 (store token) and suite13t_s5a_v14fc8 (fusion cap 8) show, + the RAM-band rule (research/data/
ramband: CA_RAM_BAND=m50 + BD_RAM_TCO_SDF=1, whose cells/verify patch goes in only when no v14 part or resume is left
to submit -- the memo keys). Filed when those A/Bs have landed (they queue ahead of v15 on the farm anyway); the staged
files here are rewritten then.

**Previews done (2026-11-29 / 30, flow v14 vs the staged v15_1a, seed 1, local):** collatz 13808 -> 15421 (+11.7 %),
twoloops 13984 -> 14577 (+4.2 %), fold64 25594 -> 24638 (-3.7 %); all PASS 4 / 4. No consistent gain: the chain band
is left out of flow v15 ("Later" in the journal).
