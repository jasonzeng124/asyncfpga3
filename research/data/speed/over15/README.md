# Helper over15: the two kernels over 1.5x (quadrec, varshift), 2026-12-23
The main session saved this from the helper's final message (the harness refused a REPORT.md). Read diagnosis.md
first; MANIFEST.txt has the md5s. Paths to the scratch pool were replaced by $SHARED after the copy.

Everything here is simulation or static timing, not the board. Ours: the shipped routes, npnr_a18 8eb763d9512916cd
(toolchain.sh ok). Dynamatic: npnr_a21 e5015ac1c00ecc25.

## What was run
- Both shipped x4 seed-1 routes, timed at SLOW_MAX with their event graphs:
  - answers = vec.exp 10/10;
  - fasm equivalent;
  - kwin_ship's latency sums reproduced exactly.
- Per-call kernel windows fitted over 4 seeds.
- A best-case bound per candidate change: the cost of the parts it removes set to zero (bound.py).
- Prediction: PREDICTION_smax_graphs.txt, 09:11:32Z, before any result.

## Where the time goes
- The whole gap is in the x4 main loop, which Dynamatic runs at one clock per x4 iteration. Every other part of a call
  is faster on our side for both kernels.
  - quadrec: 39.3 ns per iteration against Dynamatic's 21.1 (1.86x).
  - varshift: 50.4 ns against 25.5 (1.98x).
- Dynamatic's periods are 77-89 % routing.
- quadrec's critical cycle couples the body region to the loop-header mux umux3 through its select link. With every
  falling edge free, the cycle shortens by 3.05 %; quadrec needs 3.44 % (-152 ns).
- varshift's critical cycle is one channel's four-phase handshake through its 46-element delay line.

## Best-case gains
| change | quadrec (needs -152 ns) | varshift (needs -89 ns) |
|---|---|---|
| link before the fork | -90 ns | n/a |
| select links removed | -36 ns | 0 |
| hold the invariant v | 0 | -108 ns |
| take the steer's join off the cycle | - | -319 ns |
| selfork, invariants (quadrec), constants, port B, multiplies out of the loop, item 11 | 0 | 0 |

Port B and the multiplies do nothing: neither kernel has memory or a multiply. Item 11 does nothing: the loop is a true
recurrence.

## x8 (kwin_ship_x8 farm rows)
- varshift: s2 4786.6, s3 5291.3, s4 4914.6 ns, which projects to 1.30-1.34 if task 16 (s1) passes.
- quadrec: s1 4096.0 ns (-6.85 %), s4 estimated 4245-4300, which projects to 1.48-1.49.
  - On s4, x8 loses 348 ns on the n=4 / n=5 calls, whose trips all fall into the one-trip remainder loop.
- **New lead for quadrec:** one x4 iteration before the x8 remainder loop, estimated 1.35-1.40. It is general but not
  cheap: a frontend unroll change plus new fixtures for both sides (plan in diagnosis.md section 3).

## Also found
On quadrec x4 s1, lat_smax_ns (4080) undercounts the kernel window by about 770 ns. Its n=256 call reports latmin 152
against latmax 216 cycles, and 152 is below that call's floor. The kernel window (what the table uses) is right.

## Does NOT show
- The gains are best-case bounds, not measured changes.
- The graphs are of one seed (s1); varshift s3 / s4 iterate 15 % slower and were not graphed.
- No FAST corner and no board.
- Ours is a18 and Dynamatic a21, as in the table.
- The dumps used the compiled simulator, so there is no ANNOTATE_DONE line.
- quadrec x8 s4 is estimated from a bench latency sum.
- The earlier varshift projection was too optimistic: s2 is 0.925 of x4, not the 0.81-0.87 projected.
