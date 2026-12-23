# divack4: divack_recut rebased, with formal A119's checks J, X, R, A in ack_cut() (helper divack4, 2026-12-23)

The harness refuses REPORT.md for helpers, so this README is the report. Times come from `date -u`. Every routed number
comes from helper rulefast's routes_R1: if_loop_3 s1 (il3) and prime s1 (pr), both R1-built with the divider's uhold as
one LUT6_2, at the shipped routes' start sizes, NOT sized by the v34 rule. Toolchain: npnr_a18 8eb763d9512916cd
(toolchain.sh rc 0, results/toolchain_a18.txt). No route was built, sized or simulated here.

## The patches (keep/)
- `divack4_main.patch` (md5 6add8ca17dee3d36e6928cb2633da91f), the landing part. It changes:
  - bdc/compute.py: the divider's uhold as one LUT6_2 (R1's hunk, unchanged).
  - research/tools/corner_audit.py: divack_recut_noknob rebased, plus the checks.
  - research/data/v33/fingerprints.txt: the 4 lines listed under Emission.
  - research/data/signoff/tests/ackcut_checks_test.py: new.

  No knob.
- `divack4_d12.patch` (md5 3b80f9b0f11453b53648ad9a7b567548) goes on top of main as a SEPARATE part. It is formal A119 D12: row Ix's data leg
  takes the cut wherever ack_cut() cut. It changes corner_audit.py (rule_i_cross(cuts=...); gap_triage passes
  ackcut_decisions) and adds research/data/signoff/tests/ix_d12_test.py.
