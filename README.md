# asyncfpga3

asyncfpga3 compiles C into clockless circuits for a Xilinx 7-series FPGA and runs them on a real board.

Dynamatic's frontend turns a C function into a dataflow graph. Our backend, `bdc`, lowers that graph to four-phase
bundled-data logic. Every value travels with a request/acknowledge handshake, and each stage's request is held back by
a matched delay line until its data has settled. An open toolchain (yosys, nextpnr-xilinx, prjxray) builds the
bitstream; no vendor tool touches the build. Each design is judged in a gate-level simulation of the routed bitstream,
timed from prjxray's delay database, and then on an EBAZ4205 board (Zynq xc7z010).

## Where it stands (December 2026)

- **It works.** Flow v16 builds 61 of the 62 kernels in the suite and passes its own judge on all of them: every call
  right in the gate-level simulation, at four draws of the delay model. The 62nd (sobel) runs past the build farm's
  12-hour task limit. On the board, all 219 routes v16 produced across four placement seeds got every call right,
  1,847 of 1,847, against expected values compiled from the C source.
- **Overall it is a little slower than Dynamatic, and the spread is wide.** With each compiler's circuits pushed to
  the edge where the gate-level simulation first gets a call wrong (same delay model, this board's measured delay
  band), ours take 1.08x as long as Dynamatic's (geometric mean over 36 kernels, flow v16). On memory-heavy and
  multi-cycle kernels ours is up to 2.5x faster; on tight loops that Dynamatic runs at one iteration per clock it is
  1.4x to 3x slower. As the two flows actually ship their circuits, ours take 0.71x as long, but most of that gap is
  the margin nextpnr's static timing leaves on Dynamatic's clock. See [Against Dynamatic](#against-dynamatic).
- **The slow cases have one cause.** A loop pays roughly 7 to 9 ns every time a value goes around it, for the
  handshakes and the wires between stages, however little work the loop does. See [The per-trip floor](#the-per-trip-floor).

Development happens on branch [`claude/research`](https://github.com/jasonzeng124/asyncfpga3/tree/claude/research),
which holds the current flow, every data set cited here, and the lab notebook (`research/JOURNAL.md`). `main` is
updated from it now and then (last on 2026-11-29). Every board run is on branch
[`claude/board`](https://github.com/jasonzeng124/asyncfpga3/tree/claude/board), with its raw logs and the judge's output.

## How it works

**Bundled data.** A channel is a data bus plus two wires: `req` (data is ready) and `ack` (received). A transfer is
four events: req up, ack up, req down, ack down. The only correctness condition is a race: `req` must arrive after the
data it announces has settled. It is met by sending `req` through a chain of LUTs sized to lose that race, a matched
delay. Too short and the circuit computes wrong answers at some temperatures and on some chips. Too long and it is a
slow clock built one link at a time.

**The flow**, from C to a judged bitstream, with no per-kernel settings:

1. `bdc/frontend.sh` runs Dynamatic's passes up to buffer placement, which it skips, since buffer placement optimises
   against a clock period and there is none.
2. `bdc` emits Verilog from a fixed cell library (`cells/rtl/`): links, latches, joins, forks, merges, muxes, steers,
   an arbiter, a memory port. Loop-test rewrites are applied where a proof of them exists.
3. nextpnr places and routes. A sizing loop sets every matched delay from a static timing rule on the routed design,
   re-routes, and repeats until the rule is clean. A trim step then shortens each delay on its own, to the shortest
   its own route allows.
4. The judge decodes a netlist from the bitstream itself, times every arc from prjxray-db, and simulates the kernel's
   test calls at four draws of the delay model. Every answer is checked against the C.

**Checking the checks.** Expected values are compiled from the C at run time, never recorded from a run. A timing
experiment carries a negative control that is built to fail, and is shown to fail. The simulation is compared with the
board: on 17 measurements in November, silicon ran within -5.0% to +1.5% of it. At the knife edge it is less exact:
our collatz, trimmed to the shortest delays the simulation accepts, failed one call on the board on 2 of 4 routes.

## Against Dynamatic

Both sides are compiled from the same C (the plain, rolled source), placed and routed with nextpnr-xilinx at four
seeds, and simulated in the same gate-level model at the delay band this board measured. Each route is then pushed to
its edge. For Dynamatic, the clock period is lowered until a call fails. For ours, every matched delay on the route is
shortened together, by LUT contents alone with no re-route, until a call fails. The ratio is ours over Dynamatic's
time for the same calls at the last step that passed: below 1 means ours is faster.

| Dynamatic's cycles per iteration | kernels | ours / Dynamatic at the edge |
|---|---|---|
| 5 or more (memory, multiplies, dividers) | 18 | 0.41 to 1.43 |
| about 2 to 3.5 | 7 | 1.15 to 1.84 |
| 1 | 11 | 1.43 to 2.97 |
| geometric mean, 36 kernels | | **1.08** (as shipped: 0.71) |

<details>
<summary>Every kernel (flow v16's routes)</summary>

| kernel | Dynamatic cycles / iter | ours / Dynamatic at the edge | as shipped |
|---|---|---|---|
| mul_example | 9.91 | 0.41 | 0.29 |
| sumi3_mem | 9.99 | 0.42 | 0.23 |
| digitdiv | 40.00 | 0.47 | 0.27 |
| digitsum | 40.00 | 0.47 (same circuit as digitdiv, counted once) | 0.27 |
| horner | 5.00 | 0.51 | 0.34 |
| iterative_sqrt | 9.98 | 0.53 | 0.35 |
| vector_rescale | 6.00 | 0.53 | 0.35 |
| memsum | 5.98 | 0.56 | 0.33 |
| gather | 6.98 | 0.58 | 0.39 |
| dot2 | 5.98 | 0.59 | 0.39 |
| share_test_1 | 6.00 | 0.60 | 0.35 |
| fir | 6.00 | 0.69 | 0.37 |
| ipow | 5.00 | 0.78 | 0.51 |
| while_loop_3 | 5.00 | 0.78 | 0.56 |
| iir | 6.00 | 0.85 | 0.56 |
| if_convert | 6.00 | 0.91 | 0.46 |
| nested_loop | 6.00 | 1.06 | 0.67 |
| if_loop_1 | 1.99 | 1.15 | 0.84 |
| single_loop | 6.00 | 1.25 | 0.74 |
| if_loop_2 | 1.99 | 1.27 | 0.77 |
| binary_search | 3.02 | 1.41 | 0.96 |
| video_filter | 5.93 | 1.43 | 1.06 |
| iterative_division | 1.00 | 1.43 | 1.21 |
| branchloop | 3.44 | 1.45 | 1.25 |
| loop_path | 2.00 | 1.47 | 1.06 |
| collatz | 1.00 | 1.55 | 0.94 |
| lfsrfind | 2.00 | 1.56 | 1.33 |
| collatz64 | 1.00 | 1.62 | 0.99 |
| twoloops | 1.00 | 1.76 | 1.16 |
| image_resize | 1.97 | 1.84 | 1.48 |
| xorshift | 1.00 | 1.96 | 1.36 |
| varshift | 1.00 | 1.96 | 1.47 |
| sqrtsub | 1.00 | 2.09 | 1.37 |
| countloop | 1.00 | 2.15 | 1.36 |
| fold64 | 1.00 | 2.20 | 1.16 |
| quadrec | 1.00 | 2.51 | 1.59 |
| fill | 1.00 | 2.97 | 1.77 |
| share_test_2 | 8.92 | no Dynamatic edge (below) | - |

Source: `research/data/headline38/` on `claude/research`. Each ratio is over the routes both sides have (four seeds
each, a few missing). "As shipped" times ours with the delays the flow sized and Dynamatic at nextpnr's static clock
period. share_test_2 is out of the mean: the bitstream decoder that builds the simulated netlist does not yet model a
DSP48 cascade that Dynamatic's routes use. isprime and stencil_2d are not in the set, because the two sides' figures
time different loops.

</details>

What to keep in mind when reading these numbers:

- **On collatz, silicon moves the two sides in opposite directions.** On the board, Dynamatic's collatz ran 1.05x to
  1.20x past its simulated edge (133 to 148 MHz on four routes). Ours, trimmed to its simulated edge, failed one call
  on 2 of 4 routes. With both at their silicon edges, ours / Dynamatic on collatz is 1.83 per iteration, against 1.55
  in the table. That is one kernel; suite-wide it is not measured.
- **Our times include the test bench's handshake**, a fixed 36 ns per call that Dynamatic's period-times-cycles figure
  does not have. Without it the mean is 1.04.
- **These are flow v16's routes.** Flow v20 unrolls counted loops and predicates data-dependent ones like collatz,
  which changes 10 of the 12 kernels above 1.5x. Its rerun of this table is queued. fill and image_resize need
  two memory accesses in flight, which nothing in the flow does yet.
- **Dynamatic uses its default buffer placement** (on-merges), not its MILP placement, which may be faster.
- **Only collatz ran on the board for both sides.** Every other number here is simulated.
- **Our delays are sized for this die.** The flow prices carry chains and wide muxes at the band this board measured.
  Another chip needs its own measurement first; the ring-oscillator harnesses in `cells/hw/` do it over JTAG.

## The per-trip floor

To see whether the slow loops were slow because of how operations are split into stages, collatz was rebuilt by hand
with its whole loop body in one stage. It got 2% faster: 13.78 ns per iteration against 14.02 for the flow's version.
Where the time goes in that one stage:

| part | ns |
|---|---|
| matched delay | 6.5 |
| wire between cells | 3.8 |
| acknowledge lines | 2.5 |
| LUT and C-element arcs | 1.1 |

The add, the select and the compare are not on the critical cycle; the delay line covers them. With no delay at all,
the ring itself takes about 9 ns: a ring needs three storage stages to hold a value and still let it move, and each
stage's handshake goes through LUTs and general routing. A clocked circuit pays one register per loop instead, on a
fabric built for exactly that: free flip-flops in every slice and dedicated clock wiring. Our latches are LUTs, because
the slice's own latch takes its enable on the clock pin, which ordinary routing cannot reach.

So the cost is per trip around a loop, not per operation. Two things spread it:

- **Unrolling** does several iterations per trip. On counted loops, an A/B on flow v15 cut call latency by 14% (geometric
  mean over 20 kernels; countloop -36%, quadrec -34%, xorshift -29%); it is part of the flow since v19. On collatz,
  whose exit depends on the data, a predicated unroll (both steps computed, one exit test) measured 9.89 ns per
  iteration at x2 and 8.01 at x4. Flow v20 does that automatically, four steps per trip: call latency fell 26% over the
  9 kernels it changes (collatz -31%), for 1.3x to 2.6x the LUTs. Dynamatic can unroll the same source and is
  expected to gain about as much; that is not measured yet.
- **Two-phase handshaking** drops the return-to-zero half of every handshake. A model of the event graph puts it at
  1.4x on collatz. It is hard on LUTs, especially for merges and steers, so it is planned as a test on the one-stage
  collatz, not a rewrite.

## Limits

- **No load-store queue.** Kernels that need Dynamatic's LSQ to order memory accesses are refused. Ordering them with
  a program-order token chain instead is in progress.
- **One board, one die, one night at a time.** The board has no working temperature sensor; ring oscillators on the
  same die ran 7.7% faster in November than in August. A board PASS holds at that night's conditions.
- **Test calls, not every input.** A PASS covers the kernel's test calls (one to a few dozen per kernel), with
  expected values compiled from the C.
- **The patched nextpnr is required.** Several nextpnr-xilinx bugs write silently wrong bitstreams. The fixes are in
  `patches/` and on [branch `asyncfpga3-patches`](https://github.com/jasonzeng124/nextpnr-xilinx/tree/asyncfpga3-patches)
  of our fork. Flow v16 and later also use timing changes in `npnr/patches/` on branch `claude/npnr`, not yet on the
  fork.

## Repository

| path | contents |
|---|---|
| `bdc/` | The backend: handshake-dialect MLIR in, bundled-data Verilog out. |
| `cells/rtl/` | The cell library. Each cell argues its own timing and cost in its header. Frozen: a change needs a routed-simulation result. |
| `cells/gls/` | The gate-level judge, also released on its own as [xc7-gls](https://github.com/jasonzeng124/xc7-gls). |
| `cells/hw/` | Board harnesses (PS7 + AXI3) and measurement rigs. |
| `kernels/` | Our own C kernels; the rest of the suite is Dynamatic's test set. |
| `research/` | The flow's tools, every data set, and the lab notebook. Current on `claude/research`. |
| `patches/` | Fixes to nextpnr-xilinx. |
| `hw-docs/` | Board and part reference. |

Other branches: `claude/board` (board runs), `claude/npnr` (nextpnr changes), `claude/formal` (proofs of the
compiler's rewrites, in Lean).

## Building

Not tracked here, and needed:

- [Dynamatic](https://github.com/EPFL-LAP/dynamatic), built, with the CIRCT it requires, as `dynamatic/`. It is used
  as is.
- [openXC7](https://github.com/openXC7) (yosys, nextpnr-xilinx, prjxray) with the patches above applied.
- For the board only: an EBAZ4205 or another Zynq-7010 board, a JTAG cable, and `xsdb` / `hw_server` from AMD's free
  Vivado Lab. Nothing else needs hardware.

```sh
export TC=/path/to/fpgatoolchain                # yosys, nextpnr-xilinx, prjxray
bdc/frontend.sh collatz                         # C -> Dynamatic -> handshake MLIR
research/tools/suite/suite_one.sh collatz 1     # size, route, trim and judge, placement seed 1
python3 -m pytest bdc/                          # backend unit tests
```

A numbered flow version is `suite_one.sh` with the environment line of its farm request
(`research/cluster/requests/suite13t_s5a_vNN_*.sh` on `claude/research`).

## How this was made

One person directed it; nearly all of the code and experiments are by Claude agents. Since October they have run on
their own, each on its own branch: a research agent that designs experiments and runs them on a Slurm cluster, an auditor that rechecks its claims, a
formal agent that proves the compiler's rewrites in Lean, an agent that patches nextpnr, and a board agent that runs
every bitstream on the EBAZ4205. Each keeps a notebook (`JOURNAL.md`) on its branch, including the wrong turns.

## Related work

Bundled data on commercial FPGAs has been done before, mostly under low-power and network-on-chip design rather than
high-level synthesis:

- Bhardwaj et al., [*Towards a Complete Methodology for Synthesizing Bundled-Data Asynchronous Circuits on
  FPGAs*](http://www.cs.columbia.edu/~luca/research/bhardwaj_ISLPED19.pdf), ISLPED 2019. Two-phase Mousetrap pipelines
  on Virtex-7 through Vivado, with matched delays held by manual placement constraints.
- [*EDA-oriented FPGA Circuit Design Method for Four-phase
  Bundled-data*](https://www.jstage.jst.go.jp/article/ipsjjip/31/0/31_495/_pdf), IPSJ JIP 31. Four-phase on commercial
  FPGAs with automated constraints and delay adjustment; the closest relative of our trim step.
- Moreira et al., [*A Bundled-Data Asynchronous Circuit Synthesis Flow Using a Commercial EDA
  Framework*](https://www.inf.pucrs.br/~calazans/publications/2015-DSD_ACSD.pdf), DSD 2015. ASIC, but the same
  relative-timing problem.
- [*Yak: An Asynchronous Bundled Data Pipeline Description Language*](https://arxiv.org/pdf/2308.04189).

What differs here: the input is C through a dataflow compiler rather than hand-written HDL, the toolchain is open
end to end, there are no manual placement constraints, every delay is sized automatically after routing, and the
baseline is a dynamically scheduled HLS compiler. That last point matters: dynamic scheduling already takes the
variable-latency advantage asynchronous circuits are usually credited with.
