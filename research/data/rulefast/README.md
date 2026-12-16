# rulefast: npnr's exact speed-ups of the sizing rule, landed 2026-12-04 after the every-kernel check

- **The change:** npnr/data/rulefast/rulefast.patch (sha256 c29cf7d37e338ccb; copy here), on corner_audit.py,
  ca_fast.py, cells/verify/skew.py and tighten.py: seven exact changes (npnr/data/rulefast/README.md says why each is
  exact). It lands with no switch: the old code goes (PROGRAM 18:30, "a fix is just fixed").
- **The check:** research/tools/rulefast/ruleval.sh on one route of each of 61 kernels (research/data/glsfast/routes.txt:
  58 v16 lowest-seed routes on a13, 3 v14s234 routes on the image toolchain).
  - Each route is rebuilt byte for byte (research/tools/rebuild_prefix.sh).
  - corner_audit.py runs as flow v18's in-place step runs it (size_step.sh), under v18's request environment
    (CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10, guards 0.90 / 1.10, CA_JOBS=2), at 0.20 and 0.31.
  - It runs in an old tree (head + the two task patches) and a new one (the same + rulefast).
  - Every output file and stdout are compared after normalizing paths and dropping the WALL line.
  - **61 / 61 SAME at both bands** (ruleval_rows.tsv: K S band0.20 band0.31 t_old t_new).
  - Wall, both bands, old and new run side by side: 20045 -> 15847 s (0.79). Per route 0.63-0.96 (gcd s1 1451 -> 924,
    video_filter s4 997 -> 629). npnr's paired CPU measurement: 0.62.
  - The task patches commute with it: the head with rulefast plus the two task patches gives the same files as the
    checked tree.
- **Not covered:** the knife-edge rule's environment (research/tools/ouredge/ke_rule.sh: one measured band, guards off,
  CA_TRIM=1). ouredge38_c was submitted before the landing (commit bc52d0b65f, old rule); ouredge38_a / _b take the new
  one. A different ke only moves where a ladder starts. The edge is the GLS's verdict on each rung, not the rule's.

## walkc (npnr's skew.walk loop in C): CHECKED 2026-12-04 04:41 UTC, lands in the first window with no flow part-submitted

- **The change:** npnr/data/walkc/walkc.patch (copy here). It adds cells/verify/_walkc.c, the same FIFO relaxation step
  for step on integer pins. It is built at first use into cells/verify/__pycache__, and the pure-Python loop is the
  fallback. skew prints one stderr line saying which walk ran.
- **The check:** the same ruleval.sh, old = head (rulefast) + the task patches, new = the same + walkc.
  - The which-walk line is dropped from the comparison and counted.
  - **61 / 61 SAME at both bands, compiled walk in every run** (walkc_rows.tsv, last column).
  - Wall time, both bands, paired: 13547 -> 8567 s (0.632 of rulefast).
  - The farm builds and loads it: npnr's np_probe_walkc, gcc 13.3, Python 3.12.3 with Python.h.
