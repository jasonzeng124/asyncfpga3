#!/usr/bin/env bash
# v2 vectors for the force-mc tests BDC_MEM_XBLOCK makes emit. Domains read off each test's C; written arrays filled
# with values the kernel does not write. Expected values: memtb.py compiles the C (never from here).
set -euo pipefail
cd /tmp/bot/wtxb
V=/tmp/bot/scratch/xblock/vec; M="python3 research/tools/suite/memvec.py"
# test_memory_3(a[4], n): if (a[i] == n) a[i] = 0 -- load0 (bb1) then store1 (bb2), same word, every hit
$M test_memory_3 --seed 301 -o $V/test_memory_3.hex --call "4;a=list:4,1,4,4" --call "3;a=list:3,3,7,3" \
  --call "4;a=const:4" --call "2;a=list:-5,2,2,2" --call "0;a=const:0" --call "4;a=rand:-3,5"
# test_memory_7(a[4], n): a[i] = a[i-1] + a[i-2] + 5; if (a[i] > 0) a[i] = 0. store4 (bb2) of trip i is read by load0
# of trip i + 1: a = 20,-10,.. gives a[2] = 15 -> 0, a[3] = 0 - 10 + 5 = -5 (a stale 15 or 77 gives 0 instead)
$M test_memory_7 --seed 307 -o $V/test_memory_7.hex --call "4;a=list:20,-10,77,77" --call "4;a=list:-3,-1,9,9" \
  --call "4;a=list:-100,-200,5,5" --call "3;a=list:1,2,-50,-50" --call "4;a=rand:-30,30" --call "2;a=const:6"
# test_memory_8(a[4], n): x = a[i-1] + a[i-2] + 5; if (x > 0) { a[i-1] = a[i]; a[i] = 0; } -- 10,-3,-4,50: trip 3 reads
# the a[2] = 0 of trip 2 (x = 1 > 0, swap); a stale -4 gives x = -3 and no swap
$M test_memory_8 --seed 308 -o $V/test_memory_8.hex --call "4;a=list:10,-3,-4,50" --call "4;a=list:-1,-2,30,7" \
  --call "4;a=list:1,2,3,4" --call "4;a=list:-9,-9,-9,-9" --call "3;a=rand:-20,20" --call "4;a=rand:-20,20"
# test_memory_11(a[4]): a[i] = a[i-1] + a[i] (loop 1), then a[i] = a[i-1] (loop 2)
$M test_memory_11 --seed 311 -o $V/test_memory_11.hex --call ";a=list:1,10,100,1000" --call ";a=rand:-100000,100000" \
  --call ";a=list:-7,3,-2,9"
# test_memory_13 / 14 / 15 / 16 / 17 (a[4], b[4]): x = a[i]; if (b[i] > 5) { x = ...; b[i] = 0; } ...; a[i] = x
for k in 13 14 15 16 17; do
  $M test_memory_$k --seed 31$k -o $V/test_memory_$k.hex --call ";a=list:11,22,33,44;b=list:9,1,6,5" \
    --call ";a=rand:-1000,1000;b=rand:0,12" --call ";a=list:-5,-6,-7,-8;b=const:100" --call ";a=const:3;b=const:-4"
done
# threshold(th, red, green, blue [1000]): if (r + g + b <= th) r = g = b = 0
$M threshold --seed 320 -o $V/threshold.hex --call "0;red=rand:-100,100;green=rand:-100,100;blue=rand:-100,100" \
  --call="-50;red=rand:-1000,1000;green=rand:-1000,1000;blue=const:7"
# while_loop_2(a[1000]): while (a[i] != 0) i++; a[0] = i
$M while_loop_2 --seed 322 -o $V/while_loop_2.hex --call ";a=rand:1,100@37=0" --call ";a=rand:-9,-1@3=0@900=0" \
  --call ";a=list:5,0,7"
# wrap_if(a, b [100], c): x = a[i]; y = 3 x; if (x > 0) b[i] = (y + c) * 10; a[i] = (y - c) * 11
$M wrap_if --seed 324 -o $V/wrap_if.hex --call "7;a=rand:-1000,1000;b=const:-99" --call="-3;a=seq:-50,1;b=rand:-5,5"
# nested_conditionals_1 / 2 (a[100], c)
$M nested_conditionals_1 --seed 326 -o $V/nested_conditionals_1.hex --call "9;a=rand:-1000,1000" --call "0;a=seq:-50,1" \
  --call "3;a=rand:0,20"
$M nested_conditionals_2 --seed 328 -o $V/nested_conditionals_2.hex --call "9;a=rand:-1000,1000" --call "2;a=seq:-50,1" \
  --call="-4;a=rand:-3,6"
# insertion_sort(A[30], n)
$M insertion_sort --seed 330 -o $V/insertion_sort.hex --call "30;A=rand:-1000,1000" --call "30;A=seq:100,-3" \
  --call "17;A=rand:-5,5" --call "2;A=list:9,-9" --call "1;A=const:4"
# kmp(pattern[4] i8, input[1000] i8, kmpNext[4]) -> matches; kmpNext written (kmpNext[0] = 0 first, read in the loops)
$M kmp --seed 332 -o $V/kmp.hex --call ";pattern=list:1,2,1,2;input=rand:1,2;kmpNext=const:77" --call ";pattern=list:1,2,3,4;input=rand:1,4;kmpNext=const:-5"
# gemver(alpha, beta, u1, v1, u2, v2, y, z [30], a[900], w, x [30])
$M gemver --seed 334 -o $V/gemver.hex --call "2 -1;u1=rand:-3,3;v1=rand:-3,3;u2=rand:-3,3;v2=rand:-3,3;y=rand:-5,5;z=rand:-5,5;a=rand:-5,5;w=rand:-100,100;x=rand:-100,100"
# polyn_mult(a, b, out [100]) -> p
$M polyn_mult --seed 336 -o $V/polyn_mult.hex --call ";a=rand:-100,100;b=rand:-100,100;out=const:12345"
# path_profiling(a, b, var [20])
$M path_profiling --seed 338 -o $V/path_profiling.hex --call ";a=const:-1;b=const:-1;var=rand:-50,50" \
  --call ";a=const:7;b=const:7;var=seq:0,1"
# kernel_2mm(alpha, beta, tmp, A, B, C, D [100]); kernel_3mm(A..G [100])
$M kernel_2mm --seed 340 -o $V/kernel_2mm.hex --call "3 -2;tmp=const:999;A=rand:-20,20;B=rand:-20,20;C=rand:-20,20;D=rand:-20,20"
$M kernel_3mm --seed 342 -o $V/kernel_3mm.hex --call ";A=rand:-20,20;B=rand:-20,20;C=rand:-20,20;D=rand:-20,20;E=const:999;F=const:-999;G=const:5"
# covariance(data[900], symmat[900], mean[30])
$M covariance --seed 344 -o $V/covariance.hex --call ";data=rand:-100,100;symmat=const:-7;mean=const:13"
# jacobi_1d_imper(A, B [100])
$M jacobi_1d_imper --seed 346 -o $V/jacobi_1d_imper.hex --call ";A=rand:-100,100;B=const:-77"
# cnn(input[38], bias[12], weight[43], C[114], output[120])
$M cnn --seed 348 -o $V/cnn.hex --call ";input=rand:-10,10;bias=rand:-50,50;weight=rand:-10,10;C=const:-3;output=const:-1"
