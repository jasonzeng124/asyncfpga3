# DSP48E1 timing in the sizing rule and the draws (helper dsp, audit T270)

Status: FINAL (~2 h in).

**Short answer.**
- **Q1: CONFIRMED.** prjxray's min::max for a DSP bus arc is the spread from the fastest bit to the slowest. Today's
  model gives the slowest product bit a delay below its own fast-corner maximum: A -> P is 1611 ps at b 0.31, and
  FAST_MAX is 1642.
- **Q2: two errors in the DSP model pull in opposite directions.**
  - The slowest-bit error is real. At band 0.31 it adds 0.7-1.0 ns of data delay per 32 x 32 multiply on a line:
    0.7-2.0 ns on the mul_example / vector_rescale / gather lines, and 3.5-3.7 ns on the long fused lines that carry
    the multiply chains of horner (UADDI8) and ipow (UANDI6).
  - xray_delay.py keeps FALSE DSP arcs from nextpnr (e.g. B -> ACOUT 3850 ps, A -> BCOUT 5400 ps, flat at every
    corner). They add ~2.9-3.2 ns of fake delay to the same paths. That is about the same on every line I measured,
    however many multiplies the line holds.
  - On the mul_example, vector_rescale and gather lines the false arcs more than cover the slowest bit. With true
    arcs and the slowest bit, these lines keep +1.1 ns or more. Sign-off without guard keeps +0.9 ns or more.
  - On the horner / ipow fused lines the cover is not enough.
    - The rule's own A'j check, with true arcs and the slowest bit, is -237 ps on horner s1 and -357 ps on ipow s1 at
      0.31. These numbers include the ~0.7 ns guard: without it they are +459 / +343.
    - The FAST sign-off is -328 on ipow s1. Estimates for the other seeds: horner s2-s3 -244 / -382, ipow s2-s3
      -668 / -652; FAST sign-off ipow s2-s3 about -0.63 ns.
    - So on these lines the rule's own check fails by 0.24-0.36 ns (0.24-0.67 ns estimated on the other seeds).
      Without guard the A'j rows stay positive (+0.34 to +0.46 ns), which is less than the guard the rule asks for.
      The 'a' rows, which the rule only reports, go to -0.4 / -1.0 ns. The owner's FAST sign-off fails by
      ~0.3-0.6 ns.
- **Q3:** every GLS I ran passes on mul_example s1, horner s1 and ipow s1: the slowest bit at 0.29, the rule's corner
  with the slowest bit, and both sign-off corners. There was no HANG. To show the GLS can catch a DSP failure, I
  scaled the DSP arcs up:
  - with the fabric at 0.29, the GLS edge is at 1.0-1.1 x SLOW_MAX on ipow s1, 1.05-1.10 x on mul_example s1, and
    1.1-1.3 x on horner s1;
  - so all three survive the DSP's datasheet worst at the board band, with little room left;
  - the static A'j failures of horner / ipow (Q2) do not show up as functional failures in GLS.
- **Q4: yes.** On the board (item 75, flow v29/v30) these very routes passed: mul_example s1 3/3, gather s1 9/9,
  horner s1 11/11, ipow s1 17/17. Over all board items, the sub-search counts 255 runs of DSP kernels, all right.
  No board run ever timed a DSP, and no seed-2..4 v30 DSP route ran.

Sources I read:
- research at 66ac848bb2 (the flow of the tripcut_a routes) and 6ae9ecda7 (x4all_a), in throwaway worktrees (removed at the end);
- prjxray-db /home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings (the same DSP_L.sdf as the XRAY_DB the flow uses,
  checked with cmp);
- prjxray's fuzzer source /home/afpga/dev2/lib/fpgatoolchain/openxc7-src/prjxray;
- Xilinx DS187 v1.21;
- origin/claude/board, read only with `git show`, for item 75.

## Q1. What min::max means for a DSP bus arc. Verdict: CONFIRMED