- **Landing:** v18_2b .. 4b and ouredge38_a / _b were still waiting at the check. Landing it now would split those
  flows, so it waits for their submission. Then it lands with no switch (the Python loop stays only as walkc's fallback).

## rule3 + rule4 (npnr, on top of walkc): CHECKED 2026-12-04 12:42 UTC, land with walkc in the same window
- **Patches:**
  - `rule3.patch` (sha256 c85ec373c75bcca2): _walkc.c, ca_fast.py, corner_audit.py and tighten.py.
  - `rule4.patch` (61bf117941beec41): ca_fast.py.
  - Both are copied from origin/claude/npnr:npnr/data/rule{3,4}/. npnr's READY note (76ff5681e9) says why each step is exact.
- **Trees:**
  - Old: /tmp/bot/wt_rvo2, the same old tree as walkc's check (8f5696121f plus the two task patches). No rule file changed between it and HEAD 22dfead9a3.
  - New: HEAD + walkc.patch + rule3.patch + rule4.patch + gls_rule_portb + corner_audit_padstall, in that order.
- **Run:** ruleval.sh on research/data/glsfast/routes.txt (the same 61 routes as walkc's check), 6 routes at a time on this job's node.
- **Result (`rule34_rows.tsv`):**
  - **61 / 61 SAME at both bands**: every file each run writes and its stdout, as normalized by ruleval.sh.
  - The compiled walk ran in both band runs of every route (compiled:2 on all 61).
  - Rule wall: **0.452 of the old tree's** (13746 -> 6211 s summed). walkc alone was 0.632, so rule3 + rule4 run at 0.715 of walkc, in line with npnr's 0.72 CPU estimate.
- **Other checks:**
  - npnr's desktop gives the same verdict for walkc + rule3 (61 / 61, d675844670).
  - Its knife-edge env check passed for walkc + rule3 + rule4 (4 / 4 SAME, 5e565613bc).

## rule5 (npnr; split into rule5a + rule5b): CHECKED 2026-12-04 16:00 UTC; rule5a lands with walkc, rule5b becomes a third task patch
- **Patches** (from origin/claude/npnr:npnr/data/rule5/):
  - `rule5a.patch` (sha256 eeaeaebdc404ad8c): changes 1-4, in ca_fast.py and skew.py. It applies to HEAD + walkc + rule3 + rule4 and lands with them.
  - `rule5b.patch` (5280b2dadf9d44be): change 5, the RAM payload index in tighten.py. It edits lines that gls_rule_portb adds, so it is a task patch applied after gls_rule_portb, and it lands when the task patches do.
  - rule5a + rule5b are rule5.patch's hunks split by file. HEAD + walkc + rule3 + rule4 + rule5a + gls_rule_portb + corner_audit_padstall + rule5b equals the checked tree (one-piece rule5 after the task patches) on all 10 files.
- **Trees:**
  - Old: the same as walkc's and rule3 + rule4's checks.
  - New: HEAD + walkc + rule3 + rule4 + gls_rule_portb + corner_audit_padstall + rule5 (sha256 ae2e2f1c9114038b).
- **Result (`rule5_rows.tsv`, the same 61 routes):**
  - **61 / 61 SAME at both bands**, with the compiled walk in both runs of every route.
  - Rule wall **0.390 of the old tree's** (14550 -> 5677 s), against 0.452 for walkc + rule3 + rule4. rule5 runs at about 0.86 of rule4's wall here; npnr measured 0.822 of its CPU.
- npnr's own checks (knife-edge env 4 / 4 SAME, 76 / 76 band outputs SAME) are in npnr/data/rule5/README.md.

## rule6 (npnr; rule6_combined_x.patch = 6ab + 6t + 6e + 6w + 6x): CHECKED 2026-12-06 01:5x UTC; LANDED as part of flow v21
- **Patch** (from origin/claude/npnr:npnr/data/rule6/, copied here): `rule6_combined_x.patch` (sha256 03df86b988dda3b6):
  cells/verify/_walkc.c, cells/verify/skew.py, cells/verify/tighten.py, research/tools/ca_fast.py. npnr's READY
  (2026-12-05 17:02): exact rule speed-ups, 0.862 of v19's rule CPU on its own checks (npnr/data/rule6/README.md).
- **Trees:** old = b211be156d (flow v20; no rule file changed since v19's 0b57fd3642); new = b211be156d + the patch.
- **Check:** research/tools/rulefast/ruleval.sh on research/data/glsfast/routes.txt's 61 routes (the same as walkc / rule3-5),
  4 at a time on one cluster node. Rows: `rule6_rows.tsv`.
- **Result: 61 / 61 SAME at both bands**, compiled walk in both runs of every route. (A first pass ran 58: my local driver
  pointed TC at research_tc/image for the 3 routes whose toolchain is "image", the default one; that path does not exist
  and toolchain.sh refused them, so nothing was built. Rerun with the image toolchain: brhash s2, nested s2,
  video_filter s4 SAME / SAME.)
- Rule wall new / old **0.830** summed over the 61 (5740 -> 4766 s; wall, 4 routes at a time, so a rough figure).
- **Landed** with research/data/glsfast/lutvar.patch as **flow v21 = v20 + exact speed-ups** (no switch, no new routes):
  rule6 is the rule's code from v21 on; the patch file stays here as the record.
