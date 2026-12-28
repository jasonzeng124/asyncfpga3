# h13c (PROGRAM open work 13 c): the logic floor, ours and Dynamatic's

Helper h13c of cluster-research-34200543-1, 2026-12-24/25. The brief is BRIEF.txt and the report REPORT.md (v3,
2026-12-25T06:30:43Z). The prediction, PREDICTION.txt, was stamped 2026-12-24T20:18:27Z, before any floor number.
Main landed it after the checks below. Everything here is static analysis of routed SDFs with prjxray delays. No
board, no GLS.

## Layout

- **Patch files** (committed first, as the helper's h13c_repo.patch; the patch file itself is not kept):
  - research/tools/h13c/: floor.py (the model is its docstring), agg.py, collect.py, reading.py, mdtable.py.
  - here: spec/, cyc/, freq/, freq.sha256, routes_o.tsv, routes_d.tsv (the farm drafts' inputs).
  - results/: floor_{table,routes,loops}.tsv and reading.txt. These are byte-identical to the top-level copies below.
- **The helper's keep/, at this directory's top level:**
  - PREDICTION.txt, PROGRESS.txt, MANIFEST.txt;
  - floor_table.tsv (per kernel), floor_routes.tsv (per route), floor_loops.tsv (per loop), reading.txt;
  - evsplit_all.tsv (the farm's event-graph split, 28 kernels), routes_in.tsv, list_floor_all.txt, freq_summary.txt;
  - out/ (every floor.py dump), neg/ (negative controls), sens/ (--amb-fwd), logs/, draft/ (floor13c_o.sh and
    floor13c_d.sh, NOT filed), example_rebuild_k1more.sh.
- **Scripts:** keep/scripts/ = research/tools/h13c/. The 18 run scripts (runfloors.py, refresh.sh, rebuild.sh, ...)
  hold the helper's /tmp paths and are a record, not a tool. research/tools/h13c/farmcyc.py is main's (below).
- **MANIFEST.txt paths:** `X` = research/data/h13c/X; `scripts/X` = research/tools/h13c/X. To check, from this
  directory (the patch line is skipped):

      sed 's|^scripts/|../../tools/h13c/|' MANIFEST.txt | awk -F'\t' '$1!="h13c_repo.patch"{print $2"  "$1}' | md5sum -c --quiet

  551 / 551 OK at landing, rc 0.

## Checks by main before landing (2026-12-25T06:15-06:40Z, CPU 16)

- **MANIFEST:** 551 / 551 against $SHARED/helpers/h13c/keep before the copy, and again on the landed copy.
- **Patch:** `git apply --check` OK at 977874b0bf2, then applied. Its five scripts and four result files equal keep's.
- **The aggregate tables, reproduced byte for byte.** agg.py reruns on the kept out/ dumps and produce the same
  floor_table.tsv, floor_routes.tsv and floor_loops.tsv. It prints "ours/F_ours 5.787, dyn/F_dyn 2.735,
  F_ours/F_dyn 0.946, ours/dyn 2.011". agg.py also reads a cycle file per ours route (the event graph's "TOTAL chain
  ... inter-wire ... other" line). The helper's copies (/tmp/bot/tmp/h13c/rc2/*/cyc.txt) were not kept.
  - **With the cycle column at "-":** every column is identical except the split. That is 9 of 39 columns in the
    table (16 kernels) and 4 of 18 in routes (64 rows).
  - **With the farm's own cycle files:** farmcyc.py takes each one from results/<src>/<task>/auto/cyc_<it>.txt on
    origin/claude/cluster. It checks that the task's result.txt names the route's sdf (64 / 64) and that the file
    is the task's final iteration (64 / 64). All three tables are then byte-identical.

        python3 research/tools/h13c/farmcyc.py research/data/h13c/evsplit_all.tsv research/data/h13c/routes_in.tsv \
            $W/cyc --out-json-dir research/data/h13c/out > $W/routes.tsv
        python3 research/tools/h13c/agg.py $W/out $W/routes.tsv research/data/gapbreak/gapbreak.tsv $W/table.tsv \
            $W/routes_out.tsv --kt research/data/v34/table_v341b/kernel_table.tsv --loops-out $W/loops.tsv

  - **NEG 1:** with "TOTAL chain" set to 1 in dot2 s2's farm cycle file, routes and table differ.
  - **NEG 2:** with varshift s2 pointed at another farm task (v34w2b_l/2), farmcyc.py reports MISMATCH, rc 1.
- **One floor recomputed from the route.** floor.py ran on ours varshift s2 from
  $SHARED/rcache/o_varshift_s2_43c8d1e9_c74dafd8_2dc4edc1_7d92e9ba.rc (r/xray.sdf + the routed json), with the farm
  cycle file, this checkout's frontend_u4 fixture and freq/varshift@front_u4.csv, in 13 s.
  - The .txt dump is byte-identical to out/ours_varshift_s2.txt: F_iter 25448 and 10766 ps, the checks, the split.
  - The .json differs only in the input path strings and in the order of two equal-weight condition arcs. It is equal
    once those are ignored. The report notes that this order is Python set order.

Not re-done here:
- the other 79 ours floors and all 80 Dynamatic floors (Dynamatic's routes were local rebuilds, not kept);
- the 36 local board_rebuild runs and the 80 Dynamatic rebuilds (the helper's logs/ show "OK -- sdf <table's>" and
  FASM-EQUAL 80 / 80);
- the negative controls in neg/ and the sensitivity run in sens/;
- the farm drafts' start tests.

## Toolchain

- **Ours:** the farm's table routes. Their nextpnr is per route in floor_routes.tsv: m11 2dc4edc13efbf58f on the
  kernels listed in REPORT.md's Provenance, a21 e5015ac1c00ecc25 on the rest.
- **Dynamatic:** a21 e5015ac1c00ecc25 on every route; toolchain.sh a21 rc 0 (logs/toolchain_a21.txt).
- **No new route was made for this analysis.** The varshift s2 recheck read the cached m11 route.

## Result (REPORT.md "Answer"; 160 routes = 20 kernels x 4 seeds x 2 sides; SLOW_MAX)

- **The floor F** sums, over loops, the routed loop-carried data path per iteration multiplied by header executions.
  The path counts logic cells and routed wire, cut at every storage element, with no handshake, delay element or
  clock.
- **Ours** is 5.79x above its own floor (1.83-23.7), **Dynamatic 2.73x** (1.18-11.7). The two floors are nearly the
  same logic: F_ours / F_dyn is 0.95 (0.63-1.60). The gap between the two circuits (ours / Dyn 2.01 over these 20
  kernels) is overhead above the floor.
- **Short recurrences** (crc32buf, dot2, fir, gather, if_loop_2, memsum, share_test_1/2): we sit 3.9-8.8x above
  our floor, Dynamatic 1.2-2.2x. Inter-wire + other are 38-94 % of our cycle there: handshake and control wiring
  (item 14) plus delay-line margin (item 2).
- **Long recurrences** (collatz, varshift, digitdiv, quadrec, while_loop_3): we sit 1.8-2.4x above our floor, and
  the chain is most of the cycle (item 11 lowers the floor itself).
- **Exit-test-bound loops** (single_loop, nested_loop, loop_path) need speculation on both sides. The Dynamatic
  builds measured contain no speculator.
- **Limits:** 20 of the 36 table kernels, not a random sample (the other 16 are in the drafts). Memory-carried
  recurrences and per-call latency are outside F.
