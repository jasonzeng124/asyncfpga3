# validation: the 12 public-suite kernels, ported (README.md rows 10-21)

**State (2026-12-21, research session cluster-research-33829571-1, a subagent): ported and checked locally, before
any route.** Each kernel is `kernels/<name>/<name>.{c,h}` in Dynamatic's test form, with `vec.hex` (bench format),
`vec.exp` (the C's answers) and, for the memory kernels, `vec.memexp` (the C's final arrays). No route, no GLS, no
nextpnr; nothing of the flow was changed or tuned; `bdc/`, `cells/`, `research/tools/` untouched. **RTL checks are
zero-wire-delay pre-route simulations (cells/sim/bd_prims_sim.v arcs): they say the compiled graph computes the C's
answers, nothing about timing or the routed design.**

## Rules applied (the agent's brief)

Changed only what `bdc/frontend.sh` (Dynamatic's frontend) or the bench (cells/hw/gen_bench.py and its oracles
research/tools/suite/oracle.sh / oracle_mem.sh) needs; every change is stated in the .c header and below, one line
each. Algorithms, loop structure, constants and operators as written; C types as written unless the frontend or the
bench refused them, then the smallest change that passes (stated with the refusal it answers). Expected values come
only from the C (oracle.sh for <= 2 words of 32 / 64-bit arguments, else oracle_mem.sh on a `// benchvec` file).

## How each kernel was checked

