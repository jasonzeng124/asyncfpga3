# Item 37: xorshift x55a10 (the hand recipe, seed 21), 2026-11-29 18:55-19:01 UTC: PASS, 15.89 ns per iteration

BOARD-QUEUE item 37 (claude/research 58cacb8250), commands as written, with research's 3d full-vector check and the
judge's base (item 33, section 34's commands). Native toolchain: nextpnr sha256 6460a0773a673b7d, every patch
fingerprint ok (not 6e5d2244 / 9c732bc6: a different build of the same source and patches).

**Builds.**
- Item 37: `build_bench.sh` exit 0, **sdf 42b4fb4c: the item's route**; bit 1f1479a2, ffmux_scan exit 0, harness
  clock closes at 105.37 MHz.
- Item 33 (the judge's base): exit 0, **sdf 7f0c0592** (the item's), `uforkdec0 (` count 1, bit a0430841, ffmux_scan
  exit 0, 96.67 MHz.

| step | outcome |
|---|---|
| 3d: `xsdb_bench_vec.tcl` + `board_vec_judge.py xor19` on item 37 | **PASS 19/19**, exit 0 |
| `loop_cost.sh xorshift` on item 37 and on item 33 | 9 of 9 points right on each |
| `loop_cost_judge.py xorshift lc_xor_x55a10 lc_xor_a` | **`=== PASS ===`**, exit 0: "step and base builds answered all 9 points correctly" |

**Per iteration on silicon: item 37 15.89 ns, item 33 18.22 ns (aclk 83.33 MHz); base / step 1.147.**

**Against the item's prediction:**
- Ratio over item 33 about 1.13 (18.71 -> 16.49 simulated, 1.135): the board gives **1.147**.
- "The board should show about 15.2 ns" (the 8 % rule the queue has since struck): the board gives 15.89 ns.
- Against the simulation at band 0.288: item 37 **-3.6 %** (16.49), item 33 -2.6 % (18.71).

The sweep reaches 256 iterations, so the 12 ns counter step leaves about +- 0.014 ns on each slope (the board agent's
arithmetic).

**The die:** the August ring route ran 0.9237 of August at 18:52 and 0.9237 at 19:01, either side of this item
(`../2026-11-29-late-session/`).

For reference, not the same session: item 43 (flow v10 xorshift) measured 16.00 ns last night with the ring at 0.9229.

What differs from the queue's text: the original MLIR was set aside in the scratch folder, not in /tmp
(`stageB.sh` in the session folder is the exact sequence); item 33's own judge against item 27 was not run, only the
build and sweep this item's judge reads.

Files: `build_item37.log`, `build_item33.log`, `item*_toolchain.txt`; `vec_item37.log` (the xsdb vector run) and
`vec_judge_item37.txt`; `loop_cost_item*.log`, `loop_raw_item*/` (one xsdb log per point), `lc_xor_x55a10.tsv`,
`lc_xor_a.tsv`; `judge_item37.txt` (the judge's output).
