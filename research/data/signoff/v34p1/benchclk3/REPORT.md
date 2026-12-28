# benchclk3 REPORT (audit T273 B3-4, B3-10; B3-5 documented; B3-2b on the new pins only)

Written 2026-12-23T18:33:38Z (date -u). Deliverables: keep/ (benchclk3.patch md5 3a5c5643889bbea4de77e4054a23d601, README.md,
tests/, MANIFEST.txt). Patch base claude/research 0ffb8934490 (`git apply --check` rc 0 on a fresh index of it; also rc 0
at the current tip ded84c39c0b: none of the 18 files changed in between). Main lands it in v34.1; I committed nothing.
Routed numbers: npnr_a18, nextpnr sha256 8eb763d9512916cd (toolchain.sh ok, keep/tests/out/toolchain_a18.txt).

## Result
- **B3-4 closed.** Every SLOW_MAX site the audit named, plus 4 more I found (fullstack_dump.sh, build_ps.sh run path,
  gsplit/run_env.sh, itercost/lengthen.sh; and corner_table / suite_table / board_lat_cmp / board_vs_gls_suite readers),
  takes the bench period from bench_sta.py or the BENCHRES line's fclk_ps, or refuses where it cannot (fullstack_dump,
  build_ps run path: their readers assume 12 ns). Tests: HEAD 24 FAIL / 8 PASS (controls), patched 32 PASS / 0 FAIL;
  t_build_ps HEAD FAIL / patched PASS on a real route. p_corner slowmax on tl1, end to end (n = 1): HEAD 12000, 9 pins
  at gate level, batch 2 latmin/latmax 54/118; patched bench_p=15000, 0 pins, 95/95 (= the audit's 15 ns copy, byte for
  byte); P = 34590 both; both PASS 11/11.
- **B3-10 closed.** bench_sta.py now times the synchronous part of async-tainted pins (FF and PS7), the D / CE of flops
  reset from an async source, async-reset release (recovery / removal, TSU / THD as stand-ins), and refuses a RAMB18 /
  DSP48 on the bench clock with a bench-clock path in. NEG (the audit's plant, cmp-identical): HEAD 15000 (GLS FAIL 4/11
  there, byte-identical to the audit's), patched 31000 (req 27977 = the audit's own STA to the ps; GLS PASS 11/11). Three
  more plants (tainted D, async SR release, RAMB on bench clock): HEAD 15000 x 3, patched 28000 / 32000 / REFUSED.
- **No real period changes: 14 / 14 routes** (all of the audit's), BENCHSTA line byte-identical HEAD vs patched at
  SLOW_MAX, worst and FAST_MIN (42 rows) and meas on tl1. Routes = research's records (sdf / trimmed fasm md5 14 / 14);
  HEAD's line = research's committed line at SLOW_MAX and FAST_MIN 14 / 14.
- **B3-2b, partial:** the functional ARADDR class is used for the newly timed PS7 pins only. With the name class the
  draft moved quadrec s4 12000 -> 14000 on a false 12538 ps (auto-named axi_araddr copy); the old pins keep the name class
  (prime / sqrtsub stay 15000 where 14000 would do; on the safe side; not changed).
- **B3-5:** README section 3 (what moves: tail_smax_ps, lat_smax_ns, and with v34.1 the edge / p_corner / gls.sh SLOW_MAX
  latencies; what does not: kwin / rtz, P, meas; do not mix rows across v34 or v34.1).

## Memo keys
stk_key and vck_key move (cells/gls/ps/bench_sta.py, build_ps.sh; research/tools/eventgraph/fullstack_dump.sh).
rck_key and rule_code do not (rule_code 8775aff33888, code_dirty=0 on the patched tree). dyn38 / dyn38c, the Dynamatic
pin, cells/rtl, dynamatic/, circt/ and every delay: untouched. No env knob added, no per-kernel switch.

## Predictions (PREDICTION.txt, 18:08:28Z)
P1 held with the final code; its named risk happened in the draft (qr4 -> 14000 via the name class) and the decision rule
fixed it (functional class on the new pins). P2 held (lines byte-identical; req_ps did not rise). P3 held (15000 FAIL,
34000 PASS; the final 31000 PASS too). P4 held (tl1 worst 12000; 14 / 14 at worst, req <= 8627 ps).

## Not shown / not fixed
Silicon; recovery checks in GLS (the model has none); the FFa / REC / RAMB plants in GLS; hold of the new classes beyond
the 14 routes; B3-2b on the old PS7 pins; p_corner end to end beyond tl1; margin_gate.sh's 60 us TBATCH (sized at 12 ns,
a HANG not a silent error); board_vs_gls_suite's draws k-only column (36 ns fixed); research/data record scripts.
Process note: toolchain.sh and the first rcache build ran from ~18:00Z, a few minutes before my CPU window (18:05Z).
