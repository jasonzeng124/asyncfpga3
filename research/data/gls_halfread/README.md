# gls_halfread: gsplit's half-period read was not exact at SLOW_MAX (helper tlfail, 2026-12-23)

Saved by the main session from the helper's final message (the harness refused it a REPORT.md; full text in
`$SHARED/helpers/tlfail/REPORT.md`). MANIFEST.txt gives the md5 of every file as the helper wrote it.

**LANDED 2026-12-23** (`gsplit_halfread.patch`, cells/gls/ps/gsplit.py only; not rule code: RULE_PATHS has
cells/gls/fid, not cells/gls/ps). cells/gls is a memo key and in rcache's Dynamatic key, so those memos recompute.

## Route
twoloops s1 x8 (research/data/unroll8/specs/twoloops_s1.spec; board spec research/data/suite/board/u8s1/twoloops_s1.spec),
sdf 74c3cb5c, trimmed fasm 1cde5295, BITCFG 1579e967, npnr_a18 8eb763d9512916cd, toolchain.sh ok (BD_NPNR_REQUIRE=a18).
One route. Expected odata = kernels/twoloops/vec.exp, checked against the C by the helper.

## Finding
kwin_ship_x8/12 (SHIP-FAILED, smax FAIL_1/11) and sm_u8s1/3 (bench_gate max FAIL 7/11, hold_fallback, batches
1,4,9,10) are a harness-model artifact, not a kernel race:
- At SLOW_MAX the bench harness misses 12 ns on 9 flop pins (worst -1095 ps), so gsplit keeps a 220-cell timing island
  at gate level.
- gsplit evaluates interior comb cells that gate-level cells read once, at half the period. Interior LUT c_014508 (the
  enable of bench_o_ack) is evaluated at edge + 6 ns, but its input settles at 8.95 ns (path st[0] -> c_014891 ->
  c_000494 -> c_014506). The stale 1 acknowledges before the kernel answers; the kernel's 12.7 ns o_req pulse then
  falls between the synchronizers (`ack=none`).
- The kernel's done edge is at 4467557 ps in both the split and the whole netlist.
- Whole netlist, same netlist_baked.v, 12 ns: gensim PASS 11/11, odata = vec.exp; vvp on vectors 0-1 identical.

## The fix (= the check)
For each input of an interior comb cell in the outside readers' cone, gsplit computes the latest arrival (clock buffer,
ICBUF, baked arcs; flops at ICK + TCKQ; model-driven nets at half the period). An input arriving at or after half the
period moves its cell plus its interior comb fan-in to gate level, repeated until nothing is late. Inputs whose cone
reaches an async source are counted, not moved (as gsplit's existing timing check does). split.txt gains a
`half-period read` line and up to 20 `HALFREAD` lines; class.tsv gains class `halfread`. Negative control:
`GSPLIT_NEG=nohalf` (the file's existing test-hook env); no knob.

| case (test_halfread.sh) | late inputs | patched split GLS | NEG |
|---|---|---|---|
| s1 SLOW_MAX | 2 (c_014508 A6 8950 ps, c_013325 A5 6649 ps) -> 124 cells | PASS 11/11, BENCHRES = whole netlist | split = shipped, FAIL 7/11 (1,4,9,10) |
| s1 meas | 0 | split + class.tsv byte-identical, PASS | - |
| s2 SLOW_MAX | 0, no island | byte-identical, PASS (= kw_task smax) | - |
| s3 SLOW_MAX | 0, island of 1 pin / 70 cells | byte-identical, PASS (= kw_task smax) | - |

Main session's checks: `git apply` at 94496dc1b7, py_compile. test_halfread.sh was NOT re-run by the main session (its
route env was deleted with the helper's worktree); the farm re-run below is the independent check.

## Other routes with the same signature (`ack=none` in kwin_lines_smax, 197 farm tasks scanned)
- kwin_ship/41 fold64 s2 x4 (SHIP-FAILED FAIL_8/10), kwin_ship/149 xorshift s2 x4 (SHIP-FAILED FAIL_2/19; its earlier
  "confirmed on vvp" was vvp on the same split netlist), kwin_ship/148 xorshift s1 x4 (OK but ack=none on 30/38 calls,
  kwin_smax suspect). Not confirmed. Memory kernels iir s1, image_resize s3, video_filter s3/s4, test_memory_12 s3 not
  triaged. All other x8 routes: 0.
- A failure that survives the patch on the re-run would be a real finding.

## Board item 77
Keep twoloops s1. Its correct kwin_smax is 5237111 ps over 11 vectors / 22 calls (tail 538977, rtz 124737, status ok),
not 308703 ps (4 calls, from the broken run). The stage-monitor rows at max (late on 6 stages, ulink_n46 open 766 ps)
came from the broken run and must be re-measured.

## What it does NOT show
Nothing on silicon. No local re-judge under HEAD's rule (rj_ship_x8 task 12 covers it). gsplit's other approximations
are unchanged: no setup/hold model for interior flops; async reads sampled at half the period (counted). Gate-level
flops reading model-driven nets: 0 of 228/230 pins on s1 (halfdrive_scratch.py.txt, not in the patch). The 153 SDF
warnings in the farm's run: 113 were annot_gate.py refusing FAST_MAX tails (fixed in 7b3066d2a5), 40 are no-arc
warnings on harness LUTs in the island (nominal 124 ps = SLOW_MAX value).
