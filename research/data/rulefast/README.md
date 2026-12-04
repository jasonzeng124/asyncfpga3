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
