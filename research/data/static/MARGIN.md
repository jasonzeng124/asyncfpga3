# The margin our sizing adds beyond the corner's delays, and the same margin on Dynamatic's static period

Helper sta, 2026-12-22 (owner 22:38 UTC: "the same margin on both sides ... write down exactly what margin our sizing
adds beyond the corner's delays ... and apply the same factor to Dynamatic's STA period. If part of ours is not a factor
(an additive guard), say how it is matched"). Code read at origin/claude/research 38514ef3ff; line numbers are that tree's.
A helper sub-agent enumerated the terms; the load-bearing citations (marked v) were re-read by hand.

## The corner both sides are measured at
"meas": an arc's delay is FAST_MIN + b (SLOW_MAX - FAST_MIN) of its prjxray triple, b = 0.2305 for LUT / wire / delay
chains, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30 (research/tools/margin/margin_gate.sh:14 v, the GLS
corner of every ship / edge run, edge_task.sh:41,134; dyn38/edge38.sh:39-41 v for Dynamatic's sta_ps).
Caveat (owner 22:38): one board's calibration; the 8.5 % is the MEDIAN ring scatter, not a worst case.

## What the shipped sizing rule adds (flow u8m; every spec of research/data/headline38/ours_u8m.tsv carries
AUTO_GUARD_E=0.90,1.10 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_BENCHCAP=1 AUTO_RACE_Z=4.5 AUTO_RACE_KAPPA=0.13 AUTO_TRIM=1
AUTO_TRIM_SCOPE=cycle; e.g. research/data/tripfuse/board_cutall/binary_search_s1.spec:7 v)

Factors are relative to the same arc at "meas"; fabric arcs have SLOW_MAX / FAST_MIN ~ 2.6 (wire 2.55-2.78, LUT 2.76,
chain element 2.74), so f(b) = (1 + b (r - 1)) / (1 + 0.2305 (r - 1)).

| # | term | value | code | form | applies to |
|---|---|---|---|---|---|
| 1 | data at the rule's slow corner | LUT / wire at 0.31 (also 0.20; the line takes the MAX) | inplace/size_step.sh:25,30 v; auto/merge_rules.py:18-21 v | DATA leg x1.093 (0.31 vs 0.2305) | every sized rule (A E F H I K L B C: corner_audit.py:190 v) |
| 2 | delay chains at the fast corner | chain elements at 0.20 at both corners (--inst-rx ...:0.20) | size_step.sh:30 v | REQUEST leg x0.962 (line assumed faster) | every line |
| 3 | CARRY4 / F7F8 band m36 (+0.025 guard) | at 0.31: CARRY4 0.482, F7 0.431 | corner_sdf.py:110-123 v | DATA leg x1.159 / x1.151 on those arcs | carry / mux arcs |
| 4 | slice FF at SLOW_MAX | --cell default SLICE_FFX=1 | corner_audit.py:1265 v | x1.68 on FF arcs (+122 ps C->Q) | FF arcs (rare in kernels) |
| 5 | rule A guard | max(int(0.03 t_data), 50 ps) + slack 0 | corner_audit.py:1262-1263 v, 272 v | DATA leg x1.03 (t_data >= 1667 ps), else +50 ps | A, A', A'j, F, H, I, K, L |
| 6 | rule E guard | GL 0.90 x (t_req - t_c) >= GH 1.10 x (t_sel - t_c) | size_step.sh:24 v -> corner_audit.py:273 v; skew.py:1478-1479 v | x1.222 on the select race (0.772 / 1.155 of skew.py:303-304 v are NOT what ships) | rule E (select vs data race) |
| 7 | rule B RAM guard | T_SU (566 / 737 / 532 ps) + 400 ps | tighten.py:175,195 v; size_step.sh:27 v | +400 ps (T_SU itself = the GLS's setup) | RAM setup lines |
| 8 | rule C RAM clock-to-out | T_CO = 2454 ps (SLOW_MAX) vs 1146 ps in the GLS (band 0.30) | tighten.py:179 v | +1308 ps on the RAM read (x2.14) | RAM read lines (uco) |
| 9 | race pads (latch-fed steer races) | z 4.5, kappa 0.13 | size_step.sh:38-46 v; race_pad.py, race_kappa.py | ~x1.55 | steer races only |
| 10 | whole elements | smallest m that fits | corner_audit.py:1565-1571 v | up to +1 element (~339 ps at meas) | every line |

Net requirement of the common constraint (rule A'), with K = the line's chain delay, D = the data path, both at meas:
`0.962 K >= 1.093 D x 1.03`, i.e. **K >= 1.17 D** (D >~ 1.5 ns; below that K >= 1.136 D + 52 ps), then up to +1
element. Rule E: K >= 1.388 S on a select. Not margins (checked): CA_PAD_STALL_PS=10 only undoes useless pads; the m50
draws judge, never size (CA_SIZERULE_FLOOR unset); 8.5 % appears nowhere in sizing (comments only); skew.py's
0.772 / 1.155 is overridden by AUTO_GUARD_E. AUTO_TRIM trims by the RULE's own proposal (auto_size.sh:478-563 v),
never by a GLS, so "as shipped" is static.

## The same margin on Dynamatic's static period
A clocked flop-to-flop path is the same constraint as our data-vs-request one: the data must arrive (plus setup) before
the capturing edge. So Dynamatic gets every DATA-leg term, exactly as our rule prices that kind of arc:
- terms 1, 3, 4, 8: its STA re-run at the rule's data corner: `dyn_sta.py --band 0.31 --cell
  CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31` (RAMB18 at band 1 = SLOW_MAX:
  rule C's T_CO; our own DSPs are priced at the rule band, so Dynamatic's are too);
- term 7 (additive): `--setup-add RAMB18E1_RAMB18E1=400`: +400 ps on every RAMB18 setup check (the paths our rule B
  guards: into a RAM's address / data / write enable);
- term 5: x 1.03 on the period (rule A's a_frac; its 50 ps floor never binds at these periods).
P_matched = STA_rule x 1.03 (research/tools/static/dynsta_cols.sh's sta_rule x 1.03).
NOT matched, and why:
- term 2 (x1/0.962 on the request): our request is a fabric delay line that can be fast on another die; a clock period
  comes from the PLL and does not scatter with the routes. (Its real counterpart, clock skew / jitter, is in neither
  STA.) Sensitivity: matching it too would multiply Dynamatic by a further 1.040.
- terms 6 and 9: select-vs-data and steer races are hazards of the asynchronous style; a synchronous mux select is
  ordinary data, already covered above. They are a cost of our style, not a margin asymmetry.
- term 10: delay-line granularity, an inefficiency of ours; a clock period is continuous.
The resulting factor P_matched / P_meas, measured on the re-timed Dynamatic routes (19 local,
research/data/static/local/cols_local.tsv, 1.129-1.292, median 1.150; with the rebuilt DSP routes in
dyn_cols_local.tsv the median is mk_static.sh's FACTOR, printed in each table). Fabric-only critical paths give
1.13-1.16; paths launched at a RAMB18 give 1.22-1.29 (rule C's SLOW_MAX T_CO). It is per route, not one number: the
farm draft re-times every route exactly. At SLOW_MAX (band 1 everywhere) the corner terms vanish: P_matched,smax =
STA_smax x 1.03 (mk_static.sh's SLOW_MAX column; it does NOT add rule B's +400 ps on RAM setups, which would only
lengthen Dynamatic's period: conservative against ours). Our side there is the shipped route simulated at SLOW_MAX
(its margin is LARGER there, chains scale x2.03 against data x1.74 from the rule corner): SLOW_MAX is the conservative
column; matching keeps the RATIO fair at meas, and shows neither side safe across dies.