The main auditor's reading is right. Inside one corner group, min::max of a DSP48E1 multiply arc is mostly the spread
from the fastest output bit to the slowest. It is not a PVT range.

Evidence, strongest first:

1. **How prjxray makes the numbers.** fuzzers/007-timing/bel/runme.tcl asks Vivado for every BEL's speed models
   (`get_speed_models -of_objects $bel`) and dumps each model's FAST_MIN, FAST_MAX, SLOW_MIN and SLOW_MAX.
   - tim2json.py matches each model to pins. For a bus it strips the bit number ("if the input is wider than 1 bit and
     timing defined for the whole port").
   - utils/makesdf.py writes one `(IOPATH A P (FAST_MIN::FAST_MAX)(SLOW_MIN::SLOW_MAX))`.
   - So there is ONE speed model per bus pair (A -> P), and its min and max cover every bit pair of the bus.
2. **The ratios split by logic depth, not by cell** (xray_dsp_ratios.txt).
   - Pass-through buses, where every bit has the same logic, have MAX / MIN (fast / slow) close to a LUT's 1.24 / 1.24
     (CARRY4 1.27, F7 1.24): B -> BCOUT 1.31 / 1.43, BCIN -> BCOUT 1.23 / 1.41, A -> ACOUT 1.38 / 1.53.
   - Arcs whose bits have different depths spread much more: C -> P (48-bit add) 2.41 / 2.57, PCIN -> P 2.57 / 2.68,
     A -> P multiply 2.70 / 2.76, D -> P through the pre-adder 3.65 / 3.77.
   - A PVT min / max would not grow with adder and multiplier depth.
3. **The corners themselves behave like a LUT's.** SLOW / FAST is 2.2-2.4 for every DSP arc, at both MIN and MAX
   (A -> P: 2.28 and 2.34; LUT6: 2.22 and 2.21). So FAST vs SLOW is the process / voltage corner pair, as it is for the
   fabric.
4. **SLOW_MAX is the datasheet's worst case for the bus.** DS187 v1.21 (Zynq-7000, Table 66, -1 grade) against
   prjxray SLOW_MAX:

   | arc | DS187 (ns) | prjxray SLOW_MAX (ns) |
   |---|---|---|
   | D -> P, multiplier | 5.07 | 5.070 |
   | A -> CARRYOUT, multiplier | 5.18 | 5.177 |
   | ACIN -> P, multiplier | 5.00 | 4.998 |
   | C -> P | 1.82 | 1.820 |
   | PCIN -> P | 1.52 | 1.518 |
   | A -> P, no multiplier | 2.08 | 2.077 |
   | {A,B} -> {ACOUT,BCOUT} | 0.74 | 0.723 / 0.735 |

   A datasheet combinational delay is the worst case over the bus. (dl/ds187.pdf; scripts/pdfgrep.py extracts the
   table text.)

The sign-off-correct delay for the slowest bit (combinational A -> P, USE_MULT=MULTIPLY, USE_DPORT=FALSE):

| corner | DSP on the side that must be EARLIER (the bundled data) | DSP on the side that must be LATER |
|---|---|---|
| FAST | FAST_MAX = 1642 ps | FAST_MIN = 609 ps |
| SLOW | SLOW_MAX = 3841 ps | SLOW_MIN = 1391 ps |

prjxray has no per-bit numbers, so the bus max (or min) is the only safe value for any bit. The data side needs the
max. The used product bits (P[31:0] of a 32-bit multiply) may be a little faster than P[47]; the bus max bounds them.

What the model uses instead: v = FAST_MIN + b (SLOW_MAX - FAST_MIN) for every bit.
- A -> P is 1255 ps at the rule's b = 0.20, and 1611 ps at b = 0.31.
- FAST_MAX sits at band 0.32 of that range (0.32-0.35 for every multiply arc). So both rule corners put the slowest bit
  below its own fast-corner maximum.
- For a LUT, the board sits at b 0.23-0.29, well above the LUT's FAST_MAX (band 0.14). The board's die is slower than
  the fast corner, yet the model gives the DSP's slowest bit a fast-corner value.

The slowest bit at the same band fraction, in ps:
- "slowbit" is FAST_MAX + b (SLOW_MAX - FAST_MAX), the task's formula.
- "lutshape" shapes the slow bit's own range like a LUT6's, with FAST_MAX at band 0.14 of it. It is a milder estimate.

| arc | b | model | slowbit (diff) | lutshape (diff) |
|---|---|---|---|---|
| A -> P | 0.20 | 1255 | 2081 (+826) | 1795 (+540) |
| A -> P | 0.29 | 1546 | 2279 (+733) | 2025 (+479) |
| A -> P | 0.31 | 1610 | 2323 (+712) | 2076 (+465) |
| A -> PCOUT | 0.31 | 1686 | 2441 (+754) | 2181 (+495) |
| PCIN -> P | 0.31 | 640 | 907 (+267) | 807 (+167) |
| PCIN -> PCOUT | 0.31 | 715 | 1025 (+309) | 913 (+197) |
| B -> P | 0.31 | 1527 | 2220 (+692) | 1986 (+459) |

Note on the owner's text. research/PROGRAM.md:12 reads "the path that must be later is taken at that corner's MAX
against the path that must be earlier at its MIN". That is the optimistic pairing. The on-chip-variation form it names
is the reverse (later path at MIN, earlier path at MAX). I use the reverse, as the task states it.

## Q2. Exposure on shipped routes

### Which shipped lines have a multiplier

(v30_mul_lines.txt, from the rule's own line tables at each shipped route's last trim step; scripts/v30_mul_lines.py
over specs_v30.txt.)
- Only mul_example s1-s4 and vector_rescale s1-s4 have lines named UMULI*: 16 lines in all.
- In other kernels, compute fusion puts the multiplies inside other lines, so the line names undercount the exposure.
  - gather: inside UADDI1.
  - horner (x4 form, 5 muli): inside UADDI8 (several in series) and UADDI12.
  - ipow (8 muli, unrolled x4): inside UANDI6 (several in series).
- About 20 kernels have DSPs on their v30 routes. Every 32 x 32 multiply is a cascade: 3 DSP48E1s with an A cascade,
  or 2 with a B cascade (gather).
- 27 of the 153 shipped rows (p8 local parts) have no farm record here.

### Method

I rebuilt five routes with board_rebuild.sh, at the record's commit and with npnr_a18 (scripts/rebuild.sh):
- mul_example s1, vector_rescale s4, gather s1, horner s1 and ipow s1;
- the SDF md5 matched the spec on all five, and the trimmed fasm md5 matched on all but vector_rescale s4, whose spec
  names no fasm.

Then I ran corner_audit.py the way auto_size.sh's rule() runs it (scripts/run_ca.sh), with --no-size and the shipped
sizes, on these SDFs:
- (a) the route's xray SDF as is, at bands 0.20 and 0.31 (the rule's two corners);
- (b) every DSP arc at FAST_MAX + b (SLOW_MAX - FAST_MAX) (scripts/dsp_sdf.py slowbit). (b') lutshape is also in the
  compare files;
- (c) sign-off: four SDFs, each with every arc at one prjxray column (scripts/xray_delay_col.py, XRAY_COL=0..3). Per
  constraint, the capture / request comes from the corner's MIN column and the data from its MAX column. No rule guard
  is applied: SLOW = cap(SLOW_MIN) - data(SLOW_MAX), FAST = cap(FAST_MIN) - data(FAST_MAX);
- each of the above again with nextpnr's false DSP arcs deleted ("true arcs"; dsp_sdf.py `+nofalse`).

A constraint whose margin moves between (a) and (b) has a DSP on its path. That is how the fused lines were found.

Checks that I reproduce the rule:
- My 0.31 runs give the farm's own A'j margins: mul_example s1 UMULI1 +30, horner s1 UADDI8 +155 and ipow s1 UANDI6
  +413 all equal the farm's "ps left".
- They also give the farm's same negative rows: mul_example s1, and gather / horner exactly as in ca_*_0.31.txt.

### The false arcs

xray_delay.py keeps nextpnr's single number at all four corners for any arc that has no prjxray match. In xray.log,
io_kept_nextpnr_DSP48E1_DSP48E1 counts them: 20 760 on mul_example s1, 10 380 on vector_rescale s4, 2 466 on gather
s1, 25 950 on horner s1 and 41 520 on ipow s1.

These kept arcs are false paths:
- A cascade (mul_example, vector_rescale, horner, ipow):
  - B -> ACOUT 3850, C -> ACOUT 2020, OPMODE -> ACOUT 2520, ALUMODE -> ACOUT 2290, CARRYIN(SEL) -> ACOUT 1610 / 2110
    on the first DSP;
  - A -> P / PCOUT 5400 on the second DSP, whose A pins are unused (A_INPUT=CASCADE).
- B cascade (gather): A -> BCOUT 5400, C / OPMODE / ALUMODE / CARRYIN(SEL) -> BCOUT, and B -> P 3850 on the second DSP
  (B_INPUT=CASCADE).

Why they are false, and why they matter:
- With AREG = ACASCREG = 0, ACOUT is only the A input passed through (UG479), and BCOUT is only the B input. Any
  other input -> ACOUT / BCOUT is a false path.
- A live operand from LUTs feeds one of these arcs (B -> ACOUT 3850, or A -> BCOUT 5400), then the next DSP's
  cascade input. So the rule's longest data path runs through them.
- They are flat: they do not scale with band or corner.
- dsp_sdf.py `+nofalse` deletes exactly the kept arcs on all five routes, and nothing else (dsp_nofalse.txt in each
  an_*/).

The GLS DSP model gives one delay per (input group, output group), and moves an output only when its value changes
(cells/gls/gen.py:882-898). So a false arc never makes a late edge in GLS: the GLS sees the true circuit, as the
"true arcs" columns do.

### Rebuilt routes: margins of the multiplier lines

All values are in ps.
- A'j is the line's own sized constraint. 'a' is the older A' form of the same check, which the rule only reports.
- Rule columns include the rule's guard of max(3 %, 50 ps): ~300-390 ps on the short lines, ~700 ps on the fused
  ones. Sign-off columns have no guard.
- Full tables: an_*/compare.txt. Sign-off over every row: scripts/signoff_all.py.

**With the flow's graph (false arcs in):**

| route | line (row) | (a) rule 0.20 / 0.31 | (b) slowbit 0.20 / 0.31 | (b') lutshape 0.20 / 0.31 | (c) sign-off SLOW / FAST |
|---|---|---|---|---|---|
| mul_example s1 (tripcut_a/97, sdf c0c21080) | UMULI1 (A'j) | +1313 / +30 | -735 / **-1737** | -22 / -1123 | +551 / **-2210** |
| | UMULI3 (A'j) | +1528 / +313 | -520 / **-1453** | +192 / -839 | +761 / **-2046** |
| vector_rescale s4 (tripcut_a/140, sdf c0bcd722) | UMULI1 (A'j) | +770 / +126 | -427 / **-906** | -10 / -547 | +1171 / **-1585** |
| | UMULI0 (A'j) | +991 / +357 | -206 / **-675** | +212 / -316 | +1878 / **-1552** |
| gather s1 (tripcut_a/45, sdf 0451b324) | UADDI1 (A'j) | +751 / +238 | -46 / **-449** | +218 / -222 | +2885 / **-1811** |
| horner s1 (x4all_a/49, sdf ad21f4db) | UADDI8 (A'j) | +2689 / +155 | -1063 / **-3080** | +241 / -1957 | **-1699 / -2919** |
| | UADDI8 (a) | +1460 / -1248 | -2293 / -4484 | -989 / -3361 | -3557 / -3734 |
| | UADDI12 (A'j) | +1093 / +403 | -104 / **-629** | +313 / -269 | +1892 / **-1326** |
| ipow s1 (tripcut_a/73, sdf cddf2ab0) | UANDI6 (A'j) | +3065 / +413 | -1033 / **-3120** | +389 / -1896 | **-1009 / -3345** |
| | UANDI6 (a) | +2397 / -296 | -1700 / -3829 | -279 / -2605 | -1698 / -3842 |

**True arcs only (false arcs deleted):**

| route | line (row) | (a) 0.20 / 0.31 | (b) slowbit 0.20 / 0.31 | (b') lutshape 0.20 / 0.31 | (c) sign-off SLOW / FAST |
|---|---|---|---|---|---|
| mul_example s1 | UMULI1 (A'j) | +4653 / +3194 | +2211 / +1089 | +3068 / +1827 | +2560 / +869 |
| | UMULI3 (A'j) | +4807 / +3419 | +2365 / +1314 | +3222 / +2052 | +2743 / +971 |
| vector_rescale s4 | UMULI1 (A'j) | +4117 / +3314 | +2551 / +1962 | +3097 / +2433 | +3290 / +1499 |
| | UMULI0 (A'j) | +4339 / +3535 | +2750 / +2164 | +3311 / +2648 | +3772 / +1513 |
| gather s1 | UADDI1 (A'j) | +4339 / +3474 | +3142 / +2442 | +3555 / +2798 | +4179 / +1781 |
| horner s1 | UADDI8 (A'j) | +6017 / +3316 | +1896 / **-237** | +3328 / +997 | +345 / +132 |
| | UADDI8 (a) | +4788 / +1913 | +667 / **-1641** | +2098 / -407 | **-1513 / -683** |
| | UADDI12 (A'j) | +4353 / +3452 | +2762 / +2081 | +3324 / +2565 | +3673 / +1954 |
| ipow s1 | UANDI6 (A'j) | +6158 / +3434 | +1852 / **-357** | +3418 / +991 | +937 / **-328** |
| | UANDI6 (a) | +5490 / +2725 | +1185 / **-1067** | +2750 / +282 | +248 / **-825** |

Data delay of the A'j row at 0.31, in ps (the capture does not change between runs):

| line | (a) | true arcs | false-arc excess | true arcs + slowbit | slowbit cost |
|---|---|---|---|---|---|
| mul_example s1 UMULI1 (2 multiplies, fused) | 12 422 | 9 350 | 3 072 | 11 394 | 2 044 |
| horner s1 UADDI8 | 22 847 | 19 778 | 3 069 | 23 228 | 3 450 |
| ipow s1 UANDI6 | 22 618 | 19 685 | 2 933 | 23 366 | 3 681 |

Rule of thumb: the false-arc excess is ~3 ns per line, whatever the line holds, while the slowbit cost grows with
the DSP delay on the path (~1 ns per multiply). mul_example's two fused multiplies (2.0 ns) are covered. horner's and
ipow's long fused lines (3.5-3.7 ns) are not.

How to read it:
- (a) No sized A'j row is negative, by construction. Some reported 'a' rows were negative already today (vector_rescale
  s4 UMULI1 -89, gather UADDI1 -505, horner UADDI8 -1248, ipow UANDI6 -296). The flow ships with them.
- (b) With the flow's graph, every DSP line goes negative at 0.31: by 0.45 to 1.74 ns on the mul_example /
  vector_rescale / gather lines, and by 3.1 ns on horner / ipow. With true arcs, only the fused multi-multiply lines go negative: A'j -237 / -357 with
  guard, +459 / +343 without.
- (c) With the flow's graph, FAST is negative on every DSP line (-1.3 to -3.3 ns), and SLOW on horner / ipow. Most of
  that comes from the false arcs: they stay flat, so the fast corner does not shrink them.
  - With true arcs, the A'j rows of horner and ipow are +132 and -328 at FAST.
  - The 'a' rows of horner / ipow are negative at sign-off (-1513 / -683, +248 / -825).
- Context: the owner's sign-off is not met by the shipped routes even without DSPs. Rows with no DSP on the path are
  also negative at SLOW / FAST without guard, by up to ~1.1 ns (e.g. mul_example ucmpi0 'a' -967, ipow umux3 'a'
  -1085; scripts/signoff_all.py). The DSP lines are the worst rows only with the false arcs in.

### The other lines (ESTIMATES, est_lines.txt, scripts/estimate.py)

These lines have the same netlist structure as the rebuilt sibling of the same kernel. I take the farm's own A'j
"ps left" at 0.31 as (a), and add the shift measured on the sibling. On the rebuilt lines, "ps left" was never above
the true A'j margin, and was exact on 4 of them. So these estimates lean to the safe side.

| line | (a) farm 0.31 | est (b) 0.31 | est (c) SLOW / FAST | est true arcs (b) 0.31 | est true arcs (c) SLOW / FAST |
|---|---|---|---|---|---|
| mul_example s2 UMULI1 / UMULI3 | 237 / 109 | -1530 / -1657 | +758 / -2003, +557 / -2250 | +1296 / +1110 | +2767 / +1076, +2539 / +767 |
| mul_example s3 UMULI1 / UMULI3 | 155 / 400 | -1612 / -1366 | +676 / -2085, +848 / -1959 | +1214 / +1401 | +2685 / +994, +2830 / +1058 |
| mul_example s4 UMULI1 / UMULI3 | 32 / 261 | -1735 / -1505 | +553 / -2208, +709 / -2098 | +1091 / +1262 | +2562 / +871, +2691 / +919 |
| vector_rescale s1 UMULI0 / UMULI1 | 176 / 42 | -856 / -990 | +1697 / -1733, +1087 / -1669 | +1983 / +1878 | +3591 / +1332, +3206 / +1415 |
| vector_rescale s2 UMULI0 / UMULI1 | 155 / 176 | -877 / -856 | +1676 / -1754, +1221 / -1535 | +1962 / +2012 | +3570 / +1311, +3340 / +1549 |
| vector_rescale s3 UMULI0 / UMULI1 | 160 / 281 | -872 / -751 | +1681 / -1749, +1326 / -1430 | +1967 / +2117 | +3575 / +1316, +3445 / +1654 |
| horner s2 UADDI8 | 148 | -3087 | -1706 / -2926 | **-244** | +338 / +125 |
| horner s3 UADDI8 | 10 | -3225 | -1844 / -3064 | **-382** | +200 / **-13** |
| horner s4 UADDI8 | 412 | -2823 | -1442 / -2662 | +20 | +602 / +389 |
| ipow s2 UANDI6 | 102 | -3431 | -1320 / -3656 | **-668** | +626 / **-639** |
| ipow s3 UANDI6 | 118 | -3415 | -1304 / -3640 | **-652** | +642 / **-623** |

ipow s4 has no farm record here (a p8 local part). Not covered at all: the other kernels with several multiplies
(video_filter 18 DSPs, share_test_2 24, sumi3_mem 12, iir, fir, dot2, ...). I did not check how many multiplies in
series their lines hold. The two kernels I checked whose lines hold several (horner and ipow) both lost the cover.

## Q3. GLS on the thinnest routes

Setup (scripts/gls.sh):
- the flow's bench_gate.sh, with decoded bits and 2 runs per call; outputs are checked against the C oracle (and the
  arrays, for mul_example);
- bands fixed, with no scatter;
- "m50 cells": CARRY4 / F7 / FF / RAM from bench_gate_m50.sh's formulas at the band.

Runs:
- g2: all bands 0.29 (chains too), m50 cells; DSP slowbit at 0.29 (A -> P 2279).
- g3: the rule's corner (chains 0.20, rest 0.31, CARRY4 0.48, F7 0.43, FF / RAM 1); DSP slowbit at 0.31.
- g4: sign-off SLOW (chains at SLOW_MIN, everything else SLOW_MAX); DSP at SLOW_MAX (A -> P 3841).
- g6: sign-off FAST (chains at FAST_MIN, everything else FAST_MAX); DSP at FAST_MAX (A -> P 1642).
- g7: stress, rest 0.29 as in g2; DSP at SLOW_MAX on every DSP arc.
- g8: stress, rest 0.29; DSP at k x SLOW_MAX.

| run | mul_example s1 (3 calls) | horner s1 (11 calls) | ipow s1 (17 calls) |
|---|---|---|---|
| g2 | PASS 3/3 | PASS 11/11 | PASS 17/17 |
| g3 | PASS 3/3 | PASS 11/11 | PASS 17/17 |
| g4 (sign-off SLOW) | PASS 3/3 | PASS 11/11 | PASS 17/17 |
| g6 (sign-off FAST) | PASS 3/3 | PASS 11/11 | PASS 17/17 |
| g7 (1.0 x SLOW_MAX) | PASS 3/3 | PASS 11/11 | PASS 17/17 |
| g8 1.05 x | PASS 3/3 | - | - |
| g8 1.10 x | **FAIL** 0/3 (memory words go X, 16 RAMB18 timing events) | PASS 11/11 | **FAIL** 12/17 (wrong results) |
| g8 1.15 x | FAIL 0/3 (175 RAMB18 timing events) | - | - |
| g8 1.3 x | FAIL 0/3 (592) | **FAIL** 7/11 (wrong results) | FAIL 8/17 |
| g8 1.5 x | FAIL 0/3 (150) | FAIL 5/11 (4 calls give X) | FAIL 8/17 |
| g8 2.5 x | FAIL 0/3 (122) | - | - |

Every run reports VERDICT: EQUIVALENT (bits) and 0 runts, and none HANGs.

On horner at 1.3 x and 1.5 x, bench_gate.sh's verdict script crashes on the X in the output
("ValueError: invalid literal for int() with base 16: 'X'"). So I counted the right calls against exp.txt myself
(gls_hor1/*/benchres.txt).

The GLS edge (fabric at 0.29, DSP at k x SLOW_MAX):
- ipow: 1.0-1.1 x;
- mul_example: 1.05-1.10 x;
- horner: 1.1-1.3 x.

What it shows:
- The GLS can see a DSP failure (mul_example at 1.10 x: the product reaches the RAM late).
- On mul_example the static model with true arcs predicts that edge. The latch-close row I ulink_n16 (data must
  arrive before the capture latch closes), without guard, is +317 ps at 1.0 x SLOW_MAX, -239 at 1.05 x and -794 at
  1.10 x. The GLS fails between 1.05 and 1.10, so static and GLS agree to within one 5 % step (~0.55 ns).
- The rule's A'j row (-1.5 ns at 1.0 x on mul_example, no guard) is stricter than that functional deadline.
- On horner and ipow, the A'j check fails slightly in the static model at the rule's corner with the slowest bit, and
  ipow's FAST sign-off fails by 0.33 ns. The GLS at those same corners passes: g3 and g6 above. So the static
  violations on the fused lines are margin lost against the rule's check. They are not a functional failure in
  simulation.
- On the fused lines the static model is far more pessimistic than the GLS. On ipow at 1.0 x SLOW_MAX (true arcs,
  fabric and chains at 0.29), the static A'j row is -6655 (-5703 without guard; an_ipw1/s8n_1.0), yet the GLS
  passes 17/17. It fails only at 1.1 x.
  - So the static worst path through ipow's chain of multiplies is not one the data takes in time order.
  - There, the GLS edge is the better measure of real margin. ipow tolerates the DSP at about its datasheet worst
    with the fabric at the board band, and not much more.
- g7 / g8 mix a slow DSP with a board-band fabric. That is not physical (it is one die); it is a stress only.

## Q4. Silicon

Item 75 ran these very routes; I read judge.txt and rebuild.txt myself with `git show origin/claude/board:...`.
"v29" is the v30 seed-1 routes.

| route | board_rebuild | judge |
|---|---|---|
| mul_example s1 | OK -- sdf c0c21080, trimmed fasm 3dd3e300 | PASS 3/3 |
| gather s1 | OK -- sdf 0451b324, trimmed fasm fb5aab5c | PASS 9/9 |
| horner s1 | OK -- sdf ad21f4db, trimmed fasm 41b62281 | PASS 11/11 |
| ipow s1 | OK -- sdf cddf2ab0, trimmed fasm ffc4e017 | PASS 17/17 |

Each call is 2 transactions. mul_example's loop body holds two elements (muli0-1 and muli2-3 in one block), so each
of its multiply lines fires 50 times per transaction, ~300 times in all. The same item also passed vector_rescale s1
(sdf 0e592cdc, 2/2). silicon/all_parsed.tsv lists 15 more item-75 rows of DSP kernels, all PASS.

Beyond item 75:
- Over board items 38-75, the sub-search counts 255 board runs of DSP kernels on 212 distinct routes: 1359 / 1359
  calls right, 0 hangs, flows v3 to v29/v30 (silicon/all_parsed.tsv; silicon/scripts/parse_runs.py).
- No v30 seed-2..4 route of a DSP kernel has run on the board. That includes the estimated-worst ones: horner s3,
  ipow s2 / s3, vector_rescale s4.
- No board item ever timed a DSP: no ring, and no trim ladder to a failure on a DSP kernel. The passes are at one
  operating point of one die (August rings 0.923-0.926). They show the answers are right, not how much margin the DSP
  has.

## Notes

- research/PROGRAM.md:12 has the min / max pairing reversed (see Q1).
- The sub-search reports that share_test_2 s2-s4 use the DSP pre-adder (D port), where D -> P spreads 3.65x. I did not
  check this or rebuild it.
- vector_rescale s4's spec has FASM=00000000, so its trimmed fasm could not be checked. Its SDF (c0bcd722) matched.
- Early on I ran one `git fetch -q origin claude/board` in /tmp/bot/repo. It only moved a remote-tracking ref,
  nothing else. All other git use was read-only (`git show`, `git log`), plus `git worktree add --detach` / `remove`
  for my throwaway worktrees.
- Not done: a fix. The obvious one has two parts: give DSP arcs FAST_MAX + b (SLOW_MAX - FAST_MAX) on the data side,
  and drop the kept nextpnr arcs into ACOUT / BCOUT and from unused cascade-mode A / B pins. Together they would leave
  the mul_example / vector_rescale / gather lines with +1 to +2.4 ns, and make horner / ipow re-size.

## Files

- xray_dsp_ratios.txt (scripts/xray_dsp_ratios.py): every combinational DSP48E1 arc in prjxray-db with its four
  corners, its within-corner and corner-to-corner ratios, the rule's values and the band of FAST_MAX; LUT6 / CARRY4 /
  F7 medians.
- v30_mul_lines.txt (scripts/v30_mul_lines.py), specs_v30.txt: the UMULI lines of every shipped v30 route.
- est_lines.txt (scripts/estimate.py): the Q2 estimates.
- an_mul1/, an_vr4/, an_gat1/, an_hor1/, an_ipw1/ hold:
  - compare.txt (all scenarios);
  - dsp_*.txt (what dsp_sdf.py changed or deleted);
  - the report.txt of every corner_audit run (*/rule_*/report.txt).
  - an_mul1/s2n, s7n, s8n_* and an_ipw1/s8n_* are the static runs that match the GLS stress runs (true arcs, fabric
    and chains at 0.29).
- gls_mul1/, gls_hor1/, gls_ipw1/: */setup.txt (settings and verdict), benchres.txt, gate.txt.
- dl/ds187.pdf, scripts/pdfgrep.py: the datasheet and the text extractor.
- scripts/:
  - rebuild.sh, run_ca.sh, analyze.sh, analyze2.sh;
  - dsp_sdf.py, xray_delay_col.py, tri_merge.py, gls.sh;
  - parse_report.py, compare.py, signoff_all.py, estimate.py;
  - cleanup.sh.
- Logs: logs/.
