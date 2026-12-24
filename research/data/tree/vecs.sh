#!/usr/bin/env bash
# vecs.sh -- v2 vectors for the five LSQ tests the arbiter tree lets emit (research/data/tree/README.md), in the
# suite's places: research/data/suite/vec/K_rtl.hex (every call, RTL) and K.hex (the gate's calls), C copied byte for
# byte into research/data/suite/dynsrc/K/ from DYN (Dynamatic's integration tests; not edited). Domains are read off each
# test's C (below); expected values never come from here: oracle_mem.sh compiles the C. Then the UB check of every file
# (ORACLE_UBCHECK=1, at 1 and 2 runs per call: the bench's GATE_NRUNS).
# matrix_power(mat[20][20], row, col, a [20]): mat[k][row[p]] += a[p] * mat[k-1][col[p]], k = 1..19 (the deps list:
# store5 -> load2 / load4 -- a row value repeats within p, a read-modify-write of one word at distance >= 1). Call 0:
# row in 0..9, col in 10..19 (never written: no growth across k), |a|, |mat| <= 1000 -- in int over two runs. Call 1:
# row / col anywhere, a = one 1 (at p = 3) and zeros, |mat| <= 1000 (growth linear in k). Call 2: row = const 5 (every p
# hits one word: the longest RAW run), col in 6..19 (never column 5: no growth across k), a = seq -10.., |mat| <= 100.
# test_memory_5(a[4], n): a[i] = a[i-1] + a[i-2] + 5, 2 <= i < n (store2 -> load0 / load1, distances 1 and 2). n <= 4.
# test_memory_6(a[4], n): the same, then a[i-1] = 0 (store3 after store2, both RAW on the next trip's loads).
# triangular(x[10], n, a[10][10]): for i = n-1 .. 0, k = i-1 .. 0: a[k][n] -= a[k][i] * x[i] (store3 -> load2: a[k][n]
# rewritten on every i). n <= 9 keeps a[k][n] inside its row (Dynamatic's main uses n = N = 10, one past it).
# |a| <= 1000, |x| <= 100: |a[k][n]| <= 1000 + 2 * 9 * 1e5 over two runs.
# pivot(x[1000], a[1000], n, k): for i = k+1 .. n: x[k] = tmp; tmp = x[k] - a[i] * x[i] (store0 -> load1: x[k] written
# then read in one trip). 0 <= k, n <= 999 keep x[k], x[i] in bounds. |a|, |x| <= 100: |tmp| <= 999 * 1e4.
# Three suite kernels that compile for the first time with the tree (cloud fixtures, MC with no deps; their only blocker
# was a controller with three or four accessors):
# test_memory_10(a[4], n): a[i] = a[i] + a[i+1] + 5, 0 <= i < n - 1 (loads a[i], a[i+1], store a[i]). n <= 4 and n > INT_MIN
# (n - 1 is computed: n = -5 stands for the negative case),
# |a| <= 1e8 in int over two runs.
# test_memory_12(a[4]): every trip a[0] = 0, a[1] = 1, a[2] = 2, and a[3] = 3 on odd trips (four stores, the last in
# another block); filled with values the kernel never writes.
# test_memory_18(x[4], y[4]): x[i] = x[i] * y[i] + x[0], 1 <= i < 4. |x|, |y| <= 100: |x| <= 1e6 + 1e4 over two runs.
set -uo pipefail
cd "$(dirname "$0")/../../.."
DYN=${DYN:-/tmp/bot/repo/dynamatic/integration-test}
V=research/data/suite/vec; M="python3 research/tools/suite/memvec.py"; S="python3 research/tools/suite/vecsub.py"
for k in matrix_power test_memory_5 test_memory_6 triangular pivot test_memory_10 test_memory_12 test_memory_18; do
  d=$(find "$DYN" -type d -name "$k" | head -1); mkdir -p research/data/suite/dynsrc/$k
  cp "$d/$k.c" research/data/suite/dynsrc/$k/; [ -f "$d/$k.h" ] && cp "$d/$k.h" research/data/suite/dynsrc/$k/
