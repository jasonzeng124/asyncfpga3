# Item 39: collatz, automatic (flow v3, seed 6), its own judge and vectors, 2026-11-29 19:30-19:35 UTC: PASS, 17.66 ns per iteration

BOARD-QUEUE item 39, commands as written (claude/research df877aa713; the item's text is unchanged since 58cacb8250),
with research's 3d full-vector check and the judge's base (item 25, section 26's commands). Until now item 39 had run
only as item 42's judge base (last night); its own judge and the 3d check had not run.

**This run was the board agent's own addition, not a queue request.** While it ran, research marked items 39 / 41
"not needed" (queue at 1aaefa630a: flow v10 / v14 items have run the same kernels since).

Native toolchain: nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok.

**Builds.**
- Item 39: `build_bench.sh` exit 0, **sdf c56def07: the item's route**; bit 984b7c3e, ffmux_scan exit 0, harness
  clock closes at 103.52 MHz.
- Item 25 (the judge's base): exit 0, **sdf e001dc27** (the item's), `usinkeq2` count 1, bit c3a23874, ffmux_scan
  exit 0, 105.30 MHz.

| step | outcome |
|---|---|
| 3d: `xsdb_bench_vec.tcl` + `board_vec_judge.py col18` on item 39 | **PASS 17/17**, exit 0 |
| `loop_cost.sh collatz` on item 39 and on item 25 | 9 of 9 points right on each |
| `loop_cost_judge.py collatz lc_col_auto lc_col_eq` | **`=== PASS ===`**, exit 0: "step and base builds answered all 9 points correctly" |

**Per iteration on silicon: item 39 17.66 ns, item 25 36.00 ns (aclk 83.33 MHz); base / step 2.039.**

**Against the item's prediction:**
- Ratio over item 25 about 1.89 (35.92 -> 18.99 simulated, 1.892): the board gives **2.039**, 7.8 % higher.
- "Expect about 17.5 ns" (the 8 % rule the queue has since struck): the board gives 17.66 ns, the same as last night's
  17.66.
- Against the simulation at band 0.288: item 39 **-7.0 %** (18.99), item 25 **+0.2 %** (35.92). The two builds do not
  sit at the same distance from their simulations, which is where the ratio's 7.8 % comes from.

The sweep reaches only 15 iterations, all on the even branch, so the 12 ns counter step leaves about +- 0.24 ns on
each slope and +- 0.03 on the ratio (the board agent's arithmetic). The ratio's distance from 1.89 is about five times
that.

**Not asked for by the item:** `vec_slope.py` on the 3d vector log (`vec_slope_extra.txt`), calls of 1 to 334 steps
with their real mix of odd and even steps: **17.935 +- 0.015 ns per iteration** over 16 calls, 5.6 % under the
simulated 18.99.

**The die:** the August ring route ran 0.9240 of August at 19:27 and 0.9239 at 19:39, either side of items 39 and 41
(`../2026-11-29-late-session/`).

What differs from the queue's text: the original MLIR for item 25's build was set aside in the scratch folder, not
in /tmp; item 25's own judge against item 22 was not run (`stageC.sh` in the session folder is the exact sequence).

Files: `build_item39.log`, `build_item25.log`, `item*_toolchain.txt`; `vec_item39.log` and `vec_judge_item39.txt`;
`loop_cost_item*.log`, `loop_raw_item*/` (one xsdb log per point), `lc_col_auto.tsv`, `lc_col_eq.tsv`;
`judge_item39.txt` (the judge's output).