| step | command | notes |
|---|---|---|
| frontend | `./bdc/frontend.sh K` (default settings: no BDC_* / FE_* set) | writes build/frontend/K/ |
| lsq | `grep -c lsq build/frontend/K/comp/handshake_transformed.mlir` | 0 for all 12 |
| emit | `python3 bdc/emit.py build/frontend/K/comp/handshake_transformed.mlir --no-top -o /tmp/...` | |
| expected | `research/tools/suite/oracle.sh K < vec.hex > vec.exp` (v1 files); `research/tools/suite/oracle_mem.sh K vec.hex > vec.exp` (v2 files); the 4 memory kernels with `ORACLE_RUNS=2 ORACLE_MEMOUT=vec.memexp`, as the flow's edge_task.sh / board_suite.sh run it (identical to RUNS=1 for all four: their inputs are read-only) | recomputed from the final C after the last edit: all 12 identical |
| UB | `ORACLE_UBCHECK=1 research/tools/suite/oracle_mem.sh K F` (gcc -fsanitize=undefined,address, no -fwrapv, fatal on the first report); the v1 files through a temporary `// benchvec` copy | every vector clean, same answers as vec.exp; negative controls: bit_count x = -1 and fibcall n = 47 stop with "signed integer overflow" |
| vector rules | `veclint.py vec.hex vec.exp` (v1); veclint's answer rules by a scratch script for v2 (veclint reads only the two-word format) | no two consecutive answers equal, at most a quarter 0 |
| RTL, scalar | `python3 bdc/simcheck.py build/frontend/K/comp/handshake_transformed.mlir --c-oracle --timeout-us 400` | PASS = every vector right, token counts right |
| RTL, memory / narrow | `research/tools/suite/rtl_bench.sh K kernels/K/vec.hex kernels/K/vec.exp WORK [kernels/K/vec.memexp]` (GATE_NRUNS 2, the gate's verdict code) | the bench's own Verilog (emit --host-mem + gen_bench.py); also prime (see its row) |

## The table

Widths are the handshake.func's (`build/frontend/K/comp/handshake_transformed.mlir`). Frontend steps that fired are
from frontend.sh's own log (4d unroll x2, 4e predicate x4, 4c urem).

| # | kernel | original (file: function) | changes (each one line) | frontend widths (args -> result) | vectors | frontend / lsq / emit / RTL | RTL wall |
|---|---|---|---|---|---|---|---|
| 10 | fibcall | Malardalen fibcall.c: fib() | 1. fib renamed fibcall.<br>2. main() in Dynamatic's test form (CALL_KERNEL), the original main's n = 30. | n i32 -> out0 i32 | vec.hex v1, 13 calls: n = 30 (original), 46, 0, 45, 3, 1, 10, 2, 24, 37, 5, 44, 20 (range 0..46); veclint ok (11 distinct, 0 zeros) | ok (4d: unrolled x2) / 0 / ok / simcheck **PASS 13/13** | 3 s |
| 11 | prime | Malardalen prime.c: prime() (+ divides(), even()) | 1. The typedefs bool / uint and the prototypes moved to prime.h (the oracle's driver includes only the header).<br>2. main() in test form on the original main's 513239; swap(), used only by that main, dropped. | n i32 -> out0 **i8** (bool) | v1, 12 calls: 2, 1, 21649, 988027 (= 991 x 997), 513239, 1000000, 999983, 9, 3, 0, 5, 994009 (= 997^2); answers alternate 1 / 0: **veclint FAIL by construction** (6 of 12 are 0: a 0 / 1 answer cannot have no two consecutive equal AND at most a quarter 0; the alternation was kept) | ok (4c: urem -> udiv/mul/sub; 4d: not unrolled, divider) / 0 / ok / simcheck **no verdict** (12 vectors, ~1925 divider trips: still running at 57 min when this agent's own background time limit stopped it); rtl_bench **PASS 12/12** as 4 parallel subsets of 3 vectors (GATE_NRUNS=1), every subset PASS 3/3 | simcheck > 57 min (stopped); bench subsets 981 / 737 / 958 / 705 s |
| 12 | usqrt | MiBench basicmath/isqrt.c: usqrt() | 1. The result memcpy'd through `struct int_sqrt *q` is the return value, xor-folded as fold64 (`return (int)(a ^ (a >> 32));`); signature `int usqrt(unsigned long x)`.<br>2. #include <string.h> / "snipmath.h" dropped (memcpy, struct int_sqrt).<br>3. main() in test form, the original TEST main's 0x3fed0169. | x i64 -> out0 i32 | v1, 14 calls: 144 (-> 12 * 65536, the original's own example), 32 (-> 370727, ditto), 0, 1, 0x3fed0169, 0xffffffff, 0x123456789abcdef0 (high word never read), 2, 2^31, 10^6, 0xffffffff00000004, 100, 2^30, 3; veclint ok (14 distinct, 1 zero) | ok (4d: unrolled x2) / 0 / ok / simcheck **PASS 14/14** | 20 s |
| 13 | bit_count | MiBench bitcount/bitcnt_1.c: bit_count() | 1. #include "bitops.h" -> bit_count.h, defining CDECL empty as the original's extkword.h does on this compiler.<br>2. main() in test form. | x i64 -> out0 i32 | v1, 14 calls, 0 <= x <= LONG_MAX (a negative x is UB: its last step is LONG_MIN - 1): 0x0123456789abcdef, 0, LONG_MAX, 1, single bits at 31 / 32 / 62, 0x0555555555555555, 0xffffffff, 0x7fffffff00000000, 0x00000fff00000fff, 7, 0x7f7f7f7f7f7f7f7f, 0x8001; veclint ok (10 distinct, 1 zero) | ok (4e: predicated x4) / 0 / ok / simcheck **PASS 14/14** | 5 s |
| 14 | modul64 | Embench aha-mont64/mont64.c: modul64() | 1. Result (uint64) xor-folded as fold64 (`return (int)(x ^ (x >> 32));`), return type uint64 -> int written on the name's line (oracle*.sh read a definition from one line; the original has it on the line above).<br>2. #include "support.h" / <stdlib.h> / <stdio.h> dropped; uint64 / int64 typedefs and <stdint.h> in modul64.h.<br>3. main() in test form on the benchmark's abar = modul64(a, 0, m). | x, y, z i64 -> out0 i32 | v2 (6 words), 13 calls, x < z: the benchmark's own three calls on its a, b, m (abar, bbar, (a*b) mod m), 2^64 mod m, z = 1, z = 2^64 - 1 with x = z - 1, x with bit 63 set, small z (3, 11, 10^9 + 7, 2^32 + 1, 2^32 + 15); 12 distinct, 1 zero | ok (4d: not unrolled, "a new intrinsic call") / 0 / ok / simcheck **PASS 13/13** | 534 s |
| 15 | xbingcd | Embench aha-mont64/mont64.c: xbinGCD() | 1. xbinGCD renamed xbingcd.<br>2. Its two results (*pu = u; *pv = v;) returned instead, xor-folded as fold64: `return (int)((u ^ v) ^ ((u ^ v) >> 32));`; signature `int xbingcd (uint64 a, uint64 b)`, return type on the name's line.<br>3. #include "support.h" / <stdlib.h> / <stdio.h> dropped; uint64 typedef and <stdint.h> in xbingcd.h.<br>4. main() in test form on the benchmark's xbinGCD(2^63, m). | a, b i64 -> out0 i32 | v2 (4 words), 13 calls, a = 0 or 2^k (k <= 63), b odd: (2^63, m) first, a = 1, 2, 8, 2^10, 2^31, 2^32, 2^33, 2^47, 2^62, 2^63, 0; 12 distinct, 0 zeros (two candidates with u == v, answer 0, were replaced) | ok (4e: not predicated, its data-dependent loop is not single-block) / 0 / ok / simcheck **PASS 13/13** | 18 s |
| 16 | crcu8 | CoreMark core_util.c: crcu8() | 1. Return type ee_u16 written on the name's line (oracle*.sh).<br>2. #include "coremark.h" -> crcu8.h with the two typedefs it uses (ee_u8, ee_u16) as posix/core_portme.h has them.<br>3. main() in test form. | newval **i8**, crc **i16** -> out0 **i16** | v2 (2 words: oracle.sh takes only 32 / 64-bit arguments), 12 calls: (0x5a, 0x1234), (0, 0), (0xff, 0xffff), (1, 0), (0x80, 0x8000), ...; 12 distinct, 1 zero | ok (4d: unrolled x2) / 0 / ok / simcheck **refuses** (`arguments newval:i8, crc:i16 do not fit 2 32-bit words`: it drives 32 / 64-bit arguments only); rtl_bench **PASS 12/12** | 12 s (bench) |
| 17 | expint | Malardalen expint.c: expint() (+ foo()) | 1. **The three signed divides made 32-bit** by casts (`c=b+(int)a/(int)c;`, `fact *= (int)-x/i;`, `del = (int)-fact/(i-nm1);`): as written the frontend refuses the kernel (lower-cf-to-handshake: `'handshake.divsi' op failed to verify that lhs should be of ChannelType carrying IntegerType data of width 32`). All else stays 64-bit.<br>2. Result (long) xor-folded as fold64 at both returns, return type long int -> int.<br>3. Prototypes in expint.h; main() in test form on the original main's (50, 1). | n i32, x i64 -> out0 i32 | v2 (3 words), 15 calls: x <= 1 leg (50, 1) (original), (50, -24), (2, 1), (101, -24), (1, -20), (30, -12), (-60, -8), (77, -9), (120, -16); x > 1 leg (20, 2), (0, 41), (-17, 10), (5, 11), (0, 30), (1, 30); 15 distinct, 0 zeros. Each: UB-free, x > 1 leg returns from its loop, and **the port's answer equals the as-written C's (64-bit divides)** | as written: **frontend REFUSED** (i64 divsi); with change 1: ok (4d: not unrolled, divider) / 0 / ok / simcheck **PASS 15/15** | 3209 s |
| 18 | crc32buf | MiBench telecomm/CRC32/crc_32.c: crc32buf() + crc_32_tab + UPDC32 (crc.h) | 1. Pointer walk -> array with an index: `char *buf` -> `char buf[CRC32BUF_N]` (256, chosen here), `++buf` -> `++i` (new `size_t i = 0`), `*buf` -> `buf[i]`.<br>2. The global table crc_32_tab is its third argument (`UNS_32_BITS crc_32_tab[256]`); UPDC32 unchanged.<br>3. UNS_32_BITS = unsigned int, not DWORD (unsigned long, 64-bit): the bench refuses 64-bit memory elements (gen_bench.py: `memref 'crc_32_tab' has 64-bit elements ... not supported`); every entry < 2^32, values unchanged.<br>4. `size_t len` -> `unsigned long len` (same type here): as written translate-llvm-to-std types the size_t argument i32 against its i64 uses (`'arith.cmpi' op requires all operands to have the same type`).<br>5. Result (DWORD) xor-folded as fold64: `return (int)(~oldcrc32 ^ (~oldcrc32 >> 32));` (= the CRC complemented, the upper half being all ones).<br>6. <stdio.h> / "crc.h" -> crc32buf.h (BYTE, DWORD, UPDC32, UNS_32_BITS); crc32file(), updateCRC32(), main dropped.<br>7. main() in test form, making the table with the bitwise algorithm (checked equal to the original's), because translate-llvm-to-std translates every global of the file. | buf memref<256xi8>, len i64, crc_32_tab memref<256xi32> -> out0 i32 | v2 (2 words + 256 + 256), 12 calls, the original table verbatim in each: "The quick brown fox jumps over the lazy dog" (-> beb05cc6 = ~0x414fa339, the standard CRC-32), "123456789" (-> 340bc6d9 = ~0xcbf43926, the CRC-32 check value), len 0, 1, 2, 7, 100, 128, 255, 256 (random, all 0x00, all 0xff, 0..127); 12 distinct, 0 zeros | ok (4d: unrolled x2, then made again rolled: criterion C fails, 3 accessors on each controller) / 0 / ok / rtl_bench **PASS 12/12**, arrays read back = C | 44 s |
| 19 | edn_fir | Embench edn/libedn.c: fir() (N 100, ORDER 50) | 1. fir renamed edn_fir.<br>2. Sized array parameters from fir's own loops: array1[N], coeff[ORDER], output[N - ORDER]; as written (unsized `[]`) translate-llvm-to-std segfaults.<br>3. output: long int -> int: the bench refuses 64-bit memory elements (`memref 'output' has 64-bit elements`); every stored sum >> 15 fits int (\|sum\| <= 50 * 2^30), values unchanged; sum stays long.<br>4. const dropped from array1, coeff: oracle_mem.sh's driver does not compile with const (`assignment of read-only location`).<br>5. Return type void written on the name's line (oracle_mem.sh).<br>6. <string.h> / "support.h" dropped; N, ORDER in edn_fir.h; main() in test form. | array1 memref<100xi16>, coeff memref<50xi16>, output memref<50xi32> -> void | v2 (0 words, 100 + 50 + 50), 8 calls (2500 MACs per call): the benchmark's in_a / in_b (as stored, before its vec_mpy1), all -32768 (-> 1638400 each), all 32767 x -32768, an impulse 32767 at array1[49] (output = coeff reversed), ramps, random full range, random small coeff, alternating extremes; output filled with other values first | ok (4d: inner loop unrolled x2, kept: criterion C holds) / 0 / ok / rtl_bench **PASS 8/8**, arrays = C | 905 s |
| 20 | ns_search | Malardalen ns.c: foo() + keys, answer | 1. foo renamed ns_search.<br>2. The globals it reads are array arguments after x: `int ns_search(int x, int keys[5][5][5][5], int answer[5][5][5][5])`.<br>3. main() in test form on x = 400 and the original arrays filled by loops (equal to the initializers: checked); as written, the 4-D global initializers abort translate-llvm-to-std (`Unhandled constant element type`). | x i32, keys memref<625xi32>, answer memref<625xi32> -> out0 i32 | v2 (1 + 625 + 625), 13 calls; the original arrays verbatim (read from ns.c, FIND_TARGET undefined) in 8: x = 400 (original, not found -> -1), 0, 401 (last element), -5, 2, 4, 1, 3; then keys[2][0][0][4] = 77 (an answer the original leaves 0), random keys / answers, a match only at the last element, INT_MIN keys, random; 12 distinct, 0 zeros | ok (4d: unrolled x2, made again rolled: criterion C, 3 accessors) / 0 / ok / rtl_bench **PASS 13/13**, arrays = C | 269 s |
| 21 | countnegative | TACLeBench kernel/countnegative/countnegative.c: countnegative_sum() | 1. countnegative_sum renamed countnegative.<br>2. Its four results (globals countnegative_postotal, _poscnt, _negtotal, _negcnt) go to one output array `int result[4]`, in that order.<br>3. `matrix Array` written `int Array[ MAXSIZE ][ MAXSIZE ]` (the typedef expanded): as written translate-llvm-to-std segfaults.<br>4. MAXSIZE and matrix in countnegative.h; the other functions / globals dropped; main() in test form with the original generator (seed 0). | Array memref<400xi32>, result memref<4xi32> -> void | v2 (0 words, 400 + 4), 10 calls: the original's data (result {1537870, 400, 0, 0}: its checksum 0x1778de holds), random +-5e6, all -1, all 5368709 (Ptotal 2147483600), all -5368709, -200..199, random small, an INT_MIN element, 1,-2,3,-4,0, all 0; result filled with other values first | ok (4d: unrolled x2, made again rolled: criterion C, 6 accessors) / 0 / ok / rtl_bench **PASS 10/10**, arrays = C | 188 s |

## Findings

1. **expint, as written, is refused by Dynamatic's own frontend**: its handshake `divsi` verifies 32-bit operands only,
   and the kernel's three `long` divides are i64. Both sides of the comparison run this frontend, so as written
   neither side builds expint. The port follows the brief's "smallest change that passes": the three divides are cast
   to 32 bits; the 64-bit values, multiplies and adds stay. On all 15 vectors the port's answers equal the as-written C's
   (64-bit divides), checked on the host; over the grid n -60..120, x -60..60, 8811 (n, x) are UB-free for the port and
   5185 of them agree with the as-written C (they differ where a divide operand leaves 32 bits; no such vector is in
   vec.hex). README's PREDICTION for expint (0.40) named "64-bit multiplies and signed divides"; the dividers are now
   32-bit. Keeping this row, or recording expint as a frontend refusal like complexdiv, is the researcher's decision.
2. **expint's x > 1 leg has defined behaviour only on tiny inputs**: `h *= del` overflows long unless the loop returns
   on trip 1 or 2 (367 UB-free (n, x) with x > 1 in that grid, all with n <= 20 and x <= 41). The original main's own
   "short path" call (50, 21) is UB. So the vectors on that leg run 1-2 trips; the long work is the x <= 1 leg (100
   trips, plus the nm1-trip inner loop when 1 <= nm1 <= 100). It returns `ans` unset if it never returns from the
   loop; a host harness checked that every x > 1 vector does return.
3. **Changes the brief did not list.** Each was forced by a tool, and each is stated in its .c:
   - return type on the function name's line, because oracle.sh / oracle_mem.sh read a definition from one line
     (modul64, xbingcd, crcu8, edn_fir);
   - `const` dropped from array parameters, because oracle_mem.sh's driver does not compile with it (edn_fir);
   - a `size_t` argument written as `unsigned long`, because translate-llvm-to-std types it i32 (crc32buf);
   - unsized array parameters, and a typedef'd array parameter, crash translate-llvm-to-std with a segfault
     (edn_fir, countnegative);
   - 64-bit memory elements are refused by the bench (crc32buf's table, edn_fir's output);
   - translate-llvm-to-std translates every global of the file, even one only main uses, and aborts on 4-D
     initializers (ns_search). crc32buf's 1-D table global translated without error, but it was moved into main as
     well, so no file has a global.
4. **prime cannot pass veclint**: its answer is a bool. The vectors alternate 1 / 0, so no two consecutive answers are
   equal and half of them are 0.
5. **xbingcd's fold is u ^ v**, so it is 0 whenever u == v (seen for (1, 1) and (2^62, 2^63 + 1)). Those vectors were
   replaced. A fold cannot see u and v swapped.
6. **What the frontend did** (its own rules, nothing set):
   - edn_fir's inner loop was unrolled x2;
   - crc32buf, ns_search and countnegative were unrolled, then made rolled again (criterion C: 3 / 3 / 6 accessors
     on a controller);
   - modul64 was not unrolled ("a new intrinsic call");
   - prime and expint were not unrolled (a divider);
   - bit_count was predicated x4;
   - xbingcd's data-dependent loop is not single-block, so it was not predicated;
   - prime's `%` went through step 4c (urem -> udiv, mul, sub).
7. **LP64**: long / unsigned long / DWORD are 64 bits here, as in any LP64 build of these sources, and were kept 64-bit
   ("long stays long"; usqrt, bit_count, expint, crc32buf's crc). On the suites' original 32-bit targets long is 32
   bits. For usqrt, BITSPERLONG 32 with a 64-bit long reads only x's low 32 bits, and the result is below 2^32.
8. **Negative controls**:
   - crcu8 bench with one expected value off by one: FAIL 11/12;
   - countnegative bench with one final-array word off by one: FAIL 9/10 ("MEMORY wrong in batch(es) 4");
   - the UB check stops on bit_count x = -1 (LONG_MIN - 1) and fibcall n = 47.
9. **Cost**: RTL walls were measured at a machine load of about 45 on 16 CPUs, so they are inflated.
   - Long simulations: expint simcheck 3209 s, modul64 534 s, edn_fir bench 905 s.
   - prime: the simcheck of all 12 vectors gave no verdict in 57 min. Its subsets ran at about 2 s of wall time per
     divider trip (subset D: 359 trips in 705 s).
   - Bench cycles per batch of 2 runs: edn_fir 72352 (8 calls of 2500 MACs), ns_search 32226, countnegative 30474.
   - prime (a 32-bit divider in every trip, up to 499 trips per call), expint (64-bit multipliers), modul64 and
     edn_fir are the long ones for any later GLS edge.
10. Scratch inputs (not committed, /tmp/bot/tmp/port, lost on a requeue): mkvec1.py / mkvec2.py / mkvec3.py (the
    vector inputs; v2 files also record each call's spec in their comments), srcdata.py (reads the originals'
    initializers as data), and expint/ (the UB, as-written and unset-`ans` harness).

## Files (all new, uncommitted)

kernels/{fibcall,prime,expint,usqrt,bit_count,modul64,xbingcd,crcu8,ns_search,crc32buf,edn_fir,countnegative}/:
`<name>.c`, `<name>.h`, `vec.hex`, `vec.exp`; plus `vec.memexp` in ns_search, crc32buf, edn_fir, countnegative. And
this file. build/frontend/<name>/ (gitignored) was written by the frontend runs.
