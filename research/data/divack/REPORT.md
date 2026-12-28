# divack helper REPORT

## STATE (04:36 UTC 2026-12-22) -- helper's final state for this job
- done (keep/, see keep/MANIFEST.txt; README.md there is the write-up for research/data/divack/):
  - keep/divack.patch (287 lines; applies at repo 80d38336fd): bdc/compute.py (uhold = one fractured LUT6_2: O5 = joined |
    z_ack = tp[0], O6 = z_ack -> bd_join's ack to the senders) + corner_audit.py (ack_cut(); install_ackcut() wraps
    skew.walk so every LONGEST walk from a link C node -- rule E and A'/A'm -- drops L's ack arcs into
    <unit>.uhold$LUT5 iff every (M) site is such a half, the ack's only outside readers are the two halves, the routed
    JSON puts them in one site, and rule H has a row >= 0 at L; CA_ACKCUT=0 = old).
  - task 1: il3_ackhold.py: new uhold clean WITHOUT RT_UHOLD (66624 states, live); old fails without it; formal's LUT3
    option fails without it on the fast-fall line. bdc/test_compute.py divider cases PASS.
  - task 2: negctl_oldhold.txt (A'm, if_loop_3 old route: refused, row unchanged), negctl_prime_ruleE.txt (rule E, prime
    old route: refused, 157/157 margins identical to CA_ACKCUT=0), poscheck_il3_r1.txt (new route: cut, A'm data 2155 ps;
    hand-edited JSON with the halves in two slices: refused, data 107377 ps).
  - task 3: 162 fixtures: 9 CHANGED (exactly the divider fixtures that emit), 110 SAME, 43 refused by both.
  - task 4 PARTIAL: patched flow if_loop_3 s1 x2 through round 3: mux3 6 links bound by A'm on the ~2 ns path (was 441),
    UDIVSI0 409 by its own rule A. Status / EQUIVALENT / rule / audits / lat_call_sum_ns / corner GLS / draws NOT measured.
  - task 5: README.md PREDICTION (if_loop_3 0.30, prime 0.65 -- set after amscan's round-1 E evidence, before any arm
    result -- others 1.00), divack_ab.sh, tasks.txt (35), request_divack_ab.sh (time= placeholder): PREPARED, NOT FILED,
    not run locally.
- running at 04:37 (die at job end 05:31, /tmp wiped): the flow (PID 1803638, RUNS=/tmp/bot/runs/divack2, from
  wt2=/tmp/bot/runs/divack_wt2 at 0805b05ea3); watcher PID 1900997 copies its sizer rounds and, if it finishes, its OUT dir
  to $WD/flow_out_il3_s1/ (DONE.txt marks completion).
- next (successor): if $WD/flow_out_il3_s1/DONE.txt exists, read out/result.txt (status, EQUIVALENT, rule, draws,
  lat_call_sum_ns, P_slowmax / P_meas) against v30's build figure (farm val_build_s1/17 result.txt). Otherwise rerun:
  git -C /tmp/bot/repo worktree add --detach /tmp/bot/runs/divack_wt2 a1a644eb6f (or HEAD); git apply keep/divack.patch;
  commit bdc/compute.py research/tools/corner_audit.py locally; from it: TASK=17 OUT=/tmp/bot/runs/divack2/out_il3_s1
  RUNS=/tmp/bot/runs/divack2 SHARED=$SHARED TMPDIR=/tmp/bot/tmp/divack bash research/data/validation/vbuild.sh (~1 h+).
  Then: fast-corner GLS of the shipped route (research/tools/corner/p_corner.sh HW if_loop_3 WORK VEC
  B:x:0,c:0,f:0,ff:0,r:0,ch:0; slowmax / meas come from the flow's SUITE_CORNERS) and margins with GUARD_LO / GUARD_HI;
  then prime s1 x2 the same way (its line in research/data/validation/tasks_build.txt): UCMPI4 must leave n46's E row.
- cleanup: $WD/wt and /tmp/bot/runs/divack were removed at 04:37 (worktree pruned); still to remove at the end (wt2 is on /tmp: rm -rf /tmp/bot/runs/divack_wt2
  /tmp/bot/runs/divack /tmp/bot/runs/divack2; git -C /tmp/bot/repo worktree prune). wt and wt2 hold only local commits.

## Coordinator message (received ~04:07 UTC), recorded as asked
amscan: the divider-ack shape appears in exactly two kernels over 235 shipped routes: (1) if_loop_3 n30 -> mux3, rule A'm,
UMUX3; (2) prime n46 -> muli1/subi0/cmpi4 -> the cond_br selects, bound by rule E (not A'm), UCMPI4 (prime s1 round 1:
rule E at cond_br12..15, launch ulink_n46, select 106377 ps vs request 13462 ps; round 1 pads UCMPI4 31 -> 926; shipped
493-525 el, 128-135 ns, 50 % of the period on all 4 seeds). digitdiv / digitsum feed fork7 (links): (M) automatic.
So the cut must apply in rule E's walk too; prime in the emission diff and A/B list (it is in both); prime s1 x2 a
second local check if time allows. Evidence: $SHARED/helpers/amscan/keep/evidence/prime_s1_r1_ruleE_n46.txt,
keep/uack_lines.tsv; prime r1 route: $SHARED/helpers/amscan/bq/sizer/bq_prime_1/r1.
Done for it (04:10): corner_audit.install_ackcut() wraps skew.walk in the worker (after tighten ran, so its H rows
are known): every LONGEST walk from a link C node gets the same ack_cut() -- rule E's select walks and A'/A'm. Local
commit 0805b05ea3 in wt2; keep/divack.patch regenerated (287 lines). Prime PREDICTION changed to 0.65 (0.50-0.95)
before any arm result (after amscan's round-1 evidence).
