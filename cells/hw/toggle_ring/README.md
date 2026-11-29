# toggle_ring: where this die sits in prjxray's RAMB18 clock-to-out and slice flip-flop band

Written 2026-11-29 for research (research/JOURNAL.md that day), on board item 36's pattern (cells/hw/carry_ring/).
Untrusted until a board run: everything below is simulation and construction checks.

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
| B1, B2, B4 | fb -> 5 LUT1 -> 1 / 2 / 4 RAM toggle stages -> NAND | the RAM's CLKARDCLK -> DOADO once per stage |
| T1, T4, T8 | fb -> 5 LUT1 -> 1 / 4 / 8 flop toggle stages -> NAND | the flop's C -> Q once per stage |

**A toggle stage** turns every edge of its input into one edge of its output: `clk = a ^ delay8(a)` (a LUT2 XOR of
the input and a copy 8 LUT1 hops late: a pulse on every edge, its rising edge through the XOR's direct input); the
RAM (bd_mem's own configuration: TDP, x18, DOA_REG 0, WRITE_FIRST; address 0, write enables on, `DIADI[0] =
~DOADO[0]`) writes the inverse of what it shows and, write-first, shows it; the flop is an FDCE with `D = ~Q`. A hold
latch on a LUT (`p = en_n ? q : p`, bd_latch's form) follows the output while the group is parked, and the stage
output is `~(q ^ p)`: 1 while parked, one edge per toggle while running. So the parked ring is all ones and selecting
the group releases exactly ONE edge, whatever state the RAMs and flops were left in.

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
| `fullstack.sh BUILDDIR` | xray_delay -> fasm2net --bit -> fasm_equiv -> check_toggles -> toggle_predict --check-gen; `GLS=1` adds the event GLS |
| `check_toggles.py` | every ring's stages present (routed names), every RAM decoded FROM THE BITS in bd_mem's configuration; fails on carry_ro_top's netlist (checked) |
| `toggle_predict.py` | ring walk on the prjxray SDF (the XOR's direct input; never the pulse-delay LUTs or the hold latch) -> per-ring LO / R / B / F (`predicted.tsv`); `--check-gen`, `--summary`, `--compare-gls` |
| `toggle_gls.sh`, `tb_toggle.v` | event GLS (GLS_MODEL=fid) of group 0 on the decoded netlist at one band point |
| `toggle_measure.py` | board run: hw/ro_many_measure.py's harness (imported), readback checks, `measured.tsv`, then the fit |
| `toggle_fit.py` | the fit and its self-judging verdict; `--selftest x yr yf sigma [b_offset_ps]` on synthetic rings |
| `replay_test.py` | item 36's raw logs with synthetic counts of this design: toggle_measure.py end to end, offline |

## Builds and checks (2026-11-29, before any board run)
`TC=... cells/hw/toggle_ring/build.sh OUT SEED 100` then `GLS=1 cells/hw/toggle_ring/fullstack.sh OUT`. nextpnr
6e5d224472232d5d (toolchain.sh all ok, toolchain.txt in each dir), source md5 64bfbdcb. 56 RAMB18E1, 104 toggle flops.
Board copies (bits and predictions committed before any run): `research/board/toggle/s1/`, `research/board/toggle/s2/`.

| route | seed / --freq | .bit md5 | predicted.tsv md5 | fasm_audit | bits vs routed JSON | check_toggles | rings off prjxray | event GLS vs walk (6 points) |
|---|---|---|---|---|---|---|---|---|
| s1 | 1 / 100 | de0e9346 | b2583680 | PASS | EQUIVALENT | PASS | 0 of 64 | AGREE (worst 0 ps beyond 1 ps / arc) |
| s2 | 2 / 100 | 7c9e9628 | 7e712bef | PASS | EQUIVALENT | PASS | 0 of 64 | AGREE (worst 0 ps beyond 1 ps / arc) |

- **Walk** (toggle_predict.py, s1 medians over the 8 placements of each kind): the RAM adds 3738 ps per B stage per
  period (2 x (2454 - 585)), so B1 / B2 / B4 move 25 / 33 / 38 % between y 0.2 and 1.0 (x 0.288); the flop adds 424 ps
  per T stage, T1 / T4 / T8 move 4 / 8 / 9 %. `--check-gen`: gen.py's own SDF reading gives the same periods (0 ps
  beyond rounding) at three (x, y) points, on both routes.
- **Event GLS** of group 0 (one ring of each kind) on the netlist decoded from the bits, GLS_MODEL=fid, at FAST_MIN,
  SLOW_MAX and (x, y) = (0.288, 0.2), (0.288, 0.6), (0.288, 1.0), (0.22, 0.2): every ring oscillates and its period
  equals the walk's within 1 ps per arc (FAST_MIN and SLOW_MAX to the ps): gls.tsv, gls_vs_walk.txt.
- **Fit self-test** (`toggle_fit.py PRED --selftest x yr yf 0.01`, synthetic rings with 1 % scatter): recovers yr to
  +-0.01 and yf to +-0.03 (pulls over 30 noise seeds: sd 1.12 / 0.91); the negative control (`... 500`: an unmodelled
  500 ps on every B ring) FAILS on the slope-fit criterion, on both routes' terms.
- **The construction check can fail**: check_toggles.py on carry_ro_top's routed netlist reports 48 of 64 rings wrong,
  exit 1.
- **The board-side script end to end, offline** (`replay_test.py`: board item 36's own raw group logs -- the same
  instrument, so constants, echo, liveness samples, poison reads and windows are real -- with every COUNT replaced by
  the count a ring of this design would give at a planted band; then `RO_OFFLINE=1 toggle_measure.py`): s1 at x 0.23 /
  RAM 0.35 / FF 0.40, 0.5 % scatter -> fit 0.229 / 0.35 / 0.41, PASS, exit 0; s2 at 0.25 / 0.50 / 0.30, 1 % scatter ->
  0.249 / 0.49 / 0.29, PASS, exit 0. **Negative:** item 36's real carry-ring counts fed to this design -> "41 ring(s)
  outside every band position", exit 2.
- Two dead ends on the way, kept in the source comments: a slice LDCE as the hold latch left one constant SR sink
  unroutable (the const-sinks patch refused the bitstream); a read toggle needs RAM contents that fasm2net refuses.