- Where they apply (results/apply_check.txt; git apply into a scratch index, in order): main, then main + D12, apply on
  - claude/research 8cca605118d and 754cda21975 (origin head at 20:2xZ);
  - land341b stacks/n6 (a916bd82) on both bases;
  - land341b stacks/n7 (d255e44a, 14 parts incl. rev2fix P1-P4) on 754cda21975 and 2fa02a000fd.

  NEG: D12 as first written fails on n7 (P2 rewrote the lines after rule_i_cross's docstring). The delivered D12 is
  rebased: its docstring hunk carries 1 line of context, so the one patch applies on n6 and on n7. Its added and
  removed lines are byte-identical to the first version, and the result on n7 equals a hand rebase (cmp).
- The rebase of R1's patch failed only at corner_audit.py:764, where v34's `_OUTS` / `_outs_under` had landed. I kept
  both. The rebase's added and removed lines are byte-identical to R1's patch (37584dd1).
- Fixed in passing (latent fail open in R1's code): the worker read the rule H rows with a dict comprehension over the
  constraints. When tighten prints one H label twice ("H x", "H x #2"), the LAST row won. The worker and D12's
  `_gap_ackdec` now read `_hrows_from_log` (the worst row per label), as install_ackcut already did.
  results/hdup_check.txt runs parse_logs on a log that prints label x at -50 and then at +20: R1's reading gives +20,
  the patched reading gives -50.

## What ack_cut() checks now (research/tools/corner_audit.py, `_ackcut_checks`)
S and H work as before. Then, at the divider u whose uhold$LUT5 the cut enters, each check runs at the run's corner
with the sign-off sides:
- `edges` holds the corner's MAX arcs.
- Must-be-later terms go through T.arc_later / T.shortest_to, which read MIN under install_twin.
- In a one-SDF run both sides read that SDF's arc, with skew's GUARD_LO on the later sums and GUARD_HI on the earlier.

The checks:
- J: walk forward from the joined pin's driver without crossing storage. The only pin of L's D cone it may meet is
  uhold$LUT5's joined pin.
- X: walk forward from uhold$LUT5/O5 without crossing storage. Every capture must be one of L's latch D pins.
  - A capture is an input with an arc into storage, or a pin with no IOPATH on a non-LUT cell (FF D, RAM pin, a CARRY4
    DI without its arcs).
  - A LUT pin with no IOPATH is a pin the LUT ignores: a dead end, as in every walk.
- R: d1 <= d6 + L + d0, where:
  - d1 = LUT5 ack pin -> O5, MAX;
  - d6 = LUT6 same pin -> O6, MIN;
  - L = the shortest walk through storage from O6 to LUT5's joined pin, MIN;
  - d0 = LUT5 joined pin -> O5, MIN.
- A: tighten's rule A row at u must be >= max(0, bound).
  - The row is section A of this run's tighten log: data at MAX, request at MIN. Its data walk starts at the join's C
    node, so it covers joined's rise into O5.
  - bound = max wire (a D-pin driver in u -> L's latch D, MAX) + max latch D -> Q (MAX) - [shortest tail -> L's C node
    (MIN) + min enable arc (MIN) + min G -> Q (MIN)].
  - Every D-pin driver must be one of rule A's peers (site_peers' test), feedback from L's own latches excepted.
    Otherwise there is no cut.

Fail closed: a failing check, a term that cannot be formed, or any exception means no cut, and the reason is printed.
Each decision is printed once per process on stderr (`ACKCUT CUT|REFUSED at <C node>: ...`); it lands in rule()'s
ca_<i>_<corner>.txt. The CA_FAST site memo keys of A' and A'j carry the decisions, because those rows read arcs outside
a memoized walk. Cost: 0.24 s per decision set on il3. A first version that called site_peers took 3.3 s per fork.

## Tests (results/final7/: fresh tree 754cda21975 + n7 + main, then + D12; scripts/final7.sh)
- ackcut_checks_test.py: a synthetic divider; each NEG breaks one check; expected values from hand arithmetic.
  - 16 / 16 on n7 + main and on n7 + main + D12.
  - 3 / 16 with R1's rebased patch without the checks: every NEG except H cuts.
  - It errors on n7 alone (no ack_cut).
  - 8 mutants of the patched code each FAIL their own NEG (mutants.txt): d6 / d0 read at MAX; L on MAX arcs; tail -> C
    at MAX; no data wire; X ignoring no-IOPATH captures; J off; an exception that fails open; every driver taken as a
    peer.
- ix_d12_test.py (D12): ix_onedge_test's RIGHT design plus an ack branch into u's latch; expected values from hand
  arithmetic. BRANCH -6590, CUT +1030 with the note, REFUSED / OTHER -6590. PASS on n7 + main + D12. FAIL, "no cuts
  argument", on n7 + main without D12 and on n7 alone.
- Real-route NEGs (realneg.txt; probe_neg.py on the routes' graphs with their real rule A rows). On il3 slow, il3 fast
  and pr slow, the named check REFUSES each injected defect:
  - R: d1 = 20000 ps;
  - J: joined -> dtap[100]/A5;
  - X: O5 -> another link's latch D;
  - A: rule A row -1.

  The unmodified graphs CUT.
- land34's run_unit.sh (45 tests, including R1's run_constructed.sh cases, ix_onedge_test and cells/verify; a sed copy
  pinned to CPUs 31,95): the exit codes are identical, 45 / 45, across v34.1a's unit_v341a.txt, n7, n7 + main and
  n7 + main + D12. They were also identical on n6 + main and n6 + main + D12 (results/n6_wip/).
- v33_check rc 0 on n7 and on n7 + main (it was also rc 0 on 8cca605118d + main and on n6 + main + D12). NEG: the new
  fingerprints with n7's unpatched code give rc 1 (digitdiv emits 20898c34; v33 wants 62eca274).

## Static re-judge (results/rejudge/, SUMMARY.txt)
rejudge_rule.sh (v34.1a sign-off, slow and fast) of each arm. xray.sdf was regenerated by the stack's xray_delay.py,
which carries carrydi's CARRY4 DI arcs (il3 a381d168, pr 6b7b87d1). Its non-DI lines are identical to rulefast's SDFs;
n7 does not touch xray_delay.py. Arms:
- On 8cca605118d + n6: 0 = no divack; R = R1's cut (S and H only); P = main (work-in-progress tree; same verdict files
  as Pf, the final pre-fix tree); D = main + D12.
