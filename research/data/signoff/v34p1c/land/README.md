# v34.1c landing, staged and checked (main, 2026-12-24 11:15-11:43Z); NOT landed

**What v34.1c is:** research/data/signoff/v34p1c part1_rule_w.patch (rule W, formal A121's mux acknowledge race) +
part2_ctl_static_all1.patch (the must-FAIL control decided by the static sign-off at all1) + research/data/heldout5/
t2p_fix/t2p_fix.patch (memory twin-port, adopted by memtree2p_ab) + v34_build.sh's nextpnr -> npnr m13 9bddef0ae9102339
(m11 + divack4 + rule W; its C++ round hashes 203da2033c2's tighten.py / corner_audit.py + part1 byte for byte, so the
rule files must be exactly those: the tie-order fix and polf are NOT in it, they come with v34.1d and npnr's port) +
the emission expects t2p_fix changes (v33/fingerprints.txt tm10 9056abb5 -> 5dcf5804; tasks_v34.txt tm10 rows ->
5dcf5804, tm18 rows 04285b92 -> 22faf77c) + collect_v34.py's nextpnr list.
**One file:** v34p1c_stack.patch (md5 7b0bc1dc5823; v34_code.sh excluded: pins are set by pin_codes.sh at landing).
At 249e67820b4 + the patch + pin_codes.sh: rule_code f21ecea3e632 (cc78d91194c6 = parts 1 + 2 alone, as npnr built for),
flow_code c8694ee0c33b; v34_check passes.

**To land** (after the v34 refresh's last request is filed: the patch moves both pinned codes):
1. `git apply research/data/signoff/v34p1c/land/v34p1c_stack.patch`; commit; `bash research/data/v34/pin_codes.sh`;
   commit v34_code.sh; check rule_code = f21ecea3e632 (else a RULE file moved since 249e67820b4: tell npnr, m13 refuses a
   changed tighten.py / corner_audit.py); re-run checks/v34check_neg.sh.
2. Tell npnr the landing commit (FOR-NPNR). PROGRAM 8's divack4 stamp can go (m13 holds divack4).
3. The refresh table is collected at the v34.1b filing commit; v34.1c rows (tm10 / tm18 at t2p's netlist; any route whose
   W rows go below 0) are new rows under rule f21ecea3e632.

**Checks (all at the local stack d4d7efd295, worktree /tmp/bot/tmp/wt_c, gone with the job):**
| check | result | prediction (PREDICTION.txt, 11:15:19Z) |
|---|---|---|
| start-test row 84 test_memory_12 x2 s1 at m13 | PASS CLEAN, sizer rulec:4/4, sdf 145defd1 / fasm 3f1bb52c = the m11 start-test byte for byte, kwin_smax 455842, ctl ok / ok, 645 s, 1.8 GB | P1 holds |
| start-test row 83 test_memory_10 x2 s1 (t2p netlist 5dcf5804) at m13 | PASS CLEAN, sizer rulec:3/3, kwin_smax 1004060 = memtree2p_ab's a21 arm s1 to the ps (fasm 417254c7 = its fasm), ctl ok / ok, 1169 s | P2 holds (0.90-1.10 x; equal) |
| run_unit_c (land341b list), HEAD vs stack | 45 blocks, identical exit codes but test_suite_ctl; + `verify test_rule_w.py` exit 0 | P3 holds |
| test_suite_ctl.sh on the stack | rc 1 in a worktree without build/frontend (collatz DOES-NOT-COMPILE: no handshake fixture); rc 0 with build/frontend copied from cloud/fixtures (= HEAD's) | -- |
| test_route_ctl.sh on the stack's tm12 route (part 2) | rc 0: case 1 controls ok, static sign-off at all1 gates, flip fails at J=1; NEG case 2 (sim judge always PASS) ctl_flip BAD; NEG case 3 (static judge always CLEAN) ctl_fail BAD(static_CLEAN_at_all1) | -- |

**Triage of polf's "2 blocks BAD at HEAD":** test_suite_ctl's collatz fixture is the missing untracked build/frontend
of a fresh worktree, not code (memory: build/frontend is untracked). "a115 q1 floorleads NEG" exits 0 at HEAD and on
the stack alike, as in the landed reference unit_v341a.txt (v34p1c README): pre-existing, still open.
**Not shown:** a farm row at v34.1c; W rows below 0 on any route (the census found none, so W pads nothing there); the
C++ round on a divider kernel at m13 (npnr checked divmodu / prime); any board or silicon result.

## LANDED 2026-12-24 (main): code ea5c9fd7c4c, pins 7c175acc381
After every v34 refresh request was submitted (the last, v34w2d_m, at f9a07d22d8f, 13:14:48Z). rule_code f21ecea3e632, flow_code
c8694ee0c33b as staged; tighten.py / corner_audit.py = 203da2033c2 + part1_rule_w.patch byte for byte (what npnr m13 hashes);
v34_check passes; research/data/v34/checks/v34check_neg_v341c.txt: every NEG rc 1 for its reason, f9a07d22d8f (v34.1b) refused.
