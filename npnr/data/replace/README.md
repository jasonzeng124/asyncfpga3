# In-process re-place (NEXTPNR_SIZER_REPLACE): local checks, 2026-12-03

Scripts: scratch/rp/run.sh (one in-place sizing build of the v16 binary_search s3 spec, batch start sizes), regress2.sh
(board_rebuild.sh of board specs), proof3.sh (np_build_a17's proof 3). Predictions in PREDICTION.md, written before each run.

| run | toolchain | seed, knob | result | sdf / fasm / routed json |
|---|---|---|---|---|
| A | x29 | 3, REPLACE=2 | 73.76 MHz < 83, re-placed on 103, 5 evaluations, clean, 1504 s | 5bcac460 / 9f9c9f40 / c510828b |
| B | x28 | 103, unset | 5 evaluations, clean, 1440 s | 5bcac460 / 9f9c9f40 / c510828b |
| C | x30 | 3, REPLACE=2 | as A; attempt1/r1 set aside | 5bcac460 / 9f9c9f40 / c510828b |
| C2 | x31 (a17) | 3, REPLACE=2 | as A | 5bcac460 / 9f9c9f40 / c510828b |
| D, D2 | x30, x31 | unset | board_rebuild OK: v16 binary_search s1 a878618f, xorshift s1 963e37a4; (D2) v14_1b binary_search 49bac850 / 810f90ab | - |
| E | x31 | v14_1b bs seed 1, FMIN 78, REPLACE=1, sizer /bin/false | 77.74 < 78, re-place on 101, 71.41 < 78, refusal 'TIMING FAILED: 71.41 MHz < 78.00 MHz target' | - |

D's first launch exported v16's five knobs, which the v14 spec does not carry; it was stopped and rerun as regress2.sh
(knobs from each spec) before any result.

## C2's sizer summary.txt
```
round 1 bench_clock 73.7572 below fmin 83
re-place: attempt 1 missed; next seed
round 1 short 20 up 4 down 113 added 13 removed 187 refused 0 elements 269 seconds 220.44 bench_clock 88.2457
round 2 short 4 up 3 down 10 added 3 removed 13 refused 0 elements 259 seconds 176.969 bench_clock 88.2457
round 3 short 7 up 5 down 0 added 5 removed 0 refused 0 elements 264 seconds 175.782 bench_clock 88.2457
round 4 short 4 up 1 down 0 added 1 removed 0 refused 0 elements 265 seconds 194.535 bench_clock 88.2457
round 5 clean 0 up 0 down 0 added 0 removed 0 refused 0 elements 265 seconds 198.14 bench_clock 88.2457 final
```

## E's sizer summary.txt
```
round 1 bench_clock 77.7424 below fmin 78
re-place: attempt 1 missed; next seed
round 1 bench_clock 71.4133 below fmin 78
```
| C3 | x33 (knob-free a17) | 3, no knob | re-placed on 103 by default | 5bcac460 / 9f9c9f40 / c510828b |
| D3 | x33 | sizer off | the three board specs OK, byte for byte | - |
| E3b | x33 | v14_1b bs seed 1, sizer /bin/false, PNR_TIMEOUT 3600 | 8 attempts: 77.74, 71.41, 73.10, 76.76, 73.29, 70.25, 78.95, 75.83 MHz, then the refusal (E3 without the timeout stopped at attempt 5: 420 s) | - |
| C4 / D4 | x34 (a18) | the five flow knobs as constants | v16 bs s1 / xorshift s1 OK with the knobs in ENV and with them stripped; v14 bs changes (27c6fabb, control); bs3 from the stripped spec: 5bcac460 / 9f9c9f40 / c510828b | - |