- On 754cda21975 + n7 (the final patches): N70 = n7 alone; N7M = n7 + main; N7D = n7 + main + D12.

The cut decisions (identical in every patched arm, n6 and n7):

| route | corner | J | X | R margin (d1 / d6 / L / d0) | A: rule A at u vs max(0, bound) | decision |
|---|---|---|---|---|---|---|
| il3 udivsi0 (L ulink_n30) | slow | ok | ok (32 D pins) | +3516 (118 / 100 / 3412 / 122) | 9690 >= 0 (bound -429) | CUT |
| il3 | fast | ok | ok | +1732 (60 / 45 / 1703 / 44) | 1335 >= 0 (bound -256) | CUT |
| pr udivui0 (L ulink_n46) | slow | ok | ok | +4078 (116 / 100 / 3976 / 118) | 1959 >= 512 (bound +512) | CUT |
| pr | fast | ok | ok | +2134 (60 / 45 / 2105 / 44) | **-1617 < 402** (bound +402) | **REFUSED (A)** |

pr's bound is positive at both corners: the longest data wire into L's latch (1994 / 1076 ps) is longer than the
request's tail -> C (1266 / 556 ps). With the SDF from before carrydi, X refuses il3 (496 CARRY4 DI pins with no
IOPATH).

Verdicts (all NOT-CLEAN, because these are start-size routes):
- il3, n7 (final patches): arm N70 has 22 gating rows (A 14, H 1, I 3, Ix 4), worst -187977. Arm N7M has 21,
  worst -180785. The only row that changes is umux3's A'm (launched at ulink_n30): -187977 at slow becomes passing,
  -84017 at fast becomes -29. Arm N7D has 17 (A 13, H 1, I 3), worst -488. The four Ix rows from ulink_n30
  (-179399 / -180785 slow, -80235 / -80980 fast) are COVERED. Examples: falseResult_27 +9144 slow / +3914 fast
  (note "data leg: the ack cut at ...ulink_n30"); trueResult_26 +2989 fast.
- pr, n7: arm N70 has 35 gating rows (A 8, E 18, H 1, I 4, Ix 4), worst -165582. Arm N7M has 26 (A 7, E 10, H 1,
  I 4, Ix 4), still worst -165582. The cut at slow removes 9 rows (A'j ucmpi4 -159120; E at ucond_br12-15,
  -158465 .. -159120, both LUT halves). At fast nothing moves, because the cut is refused. Arm N7D: Ix n_index_31 at
  slow goes from -165582 to -1949 (its worst upstream is now ulink_n31__2). At fast it stays from ulink_n46
  (refused), so the worst is -72276.
- n7 moves some uncut numbers by about 100 ps against n6 (rev2fix P2 reads Ix's close at arc_later, for example);
  the cut decisions are byte-identical (ACKCUT lines, P vs N7M, both corners). All wall times were 80-125 s per arm
  and route.
- il3 (n6): arm 0 has 22 gating rows (A 14, H 1, I 3, Ix 4), worst -187977. Arms R and P have 21 (A 13, ...), worst
  -180678; their verdict and negative files are byte-identical at both corners. The cut moves umux3's A'm (from
  ulink_n30) from -187977 (slow) / -84017 (fast) to passing (slow) / -29 ps (fast). Arm D (+D12) has 17 (A 13, H 1,
  I 3), worst -488: the four Ix rows from ulink_n30 (-179296 / -180678 slow, -80194 / -80938 fast) become positive
  (+9247 / +3955 / +3031 ...) and COVERED.
- pr (n6): arm 0 has 35 gating rows (E 18), R has 17 (E 2), P has 26 (A 7, E 10). Slow is identical to R. At FAST, the
  refusal brings back 9 rows at their uncut values, the same as arm 0's fast rows: A'j ucmpi4 -70346, and E at
  ucond_br12-15 -70043 .. -70346. Arm D: Ix n_index_31 at slow goes from -165475 to -1842 (cut taken); fast is
  unchanged (refused); worst -72234.

kwin effect (not measured): where A refuses, the rows launched at L's C node fall back to the uncut walk (about -70 ns
at FAST on pr_R1). The sizer pads those with the base arm's long lines (ixrow: ucmpi4 420 links shipped, against 50
with the cut). On a sized route the sizer only lifts rule A at u to >= 0. So wherever the bound is positive (pr_R1:
+512 / +402 ps) the cut is refused, and divack3's prime gain (dv3 / base kwin geomean 0.519) is expected to be lost.
if_loop_3's gain (0.188) is expected to stay wherever rule A at u >= 0 (the bound is negative on il3_R1). No route was
sized or simulated here.