done
$M matrix_power --seed 301 -o $V/matrix_power_rtl.hex \
  --call ";mat=rand:-1000,1000;row=rand:0,9;col=rand:10,19;a=rand:-1000,1000" \
  --call ";mat=rand:-1000,1000;row=rand:0,19;col=rand:0,19;a=const:0@3=1" \
  --call ";mat=rand:-100,100;row=const:5;col=rand:6,19;a=seq:-10,1"
$M test_memory_5 --seed 303 -o $V/test_memory_5.hex \
  --call "4;a=rand:-100000000,100000000" --call "4;a=list:1,2,0,0" --call "3;a=const:-7" --call "2;a=const:9" \
  --call "0;a=const:-1" --call "0x80000000;a=const:1" --call "4;a=list:-100000000,3,0x5a5a5a5,7"
$M test_memory_6 --seed 305 -o $V/test_memory_6.hex \
  --call "4;a=rand:-100000000,100000000" --call "4;a=list:1,2,9,9" --call "3;a=const:-7" --call "2;a=const:9" \
  --call "0;a=const:-1" --call "0x80000000;a=const:1" --call "4;a=list:-100000000,3,0x5a5a5a5,7"
$M triangular --seed 307 -o $V/triangular_rtl.hex \
  --call "9;x=rand:-100,100;a=rand:-1000,1000" --call "5;x=seq:1,1;a=seq:0,1" --call "1;x=const:3;a=const:-2" \
  --call "0;x=const:3;a=const:4" --call "0xffffffff;x=const:5;a=const:6" --call "9;x=const:-1;a=rand:-1000,1000"
$M pivot --seed 309 -o $V/pivot_rtl.hex \
  --call "100 2;x=rand:-100,100;a=rand:-100,100" --call "999 0;x=rand:-100,100;a=rand:-100,100" \
  --call "5 5;x=const:3;a=const:4" --call "3 10;x=const:7;a=const:1" --call "20 18;x=seq:1,1;a=const:-1"
$M test_memory_10 --seed 311 -o $V/test_memory_10.hex \
  --call "4;a=rand:-100000000,100000000" --call "4;a=list:1,2,3,4" --call "2;a=const:-7" --call "1;a=const:9" \
  --call "0;a=const:-1" --call "0xfffffffb;a=const:1" --call "3;a=list:-100000000,3,0x5a5a5a5,7"
$M test_memory_12 --seed 313 -o $V/test_memory_12.hex \
  --call ";a=rand:-2147483648,2147483647" --call ";a=const:-1" --call ";a=list:3,2,1,0"
$M test_memory_18 --seed 315 -o $V/test_memory_18.hex \
  --call ";x=rand:-100,100;y=rand:-100,100" --call ";x=list:7,1,2,3;y=const:-1" --call ";x=list:0,5,6,7;y=seq:1,1" \
  --call ";x=const:-3;y=const:0"
# the gate's files: thousands of host words per call cost the decoded-netlist gate ~14 min per 1000 accesses
split() { k=$1; shift; $S $V/${k}_rtl.hex $V/$k.hex "$@"; }
split matrix_power 0; split triangular 0 1; split pivot 0 4
for k in matrix_power test_memory_5 test_memory_6 triangular pivot test_memory_10 test_memory_12 test_memory_18; do
  f=$V/$k.hex; [ -f $V/${k}_rtl.hex ] && f=$V/${k}_rtl.hex
  for r in 1 2; do
    u=$(ORACLE_UBCHECK=1 ORACLE_RUNS=$r research/tools/suite/oracle_mem.sh $k $f 2>&1 >/dev/null | tail -1 | cut -c1-200)
    e=$(ORACLE_RUNS=$r ORACLE_MEMOUT=/tmp/bot/tree_memexp_${k}_$r.txt research/tools/suite/oracle_mem.sh $k $f 2>/dev/null | tr '\n' ' ')
    echo "$k runs=$r calls=$(grep -c '^// call' $f) out0: $e ubcheck: ${u:-clean} memout_lines=$(wc -l < /tmp/bot/tree_memexp_${k}_$r.txt)"
  done
done
