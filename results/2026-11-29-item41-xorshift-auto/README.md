# Item 41: xorshift, automatic (flow v3, seed 8), its own judge and vectors, 2026-11-29 19:36-19:39 UTC: PASS, 19.37 ns per iteration

BOARD-QUEUE item 41, commands as written (claude/research df877aa713; the item's text is unchanged since 58cacb8250),
with research's 3d full-vector check. Until now item 41 had run only as item 43's judge base (last night); its own
judge and the 3d check had not run.

**This run was the board agent's own addition, not a queue request.** While it ran, research marked items 39 / 41
"not needed" (queue at 1aaefa630a: flow v10 / v14 items have run the same kernels since).

Native toolchain: nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok.

**Build.** `build_bench.sh` exit 0, **sdf 3497ca67: the item's route**; bit 52a5a1fd, ffmux_scan exit 0, harness
clock closes at 108.52 MHz.

**The judge's base (item 33) was not rebuilt:** its sweep is the one taken at 18:59 UTC in the same session for
item 37 (`../2026-11-29-item37-xorshift-x55a10/`, sdf 7f0c0592, ring 0.9237 then). The tsv the judge read is copied
here as `lc_xor_a.from_stageB_1859.tsv`.

| step | outcome |
|---|---|
| 3d: `xsdb_bench_vec.tcl` + `board_vec_judge.py xor19` on item 41 | **PASS 19/19**, exit 0 |
| `loop_cost.sh xorshift` on item 41 | 9 of 9 points right |
| `loop_cost_judge.py xorshift lc_xor_auto lc_xor_a` | **`=== PASS ===`**, exit 0: "step and base builds answered all 9 points correctly" |

**Per iteration on silicon: item 41 19.37 ns, item 33 18.22 ns (aclk 83.33 MHz); base / step 0.941.**

**Against the item's prediction:**
- Ratio over item 33 about 0.93 (18.71 -> 20.11 simulated, 0.930): the board gives **0.941**.
- "Expect about 18.5 ns on the board": the board gives 19.37 ns (last night as item 43's base: 19.38).
- Against the simulation at band 0.288: item 41 **-3.7 %** (20.11).

The sweep reaches 256 iterations, so the 12 ns counter step leaves about +- 0.014 ns on each slope (the board agent's
arithmetic).

**The die:** the August ring route ran 0.9240 of August at 19:27 and 0.9239 at 19:39, either side of items 39 and 41
(`../2026-11-29-late-session/`).

Files: `build_item41.log`, `item41_toolchain.txt`; `vec_item41.log` and `vec_judge_item41.txt`;
`loop_cost_item41.log`, `loop_raw_item41/` (one xsdb log per point), `lc_xor_auto.tsv`,
`lc_xor_a.from_stageB_1859.tsv`; `judge_item41.txt` (the judge's output).
