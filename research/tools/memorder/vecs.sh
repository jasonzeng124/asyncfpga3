#!/usr/bin/env bash
# vecs.sh -- v2 vectors for the seven LSQ tests bdc's deps rule accepts (research/data/memorder/README.md), in the
# suite's places: research/data/suite/vec/K.hex (the gate's calls) and K_rtl.hex (every call, RTL), C copied byte for
# byte into research/data/suite/dynsrc/K/ from DYN (Dynamatic's integration tests; not edited). Domains are read off
# each test's C (below); every written array is filled with values the kernel does not write, so a lost or stale
# store is visible on read-back. Expected values never come from here: oracle_mem.sh compiles the C.
# Then the UB check of every file (ORACLE_UBCHECK=1, at 1 and 2 runs per call: the bench's GATE_NRUNS).
set -euo pipefail
cd "$(dirname "$0")/../../.."
DYN=${DYN:-/tmp/bot/repo/dynamatic/integration-test}
V=research/data/suite/vec; M="python3 research/tools/suite/memvec.py"; S="python3 research/tools/suite/vecsub.py"
for k in atax bicg divergent_paths loop_array test_memory_9 test_smallbound while_loop_1; do
  d=$(find "$DYN" -type d -name "$k" | head -1); mkdir -p research/data/suite/dynsrc/$k
  cp "$d/$k.c" "$d/$k.h" research/data/suite/dynsrc/$k/
done
# atax(A[20][20], x, y, tmp [20]): t = tmp[i] + sum_j A[i][j] x[j]; y[j] += A[i][j] t (a read-modify-write of y[j] on
# every outer trip: the deps list's store5 -> load3); tmp[i] = t. |A| <= 200, |x| <= 100, |tmp| <= 1000, |y| <= 1e6
# keep every sum in int over two runs (|t| <= 1000 + 2 * 20 * 200 * 100, |y| <= 1e6 + 2 * 20 * 200 * |t|).
$M atax --seed 201 -o $V/atax_rtl.hex \
  --call ";A=rand:-10,10;x=rand:-100,100;y=rand:-1000000,1000000;tmp=rand:-1000,1000" \
  --call ";A=const:1;x=seq:0,1;y=const:-1;tmp=const:0" \
  --call ";A=seq:-200,1;x=const:-3;y=seq:0,7;tmp=rand:-1000,1000"
# bicg(a[30][30], s, q, p, r [30]) -> tmp: s[j] += r[i] a[i][j] (store4 -> load2, every outer trip); q[i] = q[i] +
# sum_j a[i][j] p[j]. |a| <= 450, |p|, |r| <= 100 (at most 15 where a reaches 450), |s|, |q| <= 1e6: in int over two runs.
$M bicg --seed 203 -o $V/bicg_rtl.hex \
  --call ";a=rand:-10,10;s=rand:-1000000,1000000;q=rand:-1000000,1000000;p=rand:-100,100;r=rand:-100,100" \
  --call ";a=const:1;s=const:-1;q=seq:0,1;p=seq:0,1;r=const:2" \
  --call ";a=seq:-450,1;s=const:0x5a5a5a5;q=const:0;p=const:-3;r=seq:-15,1"
# divergent_paths(a, b [100]): x = a[i] ^ 0xff; a[i] = x + 2; b[i] = 3 x (load0 <-> store1 on a). |a| <= 715827000 keeps
# 3 x and x + 2 in int, also on the second run (|a| grows by at most 257).
$M divergent_paths --seed 205 -o $V/divergent_paths_rtl.hex \
  --call ";a=rand:-715827000,715827000;b=rand:-2147483648,2147483647" --call ";a=seq:0,1;b=const:-1" \
  --call ";a=const:7;b=const:0x5a5a5a5a"
# loop_array(n, k, c[10]): c[i] = k + c[i-1] for 1 <= i < n (a read-after-write at distance 1: store1 -> load0).
# n <= 10 (c[10]); |c[0]| + 9 |k| <= INT_MAX. Random fills differ from the recurrence, so a stale c[i-1] shows.
$M loop_array --seed 207 -o $V/loop_array.hex \
  --call "10 7;c=rand:-200000000,200000000" --call "10 -1;c=const:5" --call "2 100;c=seq:0,1" \
  --call "1 5;c=const:-1" --call "0x80000000 5;c=rand:-1000,1000" --call "10 0;c=rand:-1000,1000" \
  --call "3 -200000000;c=list:200000000,9,9"
# test_memory_9(a[4], n): a[i] = 5 a[i-1] for 1 <= i < n (store1 -> load0, distance 1). n <= 4; |a[0]| <= 17179869.
$M test_memory_9 --seed 209 -o $V/test_memory_9.hex \
  --call "4;a=rand:-17179869,17179869" --call "4;a=list:3,0,0,0" --call "3;a=const:-7" --call "1;a=const:9" \
  --call "0;a=const:-1" --call "0x80000000;a=const:1" --call "4;a=list:-17179869,1,2,3"
# test_smallbound(x[2][2], y[2]): x[i][j] = y[i] + x[0][0] (store2 -> load1: x[0][0] is rewritten first and read on
# every later trip). |x|, |y| <= 2e8 keeps two runs in int.
$M test_smallbound --seed 211 -o $V/test_smallbound.hex \
  --call ";x=rand:-200000000,200000000;y=rand:-200000000,200000000" --call ";x=list:5,0,0,0;y=list:1,2" \
  --call ";x=seq:1,1;y=list:-3,7" --call ";x=const:-1;y=list:4,-4"
# while_loop_1(a, b [1000]): while (sum < 1000) { sum = a[i] + b[i]; a[i] = sum; i++; } (load0 <-> store2 on a).
# Defined only if the exit comes by i = 999 on both runs; |a| + |b| <= INT_MAX.
$M while_loop_1 --seed 213 -o $V/while_loop_1_rtl.hex \
  --call ";a=rand:0,99@20=1000;b=rand:0,99" --call ";a=const:999;b=seq:0,1" \
  --call ";a=rand:-1000000,1000000@999=2000;b=const:-1" --call ";a=const:0@500=1000;b=const:1"
# the gate's files: thousands of host words per call cost the decoded-netlist gate ~14 min per 1000 accesses
split() { k=$1; shift; $S $V/${k}_rtl.hex $V/$k.hex "$@"; }
split atax 0; split bicg 0; split divergent_paths 0 1; split while_loop_1 0
for k in atax bicg divergent_paths loop_array test_memory_9 test_smallbound while_loop_1; do
  f=$V/$k.hex; [ -f $V/${k}_rtl.hex ] && f=$V/${k}_rtl.hex
  for r in 1 2; do
    u=$(ORACLE_UBCHECK=1 ORACLE_RUNS=$r research/tools/suite/oracle_mem.sh $k $f 2>&1 >/dev/null | tail -1 | cut -c1-200)
    e=$(ORACLE_RUNS=$r ORACLE_MEMOUT=/tmp/bot/mo_memexp_${k}_$r.txt research/tools/suite/oracle_mem.sh $k $f 2>/dev/null | tr '\n' ' ')
    echo "$k runs=$r calls=$(grep -c '^// call' $f) out0: $e ubcheck: ${u:-clean} memout_lines=$(wc -l < /tmp/bot/mo_memexp_${k}_$r.txt)"
  done
done
