# Item 40: collatz64, automatic (flow v3, seed 5), 2026-11-29 19:14-19:20 UTC: PASS, 22.88 ns per iteration

BOARD-QUEUE item 40 (claude/research 58cacb8250), commands as written, with research's 3d full-vector check and the
judge's base (item 26, section 27's commands). Native toolchain: nextpnr sha256 6460a0773a673b7d, every patch
fingerprint ok (not 6e5d2244 / 9c732bc6: a different build of the same source and patches).

**Builds.**
- Item 40: `build_bench.sh` exit 0, **sdf 9585dde4: the item's route**; bit 8edf4fc4, ffmux_scan exit 0, harness
  clock closes at 101.97 MHz.
- Item 26 (the judge's base): exit 0, **sdf 6982a9d5** (the item's), `usinkeq2` count 1, bit c23c9048, ffmux_scan
  exit 0, 112.11 MHz.

| step | outcome |
|---|---|
| 3d: `xsdb_bench_vec.tcl` + `board_vec_judge.py c6419` on item 40 | **PASS 18/18**, exit 0 |
| `loop_cost.sh collatz64` on item 40 and on item 26 | 10 of 10 points right on each |
| `loop_cost_judge.py collatz64 lc_c64_auto lc_c64_eq` | **`=== PASS ===`**, exit 0: "step and base builds answered all 10 points correctly" |

**Per iteration on silicon: item 40 22.88 ns, item 26 35.51 ns (aclk 83.33 MHz); base / step 1.552.**

**Against the item's prediction:**
- Ratio over item 26 about 1.53 (36.27 -> 23.71 simulated, 1.530): the board gives **1.552**.
- "Expect about 21.8 ns" (the 8 % rule the queue has since struck): the board gives 22.88 ns.
- Against the simulation at band 0.288: item 40 **-3.5 %** (23.71), item 26 -2.1 % (36.27).

The sweep reaches only 30 iterations (all on the even branch), so the 12 ns counter step leaves about +- 0.11 ns on
each slope and +- 0.01 on the ratio (the board agent's arithmetic).

**Not asked for by the item:** `vec_slope.py` on the 3d vector log (`vec_slope_extra.txt`), where the calls run 1 to
949 steps with their real mix of odd and even steps: **23.015 +- 0.017 ns per iteration** over 17 calls, 2.9 % under
the simulated 23.71.

**The die:** the August ring route ran 0.9240 of August at 19:11 and 0.9239 at 19:20, either side of this item
(`../2026-11-29-late-session/`).

What differs from the queue's text: the original MLIR for item 26's build was set aside in the scratch folder, not
in /tmp; item 26's own judge against item 24 was not run, only the build and sweep this item's judge reads
(`stageB.sh` in the session folder is the exact sequence).

Files: `build_item40.log`, `build_item26.log`, `item*_toolchain.txt`; `vec_item40.log` (the xsdb vector run) and
`vec_judge_item40.txt`; `loop_cost_item*.log`, `loop_raw_item*/` (one xsdb log per point), `lc_c64_auto.tsv`,
`lc_c64_eq.tsv`; `judge_item40.txt` (the judge's output).
