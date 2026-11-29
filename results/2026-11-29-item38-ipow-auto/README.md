# Item 38: ipow, the first automatic build (flow v3, seed 2), 2026-11-29 19:04-19:11 UTC: PASS, 21.66 ns per iteration

BOARD-QUEUE item 38 (claude/research 58cacb8250), commands as written, with research's 3d full-vector check and the
judge's base (item 19, section 20's commands). Native toolchain: nextpnr sha256 6460a0773a673b7d, every patch
fingerprint ok (not 6e5d2244 / 9c732bc6: a different build of the same source and patches).

**Builds.**
- Item 38: `build_bench.sh` exit 0, **sdf 81bbe268: the item's route**; bit 1b3cbf16, ffmux_scan exit 0, harness
  clock closes at 109.27 MHz.
- Item 19 (the judge's base): exit 0, **sdf a6a2951b** (the item's), `ucontrol_merge0_rlink (` count 1, bit
  35f58649, ffmux_scan exit 0, 98.41 MHz.

| step | outcome |
|---|---|
| 3d: `xsdb_bench_vec.tcl` + `board_vec_judge.py ipow17` on item 38 | **PASS 17/17**, exit 0 |
| `loop_cost.sh ipow` on item 38 and on item 19 | 11 of 11 points right on each |
| `loop_cost_judge.py ipow lc_ipow_auto lc_ipow_r` | **`=== PASS ===`**, exit 0: "step and base builds answered all 11 points correctly" |

**Per iteration on silicon: item 38 21.66 ns, item 19 37.93 ns (aclk 83.33 MHz); base / step 1.751.**

**Against the item's prediction:**
- Ratio over item 19 about 1.75 (39.78 -> 22.71 simulated, 1.752): the board gives **1.751**.
- "Expect about 21 ns" (the 8 % rule the queue has since struck): the board gives 21.66 ns.
- Against the simulation at band 0.288: item 38 **-4.6 %** (22.71), item 19 -4.7 % (39.78).

The sweep reaches only 31 iterations, so the 12 ns counter step leaves about +- 0.10 ns on each slope and +- 0.01 on
the ratio (the board agent's arithmetic).

**The die:** the August ring route ran 0.9237 of August at 19:01 and 0.9240 at 19:11, either side of this item
(`../2026-11-29-late-session/`).

What differs from the queue's text: item 19's own judge against item 13 was not run, only the build and sweep this
item's judge reads (`stageB.sh` in the session folder is the exact sequence).

Files: `build_item38.log`, `build_item19.log`, `item*_toolchain.txt`; `vec_item38.log` (the xsdb vector run) and
`vec_judge_item38.txt`; `loop_cost_item*.log`, `loop_raw_item*/` (one xsdb log per point), `lc_ipow_auto.tsv`,
`lc_ipow_r.tsv`; `judge_item38.txt` (the judge's output).
