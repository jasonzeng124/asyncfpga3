#!/usr/bin/env bash
# v2 vectors for the store-before-load fork's tests (research/data/memorder/sl). Domains read off each test's C; written
# arrays filled with values the kernel never writes. Expected values: memtb.py / oracle_mem.sh compile the C (never from here).
# Run from a checkout whose build/frontend/K/comp/handshake_transformed.mlir has K's signature (the LSQ or force-mc form).
set -euo pipefail
cd "$(dirname "$0")/../../../../.."
V=research/data/suite/vec; M="python3 research/tools/suite/memvec.py"
# sl_raw(a[16], b[16], c[16], n): a[b[i]] = s + i; s += 3 * a[c[i]], with c[i] in {b[0..i]} (every word read was written
# earlier in the call: run-stable). Call 1: c = b, every trip reads its own store; call 2 mixed same-trip / earlier-trip
# reads with repeats; zero trips (n = 0, n = -3); one trip; one word every trip; alternating same / previous trip.
$M sl_raw --seed 501 --range=-900000,-800001 -o $V/sl_raw.hex \
  --call "16;b=seq:0,1;c=seq:0,1" \
  --call "16;b=list:3,7,3,9,1,1,12,5,7,0,15,2,3,8,8,14;c=list:3,3,7,9,3,1,12,7,5,0,9,15,2,8,3,14" \
  --call "0;b=seq:0,1;c=seq:0,1" \
  --call "1;b=const:5;c=const:5" \
  --call "16;b=const:6;c=const:6" \
  --call "8;b=list:15,14,13,12,11,10,9,8,0,0,0,0,0,0,0,0;c=list:15,15,13,13,11,11,9,9,0,0,0,0,0,0,0,0" \
  --call="-3;b=seq:0,1;c=seq:0,1"
# test_memory_4(a[4], n): a[i] = x; x = a[i + 1] for i < n - 1 (x = 0 first): a[0] becomes 0 when n >= 2, the rest keep
# their words (the load never reads the word its store writes). n <= 4 (N); a[0] never 0 on entry, so a missed store shows.
$M test_memory_4 --seed 504 -o $V/test_memory_4.hex \
  --call "4;a=list:7,-3,9,11" --call "2;a=list:-5,6,-7,8" --call "3;a=rand:-1000,1000@0=55" --call "1;a=list:9,9,9,9" \
  --call "0;a=list:4,3,2,1" --call="-5;a=list:1,2,3,4" --call "4;a=rand:-1000000,1000000@0=-77"
