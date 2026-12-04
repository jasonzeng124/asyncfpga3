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
- **It is about as fast as Dynamatic overall, and the spread is wide.** Per loop iteration, with both compilers'
  circuits timed by the same delay model at this board's measured delay band, ours take 0.94x as long as Dynamatic's
  (geometric mean over 37 distinct circuits). Where Dynamatic needs several clock cycles per iteration we are up to
  3x faster. On loops it runs at one iteration per clock we are 1.5x to 2.6x slower. The 0.94 flatters us
  somewhat; see [Against Dynamatic](#against-dynamatic).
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

Both sides are compiled from the same C, placed and routed with nextpnr-xilinx, and timed by the same delay model at
the delay band this board measured. Dynamatic's time per iteration is its static clock period times its simulated
cycles per iteration. The ratio is ours over Dynamatic's: below 1 means ours is faster.

| Dynamatic's cycles per iteration | kernels | ours / Dynamatic |
|---|---|---|
| 5 or more (memory, multiplies, dividers) | 20 | 0.34 to 1.07 |
| about 2 to 3.5 | 7 | 0.58 to 2.10 |
| 1 | 11 | 1.48 to 2.58 |
| geometric mean, 37 distinct circuits | | **0.94** (0.985 with both at prjxray's slowest corner) |

<details>
<summary>Every kernel (flow v16)</summary>

| kernel | Dynamatic cycles / iter | ours / Dynamatic |
|---|---|---|
| digitdiv | 40.0 | 0.34 |
| digitsum | 40.0 | 0.34 (same circuit as digitdiv, counted once in the mean) |
| sumi3_mem | 9.99 | 0.34 |
| mul_example | 9.91 | 0.40 |
| horner | 5.00 | 0.43 |
| memsum | 5.98 | 0.43 |
| dot2 | 5.98 | 0.45 |
| share_test_1 | 6.00 | 0.45 |
| iterative_sqrt | 9.98 | 0.47 |
| gather | 6.98 | 0.49 |
| vector_rescale | 6.00 | 0.49 |
| share_test_2 | 8.92 | 0.55 |
| fir | 6.00 | 0.57 |
| branchloop | 3.44 | 0.58 |
| ipow | 5.00 | 0.61 |
| if_convert | 6.00 | 0.64 |
| while_loop_3 | 5.00 | 0.71 |
| iir | 6.00 | 0.82 |
| nested_loop | 6.00 | 0.96 |
| video_filter | 5.93 | 1.04 |
| single_loop | 6.00 | 1.07 |
| if_loop_2 | 1.99 | 1.11 |
| if_loop_1 | 1.99 | 1.17 |
| binary_search | 3.02 | 1.32 |
| collatz | 1.00 | 1.48 |
| loop_path | 2.00 | 1.50 |
| collatz64 | 1.00 | 1.69 |
| iterative_division | 1.00 | 1.69 |
| lfsrfind | 2.00 | 1.72 |
| fold64 | 1.00 | 1.78 |
| twoloops | 1.00 | 1.79 |
| xorshift | 1.00 | 1.96 |
| countloop | 1.00 | 2.00 |
| varshift | 1.00 | 2.02 |
| sqrtsub | 1.00 | 2.05 |
| image_resize | 1.97 | 2.10 |
| quadrec | 1.00 | 2.30 |
| fill | 1.00 | 2.58 |

Source: `research/data/suite/headline_v16/v16final_corner_namefix.md` on `claude/research`, column "both measured".
isprime and stencil_2d are left out of every mean because the two sides' per-iteration figures time different loops.

</details>

What to keep in mind when reading these numbers:

- **The static period is pessimistic for Dynamatic.** On the board, Dynamatic's collatz ran at 133 to 148 MHz on four
  routes, 1.3x to 1.5x faster than its static period and 1.05x to 1.20x faster than our simulation predicted for it.
  Our own collatz has less hidden room (above). A comparison with each design at the edge where it starts failing,
  in the same simulation, is running on the build farm now.
- **Dynamatic uses its default buffer placement** (on-merges), not its MILP placement, which may be faster.
- **Only collatz ran on the board for both sides.** Every other Dynamatic number is simulated.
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
  mean over 20 kernels; countloop -36%, quadrec -34%, xorshift -29%). It is being made the default. On collatz, whose
  exit depends on the data, a predicated unroll (both steps computed, one exit test) measured 9.89 ns per iteration at
  x2 and 8.01 at x4. Dynamatic can unroll the same source and is expected to gain about as much; that is not measured
  yet.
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
