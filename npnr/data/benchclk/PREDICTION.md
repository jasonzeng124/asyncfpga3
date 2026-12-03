2026-12-03 11:20 UTC, before any result. Arms on v16's 22 routes whose pin-inclusive bench clock is < 83 MHz (rebuilt
with their own sizes, seed, ENV; tc/x28):
- base (knobs unset): horner_s1 reproduces its spec SDF byte for byte, 78.71 MHz.
- F (NEXTPNR_LUT_PIN_FWD=0: LUT-input arcs skip router2's cost-blind backwards BFS): median +3 MHz, >= half of the 22
  clear 83; nextpnr runtime up by < 30 %.
- FC (+ NEXTPNR_LUT_PIN_CRIT=0.5): a little better than F (median +4 MHz).
Mechanism (horner s1's critical path: 2 critical inputs on A1 (516 ps), one on A2): the pin was chosen by BFS order,
not by the pin's delay or the arc's criticality.

2026-12-03 11:35 UTC, after F / FC's first 3 routes (+1..+2 MHz only; prediction above too high), before any HB result.
13 of the 17 sub-83 v16 rebuild logs on disk have the bench clock's critical path lat_final -> bucket (the bench's
histogram stage B: 16-bit leading-one encoder, variable 2-bit select, lead1*4+mant); 72 of ~150 routes overall.
HB (gen_bench.py BENCH_HIST_SPLIT=1, stage B cut in two; exhaustively equal bucket function, 131072 inputs):
- every one of the 22 sub-83 routes rebuilt with HB reaches >= 83 MHz pin-inclusive, unless its new critical path is
  one of the other harness paths (n_runs, hist_rd, st), which are short enough on the logs seen (>= 83 where worst);
- median bench clock of the 22 >= 88 MHz.

2026-12-03 12:05 UTC, after HB's first 6 (5 of 6 >= 83: 82.30 / 88.79 / 100.47 / 83.81 / 93.24 / 93.57; the new worst
path on 4 of 6 is the histogram write-back hist_rd -> != FFFF / + 1 -> 64 words' enables), before any HB2 result.
HB2 (BENCH_HIST_SPLIT=2: stage D cut too; cycle-level sim equal to the original over 3000 completions >= 7 clocks
apart; control at 2 clocks apart loses 150 of 300, as computed): every route >= 83 MHz; median of the 22 >= 90 MHz;
the new worst paths are the FSM (st, bctrl_rst) and the read mux, none below 83.

2026-12-03 13:15 UTC, HB2 on the 22: all >= 83 (min 84.88, median 97.75; v16 81.14). Controls, before any result:
- S (the original bench, seed + 100, same 22; a fresh placement of the same logic, as the flow's retry): 14-18 of 22
  >= 83, median 85-89 (regression to the mean, but the population's miss rate stays).
- R (HB2 on 22 random v16 routes that passed, seeds as v16): all >= 83, median >= 95 against their own v16 median
  (~ 90).
