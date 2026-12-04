# Predicated unrolling of collatz on the single-loop testbed (PROGRAM, Owner 2026-12-04 16:00 UTC, item 2)

Testbed: research/data/single_loop/ (collatz with all its loop logic in one stage; flow-trimmed 13.78 ns per
iteration, 4 seeds, 12.78-14.51, against shipped v16's 14.02).

The predicated form for x2, from the owner: one exit test per trip, the second step guarded rather than tested:

    n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1); steps += d1 ? 1 : 2;   loop while n2 != 1

x4 is the same with three guards (d1, d2, d3, each holding the value once 1 is reached, steps += 1..4).

## PREDICTION (written 2026-12-04 15:50 UTC, by the research session, before any build)

**Per iteration, measured-band GLS, col18 (vec_slope.py), flow-trimmed as the single-loop result:**

| form | ns per iteration | per trip (ns) | per iteration / single-loop |
|---|---|---|---|
| x1 (measured) | 13.78 | 13.78 | 1 |
| x2 | **9.3** (8.5-10.5) | 18.6 | 0.67 |
| x4 | **7.2** (6.3-8.5) | 28.8 | 0.52 |

Why:
- A trip costs the handshake floor plus the chain. The single-loop note puts the floor at about 7.4 ns; PROGRAM
  says about 7.4 of 13.9 ns is not the chain. The floor does not change with the work done per trip.
- The chain grows by one step and one final mux per extra step:
  - The header mux and the exit test (n_k != 1, about 1.4 ns) are paid once per trip.
  - Each guard d_i (n_i == 1) is computed beside step(n_i), so it is off the critical path. It only selects the
    final mux.
  - A step is about 3 ns at the band: parity, the mux, and n + 2n + 1 on CARRY4.
  - With the final mux (about 0.5 ns) and the sizing guards (x 1.15), each extra step adds about 4 ns of matched
    delay. That gives a chain of 6.4 + 4.0 (k - 1) ns and a trip of 13.8 + 4.0 (k - 1) ns.
- The ranges allow for both directions:
  - Upward (to about 5 ns per extra step): k steps' logic spreads the placement, and a wider cone of 32-bit adders
    in series adds routing.
  - Downward (to about 3 ns): two ripple adders in series overlap their carries (the second adder's low bits start
    before the first's top bits settle). The bundled delay is sized on the longest STA path, though, so the
    overlap shows only as far as STA's path through both adders is shorter than twice one.
- Dynamatic's static 9.45 ns per iteration (its GLS edge about 7.6): x2 would be near its static figure, and x4
  under it, if the prediction holds.

**Per call (col18, lat_call_sum_ns):** roughly the per-iteration ratio on the loop part, plus a fixed part (entry,
exit, the bench's synchronizers) that does not shrink. That is about 0.70 x single-loop for x2 and about 0.56 for x4.
Trips are ceil(iterations / k), and the leftover steps of the last trip cost nothing extra: the guards hold the value.

**Correctness risk to watch:** the guard d_i must hold n at 1 and stop counting. steps += k only when no guard
fires. A wrong increment shows on every call whose trip count is not a multiple of k, so col18's calls (and col_wide)
cover it. The negative control below must be able to fail.

## Method (to be filled in by the build)
- Build and judge like the single-loop testbed (research/tools/single_loop/: build.sh, gls.sh, flowtrim.sh):
  4 placer seeds each for x2 and x4, flow v18's environment, nextpnr a18 (sha256 8eb763d9512916cd).
- Judge on col18 (17 calls) plus item 64's col_wide calls (research/data/ouredge/col_wide_rev.hex). Expected values
  come from the C (kernel_oracle.sh) on every call.
- Negative control: a defect larger than the harness can hide, for example the matched delay cut well below the
  chain, or a wrong steps increment. It must FAIL.
