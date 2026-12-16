# Dynamatic's collatz at its edge, on the board: the bench, and its routed GLS on the same routes

**RESULT (board item 64, claude/board 45e1f95cde, results/2026-12-03-item64-dynamatic-collatz-edge; 2026-12-03 13:07-13:38
UTC, ring 0.9243 before and after).** The bench works on all four seeds (DYNEDGE_PASS x4, 330 / 330 calls at 66.67 MHz
before and after each sweep; the negative control fails on call 5 only, as required; every rebuild at the GLS'd fasm).
**Silicon's edge (highest all-right grid point / lowest failing): 148.15 / 152.38, 133.33 / 142.86, 142.86 / 148.15,
133.33 / 142.86 MHz (s1-s4)** against the GLS's 123.5 / 124.8 / 123.8 / 126.6 MHz and the predicted grid points
121.21-125.00: **edge / GLS edge 1.20 / 1.07 / 1.15 / 1.05 (mean 1.12), edge / STA 1.39 / 1.37 / 1.49 / 1.32 (mean
1.39).** Every first failure is a hang, never a wrong answer (wrong = 0 at every frequency), as predicted. So the routed
GLS at the measured band is PESSIMISTIC for a clocked design's edge by 5-20 % on this die (for our own circuits' per-call
time it is 1-2 % pessimistic: research/data/corner/measband_v16/), and the static column undersells Dynamatic's collatz
by ~1.4x at the knife edge. Why the GLS edge is low by that much is not established (the edge is a max over paths, which
a per-call average is not; the band of the cells on collatz's worst path -- CARRY4 0.365, FF 0.40 -- is the first
suspect). The grid steps are 3-7 %, so each edge is known to one step.

(research subagent "dynb", 2026-12-03; tools in research/tools/dynsil/board/, scratch in /tmp/bot/runs/dynb/; built on
research/data/dynsil/README.md, whose last section asked for this)

**Question.** The headline puts Dynamatic's side at its STATIC period (dyn_sta.py at the board's measured band).
research/data/dynsil/ found, in our routed GLS, that Dynamatic's collatz computes right well below that period (0.77 x STA
on its 4 routes). Whether silicon does too decides whether our flow is faster or slower than Dynamatic. This is the bench
that asks silicon: the same circuit on a clock xsdb can sweep, every answer checked against the C, the actual clock
measured in the PL -- and the GLS of the SAME four bitstreams, swept the same way, so the board can say whether the GLS
edge is right.

## Result: the routed GLS's edge on the four routes (the board has NOT run this yet)

Four placer seeds of one bench. nextpnr sha256 6e5d224472232d5d on every route (cells/verify/toolchain.sh PASS before
each build; `--seed S --freq 250`). GLS (gls_build.sh): the netlist decoded from the bits, prjxray delays at the
measured band (LUT / routing 0.2305, CARRY4 0.365, MUXF7 / F8 0.32, FF 0.40), the fid flop with its aperture noise (META
seed), FCLK0 100 MHz, FCLK1 a plusarg. 33 calls: col18.hex's 17 and col_wide.hex's 16. Each result is checked against
the C, each cycle count against the estimator, and the PL frequency counter at every period.

- **Edge**: the shortest FCLK1 period at which every call is right at META seeds 0, 1 and 2, with every longer period
  swept also right (25 ps steps near it).
- **First fail**: the next step down.
- **STA**: research/tools/dynsil/dyn_sta.py at the same band on the same SDF, kernel-domain (K->K) paths only (sta_dom.py).

