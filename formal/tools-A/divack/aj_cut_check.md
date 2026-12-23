# A105 Q7: divack's ack cut in rule A'j's walk (walk_floor), one route, rule step only

Question: divack.patch wraps `skew.walk` with the ack cut. Rule A'j (`rule_a_joined`, CA_JOINAWARE=1) walks with
`corner_audit.walk_floor`, which calls `skew._WALKC.walk` or its own loop and never goes through `skew.walk`. Does the
A'j row from prime's n46 then still bind UCMPI4, and does wrapping walk_floor the same way remove it?

Setup (2026-12-22 06:07-06:19 UTC):
- Route: formal's patched rebuild of prime x2 seed 1, round 2. That is research 17e4f2fe68 with divack.patch committed
  locally (b89c20c6d1, not pushed), flow v30's per-kernel step, npnr_a18 8eb763d9512916cd, toolchain.sh OK.
  - routed.json sha256 06e564d12ce358db.., nextpnr.sdf 6dbeee89...
  - xray.sdf regenerated with cells/gls/fid/xray_delay.py (sha256 7054c0fafc4c3fef..). Its arcs.tsv is byte-identical
    to the flow's.
- Command: auto_size.sh's rule() at 0.20 and 0.31 with the shipped spec's ENV
  (research/data/validation/specs/x2/prime_s1.spec: CA_CELL_BAND=m36, AUTO_GUARD_E=0.90,1.10, ...), then
  merge_rules.py. Script: `aj_run_arm.sh ARM TOOLS_ROOT BAND`.
- Arms:
  - ctl: corner_audit.py as divack.patch leaves it.
  - cut: the same file plus `aj_cut.diff`. install_ackcut also wraps walk_floor with the same per-launch cut edge
    set, and drops `_resume` on a cut walk. Scratch only; this is not research's code.

Results (`aj_check/`):
- ctl reproduces the flow's round 2: lines.tsv and negative_sized.tsv are byte-identical at both corners, and the
  merged sizes.vh is equal apart from its header comment.
- cut differs from ctl in exactly one line, BD_SZ_BRIDGE_I_UDUT_UCMPI4 (start 777):

  | corner | ctl | cut |
  |---|---|---|
  | 0.20 | 371, bound by A'j ucmpi4 (124 ps left) | 46, bound by E ucond_br14 (0 ps left) |
  | 0.31 | 424, bound by A'j ucmpi4 (63 ps left) | 50, bound by E ucond_br14 (26 ps left) |
  | merged | 424 | 50 |

- Kernel links proposed at 0.31: 969 (ctl) and 595 (cut).
- The A'j row (`ucmpi4_Aj_rows_0.31.txt`):
  - ctl: launch ulink_n46, data 104514 ps, through n46's own latch (`ulink_n46.ctl.u.u > ulink_n46.lat.pair[0]`).
  - cut: launch ulink_n36__1, data 12699 ps.
  - The cut walk logged 71 `ACKCUT-walk_floor at ulink_n46` lines, and only at n46.

Not shown:
- Any later round. UCMPI4 at 50 has not been re-routed, so what binds it after re-placement is not known.
- The flow's other gates, GLS and draws.
- Seeds 2-4.
- Whether the cut is right at A'j beyond A103 / A104's argument: the argument covers any walk launched at L's node
  that leaves through L's ack into the masked half.
