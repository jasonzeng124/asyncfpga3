# split13 (PROGRAM open work 13 d, build step b): the recurrence split in bdc's emission -- NEGATIVE by its rule

Helper split13 of cluster-research-34200543-1, 2026-12-25 02:49Z-~14:30Z (relaunched once after the node loss at ~08:00Z).
The helper could not write REPORT.md (the harness refused report files from a subagent); main wrote this from its final
message and keep/ at 2026-12-25T13:34Z. Files: this directory = the helper's keep/ (runs/ packed as runs.tar.xz), BRIEF.txt.

## What
split13.patch (759fc52c, BDC_RING_SPLIT, default off; NOT landed): a fused region on a loop's recurrence keeps only the
ring-dependent elements; the off-ring part (dot2 / memsum: the multiply) moves before a new latch on its off-ring inputs
(h13d's unfuse() model). Census: 9 of 88 v34 kernel-forms change emission (all x2). bdc tests 152 passed / 4 skipped with
it; with the split disabled 7 of 11 split tests fail. RTL memtb / simcheck PASS split on and off.

## Decision rule (PREDICTION.txt, before the first route): mean period gain >= 1.05 on BOTH kernels over 4 seeds, every
route PASS + CLEAN, GLS PASS. **Result: NEGATIVE** -- dot2 1.049 (misses by 0.0013), memsum 1.084. Every arm route PASS + CLEAN.

| route | base P (farm v34c1_l) | arm P | gain P | gain kwin_smax |
|---|---|---|---|---|
| dot2 s1 | 20646 | 18386 | 1.123 | 1.124 |
| dot2 s2 | 20885 | 21678 | 0.963 | 0.972 |
| dot2 s3 | 20852 | 19535 | 1.067 | 1.075 |
| dot2 s4 | 21388 | 20545 | 1.041 | 1.037 |
| memsum s1 | 23918 | 20126 | 1.188 | 1.188 |
| memsum s2 | 20882 | 22611 | 0.924 | 0.920 |
| memsum s3 | 21014 | 19435 | 1.081 | 1.077 |
| memsum s4 | 22170 | 19408 | 1.142 | 1.130 |

(ab_table.tsv has every column.) Means: dot2 1.049 P (sd 0.066) / 1.052 kwin; memsum 1.084 (sd 0.116) / 1.079 kwin.
Predictions: main 1.05-1.08 for "the split with the flow's own storage search only" (dot2 just under, memsum just over);
helper 1.05 / 1.06; the s13y model row 1.027 / 1.084. The wire-1000 rows' 1.12 / 1.17 need FIFO slots behind the new
fork-out link, which no knob builds today: not tested.

- nextpnr m13 9bddef0ae9102339 on every routed number (toolchain.sh PASS); flow code c8694ee0c33b; base rows re-read from
  origin/claude/cluster results/v34c1_l/{7,59,60,61,24,89,90,91}; one base row (dot2 s3) reproduced locally byte for byte.
- **Rule codes:** s1 / s2 arms ran at arm commit d23642f45ae (rule code c2216f28d307), lost with /tmp; the rebuilt arm gives
  27ed59c11042 (s3 / s4). Both emit the same netlists (dot2 x2 7e5db533, memsum x2 48f19809); main accepted the mix.
- Area, arm minus base (mean): kernel LUTs +79 dot2 / +72 memsum; delay-line LUTs -3 / +11; slices about the same.
- **Binding cycle after the split:** on all 8 arm routes the memory port handshake (port 6.3-7.2 ns, then mux, load, link),
  not the multiply; on the two s2 routes it runs through the moved multiply (why s2 loses on both kernels).

## Does NOT show
- n = 4 per kernel with sd 0.07-0.12: dot2's shortfall is inside the scatter; more seeds could land either side of 1.05.
- **GLS only partly met:** a_d1 / a_m1 PASS at SLOW_MAX and FAST_MIN (ANNOTATE_DONE, 0 SDF warnings), but the NEG as
  written (the moved multiply's delay line shortened) never fails, even at zero -- and a zero fused line in the BASE also
  passes. The moved datapath slowed x16 FAILS (dot2 already at x4, memsum at x8). These line sizes rest on the static
  sign-off alone, as the base's do.
- 2 of the 9 changed kernel-forms routed; no board data.

## Main's reading (open work 13 d)
Below the 10 % "big gains" bar on the two kernels it was built for, and negative by its own rule: not landed; the patch
stays here for a later combination (it is the prerequisite of h13d's P1 / P2 rows, whose wire-0 bounds were 1.29-1.58 but
whose realized share is, judging by this A/B, about a third of the model's). The binding cycle after it is the memory
port's own handshake, so a port-side change (P1) would be the next thing to model at a realistic wire before building.
