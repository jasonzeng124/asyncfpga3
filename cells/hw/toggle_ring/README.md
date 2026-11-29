# toggle_ring: where this die sits in prjxray's RAMB18 clock-to-out and slice flip-flop band

Written 2026-11-29 for research (research/JOURNAL.md that day), on board item 36's pattern (cells/hw/carry_ring/).
Untrusted until a board run: everything below is simulation and construction checks.

**Rebuilt twice on 2026-11-29 (neither earlier pair was run).** claude/audit T201 found, before any run, that a
one-stage toggle ring's loop was about as long as its stage's clock pulse: the T1 flops' clock was low for -443 ..
+1038 ps at the band's corners, and s1's grp[5].ro[5] is dead in the GLS (the old bench ran group 0 only; nothing
checked pulse widths). The one-stage rings (T1, B1) got 17 lead-in LUTs, `toggle_pulse.py` checks every stage's clock,
the GLS runs all eight groups. On that second pair claude/audit T211 found the start race thin: a group's first edge
reached s1 grp[5].ro[7]'s first hold latch only +44 ps after the latch closed, at FAST_MIN. So each group's rings now
take their enable through 6 LUT1s and the latches directly, and `toggle_pulse.py` checks that race too. Sections "The
pulse" and "The start" below.

## Why
Board item 36 placed CARRY4 and MUXF7 in their band (0.37 / 0.36 and 0.32, 2026-11-29), and the sizing rule and the
draws now use it (flow v14). Two cell types every memory kernel's cycle runs through were never measured:
- **RAMB18E1**: rule C sizes each memory port's clock-to-out line (`uco`) so the acknowledge trails the RAM clock by
  at least `T_CO = 2454 ps` (cells/verify/tighten.py), and rule B its setup line against 566 / 737 / 532 ps -- prjxray's
  SLOW_MAX, at every corner. At the LUT band the board showed (x 0.23) the RAM's CLKARDCLK -> DOADO would be ~1.0 ns
  (0.585 + 0.23 x 1.869). The draws spread the RAM over [0.20, 1.0].
- **The slice flip-flop** (bd_mem_ff under BDC_MEM_FASTFALL=2; the harness's counters): never measured; the draws
  spread it over [0.20, 1.0], the sizing rule prices it at SLOW_MAX.
Memory ports are about 42 % of the memory kernels' critical cycles (median, flow v13's notes). No kernel latency can
place the RAM: in bundled data the acknowledge comes from the matched `uco` line, not from the RAM (formal A13's
argument for CARRY4). A ring through the RAM can.

## Design (`toggle_ro_top.v`)
hw/ro_many_top.v's instrument unchanged where the host depends on it (as carry_ro_top.v: BSCANE2 USER1, 48-bit DR,
TAG 0xA5, constants 8/9/10, sampler 12, group echo 13, control [3:0] addr [4] run [5] clear [9:6] group; 8 slots = 8
BUFG + 8 32-bit counters), **G = 8 groups x 8 slots = 64 rings**. Ring (g, b) has kind `KIND[(g+b)%8]` =
{L8, B1, T1, B2, T4, L16, B4, T8}: each kind once in every slot and once in every group, group 0 one of each.
Every ring closes through ro_many's NAND (`fb = ~(z & en)`).

| kind | loop | what it adds over the L rings |
|---|---|---|
| L8, L16 | fb -> 8 / 16 LUT1 buffers -> NAND | reference: pins x on this bitstream |
| B1, B2, B4 | fb -> 17 / 5 / 5 LUT1 -> 1 / 2 / 4 RAM toggle stages -> NAND | the RAM's CLKARDCLK -> DOADO once per stage |
| T1, T4, T8 | fb -> 17 / 5 / 5 LUT1 -> 1 / 4 / 8 flop toggle stages -> NAND | the flop's C -> Q once per stage |