| seed | nextpnr kernel clock | nextpnr host clock | STA K->K at the band | STA wrapper-only / host | GLS edge | first fail | edge / STA |
|---|---|---|---|---|---|---|---|
| 1 | 12867 ps (77.72 MHz) | 174.37 MHz | 9355 ps (106.9 MHz) | 5927 / 4229 ps | **8100 ps (123.5 MHz)** | 8075 ps | 0.866 |
| 2 | 13725 ps (72.86 MHz) | 168.46 MHz | 10283 ps (97.3 MHz) | 6596 / 4779 ps | **8010 ps (124.8 MHz)** | 7985 ps | 0.779 |
| 3 | 14081 ps (71.02 MHz) | 174.83 MHz | 10465 ps (95.6 MHz) | 6239 / 4271 ps | **8075 ps (123.8 MHz)** | 8050 ps | 0.772 |
| 4 | 12970 ps (77.10 MHz) | 180.60 MHz | 9881 ps (101.2 MHz) | 6370 / 4161 ps | **7900 ps (126.6 MHz)** | 7885 ps | 0.800 |
| mean (range) | 13411 (12867-14081) ps | | 9996 (9355-10465) ps | | **8021 (7900-8100) ps; 124.7 (123.5-126.6) MHz** | 7999 (7885-8075) ps | **0.804 (0.772-0.866)** |

Other STA figures for the same routes: nextpnr's own SDF gives 12866 / 13724 / 14081 / 12971 ps; SLOW_MAX gives
17084 / 18674 / 19036 / 18030 ps; the measured band in dyn_sta's dyn_corner mode gives 9320 / 10245 / 10430 / 9847 ps
(edges.tsv).

| seed | fasm md5 | bitstream md5, sync word on (bitmd5.py) | sdf md5 |
|---|---|---|---|
| 1 | e0efc16f9662d5872e73a938a7987049 | a7755a80b884c4255815bc7a2d373c9d | 5b70827ae70a0a6c57ce3b97a946e882 |
| 2 | c3ead2daf397f411b4f069ac7c205868 | 7631d30aa72f9f239c2af141c94f2b44 | fbabd73d6d742c2fc9808e5d7c6bf409 |
| 3 | 3af280efa8527f2838e86991bacf388f | 660402afdf75fd0fc87bbb29b492ff29 | 35ac14b6d1f387207633df1b88d9dede |
| 4 | 1dabd349e2844d85684727ac1fecaca5 | ee053780adb45cddc93bd87908a9aa90 | 6b7cc25d3916660f432dfd00d865879a |

