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