## Prediction (keep/PREDICTION.txt, 19:07Z and addendum 19:52Z) vs result
- 19:07Z:
  - S, H, J, X pass: yes (X only with carrydi's SDF).
  - R in +1500..+4500 slow and +700..+2500 fast: yes (+3516 and +4078 slow; +1732 and +2134 fast).
  - A's bound negative on both routes: WRONG for pr (+512 / +402).
  - A refuses at >= 3 of 4 points (about 60 %): WRONG, it refused at 1 of 4.
- 19:52Z addendum (after the debug probe, before any re-judge):
  - il3 cut at both corners if and only if rule A >= 0: yes.
  - pr refused at >= 1 corner: yes (fast).

## Rule code (research/tools/static/rule_code.sh, LC_ALL=C; results/rule_codes.txt)
- 8cca605118d: 38b998c0e8d1; + main: 22064a7a966c; + main + D12: 645350542326.
- 754cda21975 + n7: 3d6a352b4c89; + main: fc29d9507b16; + main + D12: aa79ea668453.
- Earlier, with the pre-fix patches on 8cca605118d: n6 ff9d9f9cd8f1; n6 + main 263d7e9322f3 (results/n6_wip/).
bdc/compute.py is not one of the rule paths.

## Emission (results/emitcmp.tsv; v32_emit under flow v30's bdc environment, on every frontend fixture; HEAD + n6
## against + main; n7 changes no bdc file)
- bdc/compute.py changes the netlists of 8 kernels: digitdiv, digitsum, divmods, divmodu, expint, if_loop_3, prime,
  test_divui. That is 11 fixture files, counting the validation copies of expint, if_loop_3 and prime.
- 87 kernels are unchanged. 43 do not emit under that environment in either tree; 3 of those contain a division
  (covariance, path_profiling, trisolv).
- The changed kernels' routes need re-routing before their rows reflect the LUT6_2 uhold.
- v33 fingerprints: digitdiv 20898c34 -> 62eca274; `grep-absent def install_ackcut` -> `grep`; prime 07860c10 ->
  6e6a0265; expint 7b95961c -> 61da4d76.
- research/data/v32/fingerprints.txt (lines 29-30) is left as is: v32_check refuses a divack head, by design.

## For landing
- Land main as the LAST part of v34.1b (n7), after carrydi. Without CARRY4 DI arcs, X refuses every divider cut (fail
  closed). A re-judge of a divider route must use an xray.sdf made by the stacked xray_delay.py.
- D12 can be landed separately. It changes only the Ix rows whose upstream is a cut C node.
- The memo keys move (corner_audit.py), so no AUTO_CKPT flow may straddle the landing.

## Not shown
- Any sized, CLEAN or simulated divider route; GLS; the board.
- R and NG on silicon.
- Whether A' or A'j at u could stand in for rule A in check A. They are less pessimistic than tighten's bundled A row,
  and using them would need formal's word.
- The per-bit form of the A bound: this one pairs rule A's worst peer with the longest wire.
- That rule A's walk reached every D-pin driver. Each driver was checked to be a peer; it was not re-checked that a
  source reaches it.
- More than one route per divider design.
- A dedicated NEG for the duplicate-H fix inside the patch (hdup_check.py stays outside it).