- **In the GLS, Dynamatic's collatz computes right at 0.80 x its static period on these routes (range 0.77-0.87).**
  That is 1.59-1.74 x the clock nextpnr reports for it. research/data/dynsil/ found 0.77 on its own four routes.
  Seed 1's 0.866 comes from one call: seed 1's edge is set by call 27 alone (n = 0x1fe4accc, one of col_wide.hex's).
  - It hangs from 8075 ps down. The other 32 calls pass down to 7670 ps (META 0), and 16 of 33 fail at 7480 ps.
  - Without call 27, seed 1 would sit at 0.80-0.82.
  - Run alone, call 27 fails at 8050 ps and passes at 8150 ps, so the failure comes from its own path, not from what
    ran before it.
- **Near the edge, every failure is a HANG, never a wrong answer.**
  - The kernel stops: STATUS's DONE never toggles, and the wrapper's cycle count stops at 1.
  - Which calls hang changes with the META seed. Seed 2 at 7985 ps: calls 21 and 25 at META 0, call 2 at META 1,
    calls 25 and 29 at META 2.
  - Wrong results appear only at or below 5150 ps, about 0.55 x STA: seeds 1, 2 and 4 at 5150 / 5140 / 4940 ps, and
    none on seed 3 down to its lowest period, 5230 ps.
  - The board script counts wrong answers and hangs separately, and fails a frequency for either.
- **The edge is a band about 2 % of the period wide (150 ps), not a point.**
  - Seed 4: at META 0 it fails at 7810-7885 ps, where META 1 and 2 pass, and it passes again at 7760-7785 ps.
  - Seed 3: one call fails at 8000-8050 ps at some META seeds.
  - The band is about a third of a board grid step.
- **The reference and the frequency counter held throughout.**
  - At the reference (15000 ps = 66.67 MHz, the board's): 33 / 33 on all four seeds.
  - The PL frequency counter read the commanded FCLK1 on all 296 GLS runs (freq_ok = 1, edge and prediction sweeps),
    including 0.5 x STA.

## The bench (research/tools/dynsil/board/board_wrap.py; one generator, any scalar Dynamatic kernel)

- **Kernel domain, FCLK1 -> BUFG `bufg_fclk1` (net `clk`), swept.** Dynamatic's collatz exactly as research/tools/dynsil/
  build.sh makes it (dynamatic-opt on-merges buffers ... lower-handshake-to-hw; hw.mlir md5 c51ac076d954c3bb604f0fd7937b3417
  = research/data/suite/dynamatic/routed/collatz/hw_mlir_md5.txt; dyn_export.py; dyn_vsim.py 17 / 17 against the
  estimator), inside dynsil_wrap.py's drive, unchanged: argument registers, every input valid from the first cycle and
  held until taken, every output always ready (a register), rst held 3 cycles before each call and between calls, the
  result captured into a register when taken, cycles counted from 1 to the cycle the last output is taken. Plus a
  free-running 24-bit counter, Gray-coded.
- **Host domain, FCLK0 -> BUFG `bufg_fclk0` (net `hclk`), 100 MHz, never changed.** An AXI3 slave on M_AXI_GP0 in
  cells/hw/gen_bench.py's bridge style (single beats, AWID / ARID echoed, async reset on ARESETN), the read data
  REGISTERED in this domain, and the frequency counter's window: FWIN FCLK0 cycles (2^20 on the board = 10.5 ms) between
  two samples of the synchronized Gray count -> FCOUNT (+-1 count).
- **Crossings, nothing timed between the domains** (CLAUDE.md: a synchronizer, not a delay): KRST (host register, 1
  from reset) -> 3 flops = the kernel domain's synchronous reset; GO (a toggle per write) -> 2 flops + 1 for the edge;
  ARGk (host registers) -> loaded into the kernel's argument registers only on the GO edge, written before GO toggles;
  done_t (a toggle per finished call) -> 2 flops; the Gray count -> 2 flops per bit; RESULT / CYCLES / KSTAT / KARGk ->
  the AXI read-data register, read only after DONE was seen, when the kernel FSM is idle and holds them.
- **Register map** (0x40000000 +): 0x00 CTRL [0] KRST; 0x04 GO (write toggles); 0x08 / 0x0C ARG0 / ARG1; 0x10 STATUS
  [0] DONE (synchronized) [1] GO [2] KRST [3] FBUSY [4] FDONE; 0x14 / 0x18 RESULT lo / hi; 0x1C CYCLES; 0x20 KSTAT;
  0x24 / 0x28 KARG0 / KARG1 (what the kernel took); 0x2C FWIN; 0x30 FCTL (write: start; read [1] FDONE); 0x34 FCOUNT;
  0x38 META {nwords, result width, B0}; 0x3C MAGIC 0xDB0A0001.
- **Route** (route.sh): research/tools/dynsil/build.sh's recipe, unchanged: yosys synth_xilinx -flatten -nosrl -nolutram
  -nobram -noclkbuf; nextpnr-xilinx --ignore-loops --freq 250 --timing-allow-fail --seed S (dyn_route.sh's flags;
  --freq covers both clocks), --sdf / --fasm, cells/verify/fasm_audit.py PASS, prjxray fasm2frames + xc7frames2bit.
  cells/verify/toolchain.sh passed before every build: nextpnr sha256 6e5d224472232d5d (all patches of
  patches/README.md; each seed's toolchain.txt). 754 LUTs, 753 flops (428 kernel domain: 235 Dynamatic's, 193 the
  wrapper's; 325 host).

## The board script (research/tools/dynsil/board/xsdb_dynedge.tcl)

xsdb_bench_vec.tcl's board steps (catch CPU0 in the BootROM, memmap, fpga -f, FCLK0 = IO PLL / 10, level shifters, PL
resets released), then: the three PLL control registers and PLL_STATUS READ, each PLL's frequency = PS_CLK 33.333333 MHz
x FDIV (BYPASS_FORCE: PS_CLK); every FCLK1 setting (SRCSEL IO / ARM / DDR, DIVISOR0 x DIVISOR1 in 1..63 each, one per
distinct kHz) in [85, 170] MHz; the reference = the highest reachable <= 70 MHz. Fields checked against Linux
drivers/clk/zynq/clkc.c (FPGAn_CLK_CTRL = 0xF8000170 + 0x10 n: SRCSEL [5:4] {IO, IO, ARM, DDR}, DIVISOR0 [13:8],
DIVISOR1 [25:20]; PLL lock bits ARM 0 / DDR 1 / IO 2; BYPASS_FORCE [4]) and this board's bench facts
(IO_PLL_CTRL 0x1e008 = FDIV 30, ARM_PLL_CTRL 0x28008 = FDIV 40, PLL_STATUS 0x3f: hw-docs/ref/zynq/xsct_knapsack.tcl,
xsdb_arm.tcl; DDR's FDIV is not recorded there -- read at run time). With IO 1000, ARM 1333.33, DDR 1066.67 MHz (DDR
assumed FDIV 32) the sweep has 16 frequencies: 88.89 90.91 95.24 96.97 100.00 102.56 106.67 111.11 118.52 121.21 125.00
133.33 142.86 148.15 152.38 166.67 MHz, reference 66.67 MHz (IO / 15) -- steps of 2-8 %, 7 % around the edge (the limit
the dynsil README foresaw; the DDR PLL, unused while CPU0 sits in the BootROM, could be re-programmed for ~1 % steps --
not done here).
Per frequency: KRST = 1, FPGA1_CLK_CTRL written (SLCR unlocked) and read back, FCOUNT over 2^20 FCLK0 cycles ->
fmeas, KRST = 0, then every call REPS times (default 10: 330 calls): ARG0, GO, STATUS polled until DONE toggles (else
HANG after 20 polls and a KRST pulse), RESULT, CYCLES, KARG0 -- right iff result = the C's, cycles = the estimator's and
KARG0 = the argument. Reference before and after the sweep; the climb stops after 3 frequencies with no call right.
Output: one `DYNEDGE seed=S fnom= fmeas= right=a/b wrong=c hang=d dev_ppm= src= d0= d1= ctrl= period_ps= [CLKBAD]`
line per frequency (CLKBAD: fmeas > 1 % off fnom or the register read back wrong; excluded from the edge), `DYNBAD` lines
for the first wrong calls of a frequency, `DYNEDGE_SUMMARY seed=S edge_mhz=<highest fnom with it and every lower one
all right> highest_allright_mhz= lowest_fail_mhz= ...` and the pass line: **`DYNEDGE_PASS`** iff the reference had every
call right, before and after, and fmeas within 1 % of fnom (exit 0); else `DYNEDGE_FAIL seed=S reason=...` (exit 1).
The edge is the measurement, not a pass / fail.

## Checks (all done before any board run; the records are in this directory)

1. **Toolchain.**
   - cells/verify/toolchain.sh passed before every build and every rebuild: nextpnr sha256 6e5d224472232d5d, the
     patch set of patches/README.md (sS/toolchain.txt).
   - Every route used `--freq 250`. nextpnr's Fmax is quoted, never its PASS.
   - cells/verify/fasm_audit.py PASS on every route.
2. **Kernel.**
   - hw.mlir md5 is c51ac076d954c3bb604f0fd7937b3417, the headline's (src/hw_mlir_md5.txt).
   - dyn_vsim.py gives 17 / 17 against the estimator.
3. **Expected values, from the C.**
   - Results: vec.exp = research/tools/dynsil/oracle.sh, the C compiled and run, on vec.hex.
   - Cycles: Dynamatic's estimator for the 17 suite calls (its own status ok). For the 16 wide calls, the estimator's
     own fit, cycles = C result + 2 (worst residual 0). est_all.txt marks each line.
4. **Zero-delay RTL of the whole board design** (the PS7 RTL model, an AXI master on FCLK0, FCLK1 at 10000 and 7300 ps).
   - 33 / 33 right with the expected cycles, and DYNFREQ ok, on all four seeds (sS/rtl_summary.txt).
   - The four seeds route the same dynb_top.v (collect.sh checks this).
5. **Routed GLS gates**, all four seeds (sS/gls_provenance.txt):
   - the netlist decoded from the bits (fasm2net --ps7) is EQUIVALENT;
   - sanitize_names renamed 0 cells;
   - 0 nocell arcs (xray_delay) and 0 lost arcs (fasm2net);
   - ANNOTATE_DONE with 0 SDF warning or error lines.
6. **Negative controls** (negctl/s1_negctl.txt), on seed 1's reference run:
   - judge.py --flip 27 and --flip 3 each FAIL with exactly that call wrong.
   - FCLK1 at 0.5 x STA (4680 ps) FAILs: 2 / 33 right, while the frequency counter is still right (2188 counts for
     2188.03 expected). The failure is the kernel's, not the clock's.
7. **The board script against its mock** (test_dynedge.sh: 17 / 17 OK, also against the committed dynedge_vec.tcl).
   - Every case that must FAIL does: every answer wrong; FCLK1 5 % off; FCLK1 dead; wrong MAGIC; flip 5, which gives
     exactly call 5 wrong at the reference.
   - FCLK1 0.8 % off passes.
   - The FPGA1_CLK_CTRL writes equal an independent enumeration. Each write is made with the SLCR unlocked and KRST = 1.
   - With the arguments `1 85 85 70 5` (the item's board negative control), the mock prints DYNEDGE_FAIL, exit 1, and
     reports exactly call 5 wrong in both reference runs.
8. **Clock-domain crossings** (cdc_check.py on each routed JSON; sS/cdc.txt): CDC PASS on all four.
   - Every flop fed from the other domain is either a first-stage synchronizer fed by a single flop, or a held register
     whose cross-domain sources are registers the protocol holds stable.
   - PS7's AXI inputs see host flops only.
   - Negative controls (negctl/cdc_variants.txt), each a one-line change to dynb_top.v that was then routed:
     - STATUS reads done_t through a single flop: CDC FAIL.
     - The kernel FSM reads a host register combinationally: CDC FAIL, 36 problems.
   - Domain STA at the band: kernel -> host 1.86-2.31 ns and host -> kernel 0.87-1.07 ns. All of these paths end at
     synchronizer first stages or held registers; none is a timed crossing.
9. **Host domain.** nextpnr gives 168-181 MHz against the 100 MHz it runs at; STA at the band gives 4.16-4.78 ns of
   10 ns.
10. **Reproducibility.**
    - Seed 1 rebuilt in place is byte-identical: fasm, SDF and routed JSON.
    - rebuild.sh re-routed all four seeds from the committed sources (src/, from a different path): REBUILD OK, with the
      same fasm and the same bits from the sync word on.
    - BIT OK on all four: the committed .bit files are the bits the GLS ran on.

## What it does not show

- **The GLS has no margin of any kind** (as research/data/dynsil/: one band for every arc, no within-die scatter, no
  clock jitter -- the board's FCLK1 comes from a PS PLL through an integer divider and carries its jitter, which the
  GLS's ideal clock does not; odd divisors may not give a 50 % duty cycle, the GLS's clock has one; setup / hold are
  nextpnr's chipdb numbers, the fid flop's aperture noise is a model). A board edge one grid step (7 %) below the GLS's
  is within what these could do; two steps or more is the GLS being wrong for these circuits.
- **The grid is coarse**: 7 % between 121.21, 125.00 and 133.33 MHz. The board can place the edge between two grid
  points, the GLS to 25 ps; the comparison is "is silicon's first failing grid point the GLS's".
- **Only these 4 routes, of this wrapper, of collatz**: the board wrapper moves the placement (nextpnr's kernel period
  here 12.9-14.1 ns against the dynsil routes' 15.1-15.4 and the headline's dyn_wrap.py 13.8); what transfers to the
  headline is the ratio edge / STA, as before -- and only if silicon confirms the GLS here.
- **The edge depends on the vectors** (seed 1's is set by one call alone, call 27, one of col_wide.hex's; without it seed 1 would sit at 0.80-0.82): the board runs the same 33 calls; a call with a slower sensitized
  path would move both.
- **Operating mode**: one call at a time, outputs always ready, rst between calls (the estimator's cycle counts assume
  it); back-pressure would make the TEHB paths STA reports live.
- **PS_CLK** is taken as 33.333333 MHz; fmeas / fnom does not depend on it (one crystal), the absolute MHz do (its
  tolerance, typ. 50 ppm).
- The board's operating point (temperature) moves its delays by up to ~8 % (BOARD-QUEUE 2026-11-29 note): the ring
  ratio in the same session says where it was.

## PREDICTION (written 2026-12-03 07:56 UTC, before any board run; from predict.sh's GLS at the board's own frequencies)

The GLS edge per seed:
- **s1 123.5 MHz** (8100 ps)
- **s2 124.8 MHz** (8010 ps)
- **s3 123.8 MHz** (8075 ps)
- **s4 126.6 MHz** (7900 ps)

That is a mean of 124.7 MHz, 0.80 x the STA at the band.

The board can only land on its grid. predict.sh ran the GLS at exactly those periods, at META 0, 1 and 2 (sS/predict.tsv):

| seed | <= 118.52 MHz | 121.21 MHz (8250 ps) | 125.00 MHz (8000 ps) | 133.33 MHz (7500 ps) | 142.86 MHz | predicted `edge_mhz` / `lowest_fail_mhz` |
|---|---|---|---|---|---|---|
| 1 | PASS 3/3 | PASS 3/3 | 1/3: call 27 hangs -> **FAIL** (the board runs it 10 x) | FAIL (20 calls) | (FAIL) | **121.2121 / 125.0000** |
| 2 | PASS 3/3 | PASS 3/3 | PASS 3/3 (15 ps from the GLS's first failure: a coin toss) | FAIL (11 calls) | (FAIL) | **125.0000 / 133.3333** |
| 3 | PASS 3/3 | PASS 3/3 | FAIL 0/3 (calls 4, 31 hang) | FAIL (12 calls) | (FAIL) | **121.2121 / 125.0000** |
| 4 | PASS 3/3 | PASS 3/3 | PASS 3/3 | FAIL 0/3 (calls 0, 4, 16 hang) | FAIL (16 calls) | **125.0000 / 133.3333** |

Notes on the table:
- "<= 118.52": every period swept above the edge passed, at every META seed (that is how the edge is defined).
- "(FAIL)": not run by predict.sh, and below periods that already fail.

Also predicted:
- The reference, 66.67 MHz, is right on every call before and after the sweep on all four seeds (DYNEDGE_PASS).
- |dev_ppm| <= 5 at every frequency, because FCLK0 and FCLK1 come from the same PS_CLK through integer dividers.
- The first failures are hangs, not wrong answers.

The prediction is made under these conditions:
- The PLLs this board's records give: IO FDIV 30 and ARM FDIV 40. DDR is assumed to be FDIV 32; the script reads it.
- The band of the 2026-11-29 night (item 36). The die moved 7.7 % between August and that night, so read the edge
  against the ring ratio of the same session.

## BOARD-QUEUE item (ready to paste)

```
## 2026-12-03: item 64 -- Dynamatic's collatz at its edge on silicon: four routes swept in FCLK1 frequency, against the routed GLS's edge on the same bits
The headline times Dynamatic at its STATIC period (dyn_sta.py at the measured band). In our routed GLS, Dynamatic's
collatz computes right well below that period: 0.80 x STA on these four routes (0.77-0.87), 124.7 MHz mean against
STA's 100 MHz. Whether silicon does too decides which of the two the Dynamatic column should use. The bench
(research/data/dynsil/board/README.md):
- Dynamatic's routed collatz (hw.mlir md5 c51ac076) runs on PS7 FCLK1, which the script sweeps over every
  IO / ARM / DDR PLL integer divisor in 85-170 MHz.
- An AXI-lite slave runs on FCLK0 at a fixed 100 MHz. The two domains cross through synchronizers only.
- A PL counter measures the actual FCLK1.
- Every call's result is checked against the C, and every cycle count against Dynamatic's estimator.
- The same four bitstreams were swept in the routed GLS, so the board says whether the GLS edge is right.
Routes: nextpnr 6e5d224472232d5d (the installed toolchain), `--freq 250`, seeds 1-4. Committed bits are in
research/data/dynsil/board/sS/dynb_top.bit. Their md5 from the sync word on is in sS/md5.txt `bit_from_sync`:
s1 a7755a80, s2 7631d30a, s3 660402af, s4 ee053780.

64. **Dynamatic's edge on the board** -- one session (its length not measured: JTAG-bound, 330 calls per frequency, ~20
    frequencies per seed, ~7 accesses per call). From the repo root, at the commit that adds
    research/data/dynsil/board/:

        cells/verify/toolchain.sh                                  # must pass: sha256 6e5d224472232d5d
        research/tools/dynsil/board/test_dynedge.sh | tail -1      # the script against its mock: "test_dynedge: 17 / 17 OK"
        for S in 1 2 3 4; do research/tools/dynsil/board/rebuild.sh $S $HOME/runs/dynb_rb$S | tail -2; done
            # each seed: "BIT OK seed S" (the committed .bit is the GLS'd bits) and "REBUILD OK seed S"
            # (re-routed from research/data/dynsil/board/src/: the same fasm and bits).
            # BIT MISMATCH: do not program that seed.
            # REBUILD MISMATCH / FAILED with BIT OK: program the committed bit anyway, and say so.
        for S in 1 2 3 4; do cells/hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s$S/dynb_top.bit $S research/data/dynsil/board/dynedge_vec.tcl > $HOME/runs/dynb_s$S.log 2>&1; echo "s$S exit $?"; grep '^DYNEDGE' $HOME/runs/dynb_s$S.log; done
        # the script's own negative control, once, after the four runs (reference only, call 5's expected value flipped):
        cells/hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s1/dynb_top.bit 1 research/data/dynsil/board/dynedge_vec.tcl 1 85 85 70 5 > $HOME/runs/dynb_neg.log 2>&1; echo "neg exit $?"; grep -E '^DYN(EDGE|BAD)' $HOME/runs/dynb_neg.log

    Also run the August ring route in the same session (RO_FORCE=1) and paste its median ratio beside the result.
    **Pass: `DYNEDGE_PASS seed=S ...` and exit 0 for each of S = 1..4.** That means the bench works: at the reference
    (66.67 MHz, IO PLL / 15, 0.62-0.70 x the STA frequency, below nextpnr's own 71-78 MHz) all 330 calls are right
    before and after the sweep, and fmeas is within 1 %. **And the negative control must FAIL**: `neg exit 1`,
    `DYNEDGE_FAIL seed=1 reason="reference start 66.6667 MHz: 32/33 right; ...`, with DYNBAD lines for call=5 only.

    The measurement is each seed's `DYNEDGE_SUMMARY seed=S edge_mhz=... lowest_fail_mhz=...` and the per-frequency
    `DYNEDGE` lines. **Prediction (README, written before any run): edge_mhz / lowest_fail_mhz = 121.21 / 125.00 (s1),
    125.00 / 133.33 (s2), 121.21 / 125.00 (s3), 125.00 / 133.33 (s4).** The first failures are hangs, |dev_ppm| <= 5.
    Please send back $HOME/runs/dynb_s{1,2,3,4}.log, dynb_neg.log, the rebuild lines and the ring ratio.

    What the results would mean:
    - **Every seed at the predicted grid point, or one step (2-7 %) lower:** the GLS edge holds on silicon to the
      grid. Dynamatic's collatz runs right at ~0.8 x the static period, and the Dynamatic column can be re-timed with
      the edge.
    - **Two or more steps lower on any seed (s1 / s3 <= 111.11, s2 / s4 <= 118.52 MHz):** the GLS is optimistic for
      these circuits. The static column stays.
    - **Higher than predicted:** the GLS is pessimistic at that operating point; read it against the ring ratio.
    - **The first failures are wrong answers rather than hangs:** silicon fails a different path from the GLS's.
    - **DYNEDGE_FAIL:** the bench, not the kernel. Nothing about the edge can be read from that run.
```

## Files

research/tools/dynsil/board/: board_wrap.py (the bench generator), gen_host_board.py (the GLS / RTL host: an AXI3 master
on FCLK0, FCLK1 a plusarg, the xsdb script's register sequence), build.sh (Dynamatic -> export -> wrapper -> RTL check ->
route.sh), route.sh (synthesis, route, bitstream; used by build.sh and rebuild.sh), est_combine.py (expected cycles:
estimator + law), gls_build.sh (a copy of dynsil/gls_build.sh for this design), sweep.sh / edge.sh (copies of dynsil's,
domain STA and the frequency-counter column), sta_dom.py (dyn_sta.py by clock domain), cdc_check.py (crossings on the
routed netlist), predict.sh (the GLS at the board's own frequencies), gen_vec_tcl.py, xsdb_dynedge.tcl (the board
script), mock_xsdb_dynedge.tcl + test_dynedge.sh (the script against a mock, no board), rebuild.sh, bitmd5.py,
collect.sh.
research/data/dynsil/board/: this README; src/ (the Verilog every seed was routed from); vec.hex / vec.exp / est.txt /
est_all.txt / dynedge_vec.tcl (the calls, the C's answers, the expected cycles, the script's copy); s1-s4/ (dynb_top.bit,
md5.txt, route.txt, toolchain.txt, gls_provenance.txt, rtl_summary.txt, sta.txt, edge.txt, sweep_sorted.tsv, cdc.txt,
predict.tsv); edges.tsv; negctl/ (the negative controls' outputs).

Reproduce one seed (measured here: edge.sh ~45 min at DYNSIL_J=4, ~22 min at 8; predict.sh ~20 min at 4): `research/tools/dynsil/board/build.sh collatz DIR/collatz_sS S &&
research/tools/dynsil/board/gls_build.sh DIR/collatz_sS DIR/collatz_sS/gls && research/tools/dynsil/board/edge.sh
DIR/collatz_sS DIR/collatz_sS/edge && research/tools/dynsil/board/predict.sh DIR/collatz_sS DIR/collatz_sS/predict
0.88 1.12` (the range used here);
then `research/tools/dynsil/board/collect.sh DIR`.

Provenance note: seeds 2 and 3's first edge sweeps were run twice at once by mistake, so both copies wrote into
the same directories. Both were killed, the edge directories of seeds 2-4 were deleted, and those edges were re-run
from clean; the numbers above come from the clean runs. Seed 1's sweep had finished before the collision.