**A toggle stage** turns every edge of its input into one edge of its output: `clk = a ^ delay8(a)` (a LUT2 XOR of
the input and a copy 8 LUT1 hops late: a pulse on every edge, its rising edge through the XOR's direct input); the
RAM (bd_mem's own configuration: TDP, x18, DOA_REG 0, WRITE_FIRST; address 0, write enables on, `DIADI[0] =
~DOADO[0]`) writes the inverse of what it shows and, write-first, shows it; the flop is an FDCE with `D = ~Q`. A hold
latch on a LUT (`p = en_n ? q : p`, bd_latch's form) follows the output while the group is parked, and the stage
output is `~(q ^ p)`: 1 while parked, one edge per toggle while running. So the parked ring is all ones and selecting
the group releases exactly ONE edge, whatever state the RAMs and flops were left in.

**The pulse.** A stage's clock is high for the delay line (8 LUT1 hops) after each edge of its input and low for the
rest of the ring's loop, until the next edge one loop later; a RAM's clock period is the loop. `toggle_pulse.py` reads
all three per stage from the route's prjxray SDF at the band's four corners (x, y in {0, 1}; every term is linear) and
requires high >= 1250 ps, low >= 1250 ps, RAM period >= 2576 ps. DS187 has no pulse-width row for the slice FF or the
block RAM; 1250 ps is its largest CLB row (distributed RAM, T_MPW_LRAM) and 2576 ps is F_MAX_BRAM_WF_NC at -1
(claude/audit's reading). The first pair failed it on every T1 ring (low -443 .. +1038 ps) and on one B1 (1103 ps).
With 17 lead-in LUTs on T1 / B1 the minimum over every stage and corner is high 1415 ps, low 2771 ps, RAM period
5046 ps (both routes of the third build; the second: 1542 / 2561 / 5288).

**The start.** Selecting a group raises `en`. Every stage's hold latch must close (en -> uenn -> the latch's select
pin) before the group's first edge reaches the latch's data pin, or that edge is swallowed and the ring never starts
(toggle_measure.py would see it "not turning" and exit 2). The NANDs take `en` through `EN_DLY` = 6 LUT1s (`en_d`), the
latches take it directly. `toggle_pulse.py` computes the race per stage, both paths from the en LUT's output, at the
band's four corners, and requires >= 500 ps: the second pair had +44 ps (s1) and fails; the third has >= 2943 ps.

**What a B ring times is the write-first path.** bd_mem's loads use the read path. prjxray has one CLK -> DO arc for
both; a read toggle needs RAM contents, and neither cells/gls/fid/fasm2net.py (it refuses any INIT feature: "RAMB18
configuration outside bd_mem's") nor the GLS RAM model (cells/gls/prims.v: memory starts at 0) handles them yet. Both
are under cells/gls, whose tree id keys the running flows' resume memos, so a read-path variant waits until no flow is
in flight. Until then the measured y is the band of the write-first CLK -> DO, and anything that prices loads on it
says so.

**Measured quantity.** Per ring the period is linear in the band: `P = LO + x R + yr B + yf F` (LO = FAST_MIN period,
R / B / F = SLOW_MAX - FAST_MIN span of LUT + wire + site-pip arcs / RAM CLK -> DO / flop C -> Q), exactly what
`cells/gls/gen.py` annotates under `GLS_SDF_FIELD=band GLS_SDF_BAND=x GLS_SDF_BAND_CELL=RAMB18E1_RAMB18E1=yr,SLICE_FFX=yf`.
`toggle_fit.py` fits x, yr, yf to the 64 measured periods (carry_fit.py's fit and criteria, B2 against B4 and T4
against T8 for the consistency test).

## Files
| file | what |
|---|---|
| `toggle_ro_top.v` | the design |
| `build.sh OUTDIR SEED [FREQ]` | carry_ring/build.sh's recipe, toolchain.sh first, `--seed`, `--freq` |
| `fullstack.sh BUILDDIR` | xray_delay -> fasm2net --bit -> fasm_equiv -> check_toggles -> toggle_predict --check-gen -> toggle_pulse; `GLS=1` adds the event GLS of all eight groups at eight band points (`GLS_PAR` at a time) and fails on a dead ring |
| `check_toggles.py` | every ring's stages present (routed names), every RAM decoded FROM THE BITS in bd_mem's configuration; fails on carry_ro_top's netlist (checked) |
| `toggle_predict.py` | ring walk on the prjxray SDF (the XOR's direct input; never the pulse-delay LUTs or the hold latch) -> per-ring LO / R / B / F (`predicted.tsv`); `--check-gen`, `--summary`, `--compare-gls` |
| `toggle_pulse.py` | every toggle stage's clock high / low time and every RAM's clock period at the band's four corners, against the limits (`pulse.tsv`); exit 1 below them |
| `toggle_gls.sh`, `tb_toggle.v` | event GLS (GLS_MODEL=fid) on the decoded netlist at one band point: one compile, one vvp run per group in `TOGGLE_GROUPS` (default all eight; the bench forces hold[9:6] as the board's JTAG sets it) |
| `toggle_measure.py` | board run: hw/ro_many_measure.py's harness (imported), readback checks, `measured.tsv`, then the fit |
| `toggle_fit.py` | the fit and its self-judging verdict; `--selftest x yr yf sigma [b_offset_ps]` on synthetic rings |
| `replay_test.py` | item 36's raw logs with synthetic counts of this design: toggle_measure.py end to end, offline |

## Builds and checks (2026-11-29, before any board run)
`TC=... cells/hw/toggle_ring/build.sh OUT SEED 100` then `GLS=1 GLS_PAR=3 cells/hw/toggle_ring/fullstack.sh OUT`. nextpnr
6e5d224472232d5d (toolchain.sh all ok, toolchain.txt in each dir), source md5 ae97e21f. 56 RAMB18E1, 104 toggle flops.
Board copies (bits and predictions committed before any run): `research/board/toggle/s1/`, `research/board/toggle/s2/`.

| route | seed / --freq | .bit md5 | predicted.tsv md5 | fasm_audit | bits vs routed JSON | check_toggles | toggle_pulse (min high / low / RAM period) | event GLS vs walk |
|---|---|---|---|---|---|---|---|---|
| s1 | 1 / 100 | 68bffb4b | b97cf799 | PASS | EQUIVALENT | PASS | PASS (1415 / 2955 / 5719 ps; start 2943) | 512 ring-runs (8 groups x 8 band points), 0 dead, AGREE (0 ps beyond 1 ps / arc) |
| s2 | 2 / 100 | 654b896f | dc05f1ce | PASS | EQUIVALENT | PASS | PASS (1449 / 2771 / 5046 ps; start 3004) | 512 ring-runs, 0 dead, AGREE (0 ps beyond 1 ps / arc) |
| second pair, withdrawn | 1, 2 / 100 | 63f90db4, 1cd9e70e | 6755d7ba, 5a017f85 | PASS | EQUIVALENT | PASS | **start race: s1 FAIL (+44, +230 ps), s2 887 ps**; pulses 1542 / 2561 / 5288 | 512 ring-runs each, 0 dead |
| first pair, withdrawn | 1, 2 / 100 | de0e9346, 7c9e9628 | b2583680, 7e712bef | PASS | EQUIVALENT | (16 rings with 5 lead-in LUTs: FAIL now) | **FAIL: 9 / 8 stages** (T1 low down to -443 ps) | group 0 only: AGREE; all groups (2026-11-29 evening): s1 grp[5].ro[5] DEAD at FAST_MIN |

The band points of the GLS: FAST_MIN, SLOW_MAX and (x, y) = (0.288, 0.2), (0.288, 0.6), (0.288, 1.0), (0.22, 0.2),
(0.23, 0.35) (2026-11-29's measured LUT band with a RAM / FF guess), (0.2, 0.2).

- **Walk** (toggle_predict.py, s1 medians over the 8 placements of each kind): the RAM adds 3738 ps per B stage per
  period (2 x (2454 - 585)), so B1 / B2 / B4 move 13 / 31 / 38 % between y 0.2 and 1.0 (x 0.288; B1 25 % on the first
  pair, before its 12 extra lead-in LUTs); the flop adds 424 ps per T stage, T1 / T4 / T8 move 2 / 8 / 9 %. `--check-gen`: gen.py's own SDF reading gives the same periods (0 ps
  beyond rounding) at three (x, y) points, on both routes.
- **Event GLS** of all eight groups (every ring) on the netlist decoded from the bits, GLS_MODEL=fid, at the eight
  band points above: every ring oscillates and its period equals the walk's within 1 ps per arc (FAST_MIN and
  SLOW_MAX to the ps): gls.tsv, gls_vs_walk.txt.
- **Fit self-test** (`toggle_fit.py PRED --selftest x yr yf 0.01`, synthetic rings with 1 % scatter): recovers yr to
  +-0.01 and yf to +-0.03 (first pair: pulls over 30 noise seeds sd 1.12 / 0.91). **Negative control** (`... C`: an
  unmodelled C ps on every B ring): FAILS on the slope-fit criterion for C >= 650 on both routes; C = 600 PASSES with
  yr biased +0.06, C = 500 with +0.045 (on the first pair 500 failed, by 0.005). So a fixed cost up to ~600 ps per B
  ring is not seen and lands in yr; criteria unchanged.
- **The construction check can fail**: check_toggles.py on carry_ro_top's routed netlist reports 48 of 64 rings wrong,
  exit 1.
- **The board-side script end to end, offline** (`replay_test.py`: board item 36's own raw group logs -- the same
  instrument, so constants, echo, liveness samples, poison reads and windows are real -- with every COUNT replaced by
  the count a ring of this design would give at a planted band; then `RO_OFFLINE=1 toggle_measure.py`): s1 at x 0.23 /
  RAM 0.35 / FF 0.40, 0.5 % scatter -> fit 0.229 / 0.35 / 0.41, PASS, exit 0; s2 at 0.25 / 0.50 / 0.30, 1 % scatter ->
  0.248 / 0.51 / 0.33, PASS, exit 0 (first pair: 0.229 / 0.35 / 0.41 and 0.249 / 0.49 / 0.29). **Negative:** item 36's
  real carry-ring counts fed to this design -> "49 ring(s) outside every band position", exit 2.
- Two dead ends on the way, kept in the source comments: a slice LDCE as the hold latch left one constant SR sink
  unroutable (the const-sinks patch refused the bitstream); a read toggle needs RAM contents that fasm2net refuses.
