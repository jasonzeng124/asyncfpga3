# Bench clock (83 MHz, pin-inclusive): where v16's misses are, and a harness fix

- res.txt: each rebuild (arm, route, pin-inclusive fclk0 MHz, sdf). base.txt: the v16 route's own value (rebuilt,
  tc/x23 + NEXTPNR_LUT_PIN_STA=1, scratch/bclk 12-02). Arms: F = NEXTPNR_LUT_PIN_FWD=0, FC = F + NEXTPNR_LUT_PIN_CRIT
  =0.5 (nextpnr c79e2f00, tc/x28); HB / HB2 = gen_bench.py BENCH_HIST_SPLIT=1 / 2 (gen_bench_hist_split.patch, against
  claude/research's cells/hw/gen_bench.py; default off: byte-identical bench). All on flow v16's nextpnr knobs, the
  route's own sizes and seed (research's board_rebuild.sh), so the sdf differs from the spec's where the arm changes
  anything.
- bucket_equiv_tb.v: the bucket function before / after the split, all 131072 inputs (iverilog; prints 0 differ, and a
  mantissa-off-by-one control caught).
- hist_pipe_tb.v: the histogram pipe of the generated benches (modules h0 / h1 / h2 = the text from
  `reg [15:0] hist [0:63];` to the end of the write block, from gen_bench.py at BENCH_HIST_SPLIT=0 / 1 / 2 for horner),
  driven with 3000 completions >= 7 clocks apart: identical histograms; control: 300 completions 2 clocks apart into one
  bucket, split 2 keeps 150 (the cut needs >= 3 clocks between completions; the bench guarantees 7).
- PREDICTION.md: predictions written before each arm's results.
