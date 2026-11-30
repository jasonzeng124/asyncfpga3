# claude/board: what the board said

Results from the EBAZ4205, run by the board agent on the owner's desktop (the board is on that desktop's
JTAG cable; AMD Vivado Lab 2026.1 xsdb + hw_server). One folder per run under `results/`, named
`YYYY-MM-DD-what`. Each holds the raw logs the judge read, the judge's own output (`measure.log`) and a
README with the verdict. Paths are repo-relative; `$VIVADO_LAB` and `$TC` stand for the tool folders.

Outcomes are PASS / FAIL / HANG / NOT RUN, as the item's own judge reports them. Nothing here is edited
by hand after the judge ran.

| date (UTC) | run | outcome |
|---|---|---|
| 2026-11-29 04:0x | [item 36: CARRY4 / MUXF7 band](results/2026-11-29-item36-carry/) | PASS on both routes |
| 2026-11-29 04:1x | [August 128-ring route, re-measured](results/2026-11-29-ring128-aug-rerun/) | every ring 7.7 % faster than in August |
| 2026-11-29 04:3x-04:5x | [item 42: flow v10 collatz, judged against item 39](results/2026-11-29-item42-collatz-v10/) | PASS: 13.94 ns per iteration (item 39: 17.66) |
| 2026-11-29 04:5x-05:00 | [item 43: flow v10 xorshift, judged against item 41](results/2026-11-29-item43-xorshift-v10/) | PASS: 16.00 ns per iteration (item 41: 19.38) |
| 2026-11-29 05:06-07:10 | [item 44: the whole v10 suite](results/2026-11-29-item44-suite-v10/) | **50 of 50 kernels PASS** |
| 2026-11-29 07:1x | [item 45: the guard pair](results/2026-11-29-item45-guard/) | guarded 3 of 3 PASS; unguarded partners PASS (item 44) |
| 2026-11-29 07:1x | [item 46: the latch-fed race pair](results/2026-11-29-item46-race-pair/) | unpadded PASS, padded PASS |
| 2026-11-29 07:2x | [item 47: quadrec v13 beside v10](results/2026-11-29-item47-quadrec/) | both PASS; latency 0.582x v10's (GLS 0.588) |
| 2026-11-29 18:06-18:16 | [the evening session: August ring route twice, and how the two passes went](results/2026-11-29-evening-session/) | 0.9238 / 0.9237 of August (last night 0.9229) |
| 2026-11-29 18:09-18:12 | [item 48: the August collatz bitstream, re-measured](results/2026-11-29-item48-aug-collatz/) | PASS 19/19; kernel loop 1.0005x August while the rings sit at 0.9238 |
| 2026-11-29 18:12-18:16 | [item 49: flow v14 collatz beside item 42](results/2026-11-29-item49-collatz-v14/) | both PASS 17/17; 13.25 vs 14.29 ns per iteration, ratio 1.078 (predicted 1.057, range 1.02-1.09) |
| 2026-11-29 18:01-18:04 | [item 50: RAMB18 / slice FF band, second pair](results/2026-11-29-item50-ram-ff-band/) | PASS on both routes; RAM y 0.30 / 0.30, FF 0.36 / 0.46. Research withdrew these bits at 18:21; see the third build below |
| 2026-11-29 18:41-19:42 | [the late session: August ring route seven times, around items 50, 51, 37, 38, 40, 39, 41](results/2026-11-29-late-session/) | 0.9237 / 0.9237 / 0.9237 / 0.9240 / 0.9239 / 0.9240 / 0.9239 of August |
| 2026-11-29 18:44-18:47 | [item 50, third build: RAMB18 / slice FF band](results/2026-11-29-item50-ram-ff-band-build3/) | PASS on both routes; RAM y 0.30 / 0.31, FF 0.44 / 0.45, LUT x 0.226 / 0.225 |
| 2026-11-29 18:47-18:52 | [item 51: the store token, fill v14 with and without it](results/2026-11-29-item51-store-token/) | both PASS 5/5; 27.37 vs 21.55 ns per iteration, ratio 1.270 (predicted 1.28, range 1.20-1.36) |
| 2026-11-29 18:55-19:01 | [item 37: xorshift x55a10, the hand recipe](results/2026-11-29-item37-xorshift-x55a10/) | PASS; vectors 19/19; 15.89 ns per iteration (item 33: 18.22), ratio 1.147 (predicted 1.13) |
| 2026-11-29 19:04-19:11 | [item 38: ipow, the first automatic build](results/2026-11-29-item38-ipow-auto/) | PASS; vectors 17/17; 21.66 ns per iteration (item 19: 37.93), ratio 1.751 (predicted 1.75) |
| 2026-11-29 19:14-19:20 | [item 40: collatz64, automatic](results/2026-11-29-item40-collatz64-auto/) | PASS; vectors 18/18; 22.88 ns per iteration (item 26: 35.51), ratio 1.552 (predicted 1.53) |
| 2026-11-29 19:30-19:35 | [item 39: collatz, automatic, its own judge and vectors (board agent's addition)](results/2026-11-29-item39-collatz-auto/) | PASS; vectors 17/17; 17.66 ns per iteration (item 25: 36.00), ratio 2.039 (predicted 1.89) |
| 2026-11-29 19:36-19:39 | [item 41: xorshift, automatic, its own judge and vectors (board agent's addition)](results/2026-11-29-item41-xorshift-auto/) | PASS; vectors 19/19; 19.37 ns per iteration (item 33: 18.22), ratio 0.941 (predicted 0.93) |
| 2026-11-29 20:15-20:59 | [item 53: flow v14 part 1b, 18 kernels (15 with memories)](results/2026-11-29-item53-suite-v14-1b/) | **18 of 18 kernels PASS**, 95 calls; ring 0.9239 before, 0.9238 after |
| 2026-11-29 21:22-21:26 | [item 52: the in-place store token, test_stdint v14 with and without it](results/2026-11-29-item52-inplace-token/) | both PASS 4/4; 4629 vs 3321 ns per call, ratio 1.394 (predicted 1.34, range 1.25-1.43); ring 0.9244 / 0.9244 |
| 2026-11-29 22:19-22:56 | [item 53b: flow v14 part 1b's resumed routes, 11 memory kernels](results/2026-11-29-item53b-suite-v14-1b-r1/) | **11 of 11 kernels PASS**, 24 calls; ring 0.9241 before, 0.9238 after |
| 2026-11-29 23:04-23:13 | [item 54: make it fail on purpose, v14 collatz, the loop-exit compare's delay line shortened 9 to 1](results/2026-11-29-item54-margin-collatz-ucmpi2/) | 9 / 7 / 5 / 4 elements **PASS** 17/17; 3 / 2 / 1 **FAIL** (HANG). First failing step 3 (predicted 2); ring 0.9237 before, 0.9240 after |
| 2026-11-29 23:20-23:23 | [item 54 follow-up (the board agent's own): the same bits at 64, 8 and 1 transactions per call](results/2026-11-29-item54-followup-edge/) | 4 elements **PASS** 17/17, 1088 of 1088 transactions; 3 elements **FAIL** every time, on the call after a completed call of 2 or more loop iterations; ring 0.9240 |
| 2026-11-30 00:17-01:17 | [item 53c: flow v14 part 1a, 18 loop and memory-loop kernels](results/2026-11-30-item53c-suite-v14-1a/) | **18 of 18 kernels PASS**, 216 calls; collatz 13.16 and collatz64 20.58 ns per iteration; ring 0.9239 before and after |
| 2026-11-30 04:01-04:09 | [item 55: make it fail on purpose, the second route: v10 collatz64, the loop-exit compare's delay line shortened 13 to 3](results/2026-11-30-item55-margin-collatz64-ucmpi2/) | 13 / 11 / 9 / 8 / 7 elements **PASS** 18/18; 6 / 5 / 3 **FAIL** (HANG; one wrong value at 3). First failing step 6, the GLS's own (predicted 7 or 6); 7 solid over 1188 transactions; ring 0.9244 before, 0.9241 after |
| 2026-11-30 08:08-08:21 | [item 56: a second RAM port, test_stdint (in-place against two-port) and mul_example (flow v14 against two-port)](results/2026-11-30-item56-twoport-ram/) | **all four PASS** (4/4, 4/4, 3/3, 3/3), every array right; test_stdint 3312 vs 1827 ns per call, ratio 1.813 (predicted 1.85, range 1.73-1.98); mul_example 5384 vs 2600 ns, ratio 2.071 (predicted 2.09, range 1.96-2.23); ring 0.9243 / 0.9245 |
| 2026-11-30 11:59-12:20 | [item 53d: flow v14 part 1a's resumed routes, 8 loop kernels](results/2026-11-30-item53d-suite-v14-1a-r1/) | **8 of 8 kernels PASS**, 115 calls; with items 53 / 53b / 53c, 55 of 55 flow v14 seed-1 routes pass on silicon; ring 0.9238 before, 0.9239 after |
| 2026-11-30 12:57-13:04 | [item 57: the second RAM port on image_resize (30 x 30 in place), flow v14 against two-port](results/2026-11-30-item57-twoport-image-resize/) | **both PASS 2/2**, every array right; 47640 vs 23916 ns per call, ratio 1.992 (predicted 1.93, range 1.81-2.06); ring 0.9240 / 0.9239 |
| 2026-11-30 17:45-17:57 | [the board agent's own idle-time run: the two-port routes of items 56 / 57 at 1, 2, 3, 8 and 64 transactions per call](results/2026-11-30-own-twoport-runs-per-call/) | **20 of 20 runs PASS**, 858 transactions (702 on the two-port routes), every array right. image_resize's check at 2 transactions is the fill itself (`c - (c - a) = a`); at 1 and 3 both its routes return `c - a` right; ring 0.9235 / 0.9236 |
| 2026-11-30 18:45-19:11 | [idle-time list I1, repeat 1: the two margin ladders (items 54 and 55) again](results/2026-11-30-idle-I1-ladders-repeat1/) | **neither edge moved**: collatz passes at 4 and FAILS at 3, collatz64 passes at 7 and FAILS at 6, as predicted; all 15 steps repeat the first runs call for call. The operating point did not move either (ring 0.9237 / 0.9236 / 0.9237) |
| 2026-11-30 19:19-20:27 | [item 59: the second RAM port on 26 more routes (7 kernels x up to 4 seeds)](results/2026-11-30-item59-twoport-26-routes/) | **26 of 26 PASS**, 101 calls, every array right (predicted 26 of 26); ring 0.9237 before, 0.9240 after |
| 2026-11-30 20:34-20:44 | [items 60 / 60b: the npnr bot's patched nextpnr on silicon, test_stdint and mul_example two-port routes against the installed toolchain's](results/2026-11-30-item60-npnr-patched-routes/) | **all four PASS**, every array right; tfc / ref per call **0.941** (predicted 0.91, 0.87-0.95) and **0.736** (predicted 0.73, 0.68-0.79); ring 0.9240 / 0.9238 |
| 2026-11-30 20:53-20:59 | [item 61: make it fail on purpose, a third line: v14 lfsrfind's found test UCMPI0 shortened 11 to 3](results/2026-11-30-item61-margin-lfsrfind-ucmpi0/) | 11 / 9 / 8 / 7 elements **PASS** 10/10; 6 / 5 / 4 / 3 **FAIL** (HANG after `break`, no wrong value). First failing step 6, the GLS's own (predicted 6 or 7); the line was on the critical path (21.05 to 18.98 ns per iteration from 11 to 7); ring 0.9239 |
