# In-process re-place test (tc/x29 = x28 + NEXTPNR_SIZER_REPLACE), written before the runs (14:58 UTC 12-03)
A: x29, binary_search s3 (v16 spec, batch start sizes), seed 3, NEXTPNR_SIZER_REPLACE=2: the first route misses the
   bench clock at 73.76 MHz (as on x26), nextpnr re-places itself on seed 103 and sizes that route.
B: x28, same, seed 103 fresh: A's final sdf, fasm and routed json are byte-identical to B's.
A's wall time - B's = one first route (pack + place + route), a few minutes.

## 15:25 UTC: tc/x30 = x29 + the same re-place for placer1's validity defect and for a bench clock below FMIN after
the rounds; a failed attempt's round dirs and race_lines.txt move to DIR/attemptK first
C: x30, as A: same three md5s as A / B (5bcac460 / 9f9c9f40 / c510828b); sizer dir has attempt1/r1, no stale files.
D: x30 with the knob unset rebuilds v16 binary_search_s1 and xorshift_s1 board specs byte for byte (board_rebuild OK).

## 15:48 UTC: tc/x31 = a17 candidate (npnr-dev 61f0d8b1 = a16 f88248b8 + re-place; router pin knobs reverted)
C2: x31 as A: sdf 5bcac460, fasm 9f9c9f40, json c510828b again.
D2: x31, knob unset: v16 binary_search s1 (a878618f), xorshift s1 (963e37a4) and v14_1b binary_search (np_build's gate,
    sdf 49bac850 / trimmed fasm 810f90ab) all board_rebuild OK.
E (15:55 UTC): proof3.sh on x31 (v14_1b binary_search, FMIN 78, REPLACE=1, sizer /bin/false): attempt 1 misses at
77.74 MHz, re-place on seed 101; seed 101's first route most likely >= 78 (then the sizer fails, the route stays and
board_rebuild prints a new sdf, NOT the route judged); if seed 101 is also < 78, the run ends TIMING FAILED. Either
outcome is deterministic and is the farm's expected result.

## 18:29 UTC: tc/x33 = x32 with the owner's "a fix is just fixed" (PROGRAM fc6fd9ea38): no NEXTPNR_SIZER_REPLACE (always up
to 8 attempts), no NEXTPNR_SIZER_FMIN (the bar is --freq), no NEXTPNR_SIZER_ROUNDS (6), no NEXTPNR_LUT_PIN_STA (the
report always charges the pins)
C3: x33, bs3 seed 3, no REPLACE: re-placed on 103 by default; sdf 5bcac460, fasm 9f9c9f40, json c510828b.
D3: x33, sizer off: v16 binary_search s1 a878618f, xorshift s1 963e37a4, v14_1b binary_search 49bac850 / 810f90ab.
E3: proof3b (v14 bs, sizer /bin/false, --freq 83): 77.74 misses, re-place on 101 (71.41, misses), then seeds 201..701
    until one meets 83 or the 8th refuses; deterministic, whichever it is becomes np_build_a17's proof 3 expectation.

## 18:51 UTC: E3 ended at attempt 5 on build_bench.sh's default PNR_TIMEOUT (420 s bounds the whole nextpnr run, re-places
included): not a nextpnr failure. E3b = E3 with PNR_TIMEOUT=3600; prediction as E3 (attempts 1-4 as E3: 77.74, 71.41,
73.10, 76.76; then 401.. until one meets 83 or the 8th refuses).

## 19:05 UTC: tc/x34 = x33 + the five adopted flow knobs as constants (LUT_PIN_DELAY, LUT_A6 (min 0.05), ASYNC_DPATH = 1,
ASYNC_DPATH_ALL = 1, ASYNC_CTRL = 0.95); the env vars are ignored
D4: v16 binary_search s1 / xorshift s1 board specs, with their ENV (knobs, now ignored) and with every NEXTPNR_* stripped
    from ENV (v16_noknob/): all four board_rebuild OK (a878618f, 963e37a4).
    Control: v14_1b binary_search (built without the knobs) is NOT reproduced any more (its sdf changes).
C4: bs3 seed 3 from the stripped spec: 5bcac460 / 9f9c9f40 / c510828b (the sizer's path sees the same constants).
