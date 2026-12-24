# fofall emission census (2026-12-22 11:50-12:00 UTC; keep/scripts/em_fof.sh over research/data/v31/scan/fxlist.txt)
Trees: h = HEAD f3c7be6ebc; f = h + fofall.patch; m = h + ffm.patch; mf = m + fofall.patch. Flow v30's BDC_* env,
BDC_AUTO=1 emit.py --no-top, kernel.v less line 1. "folinks" = ulink_*_folink instances; f0 = tree f with
BDC_FORK_OUT_FASTFALL=0 (SAME = byte-identical to h); hk = tree h with the old knob =1 (SAME = identical to f).
Set: h = ours_v30.tsv kernel, v = validation fixture, s = suite-only fixture, rw = memo-rewrite MLIR (cache_v11.tsv).
Rows refused by every tree are omitted (count at the end). Raw lines: census_raw.txt.

| input | set | v30 ships | folinks | RFAST folinks HEAD -> +fofall | HEAD+ffm -> +fofall | at HEAD | at HEAD+ffm | f0 = HEAD | hk = fofall | bd_mem |
|---|---|---|---|---|---|---|---|---|---|---|
| p8_branchloop | h | p8,x2 | 6 | 0 -> 6 | 0 -> 6 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_collatz | h | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_collatz64 | h | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_gcd | s | - | 14 | 0 -> 14 | 0 -> 14 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_ipow | h | p8,x2 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_isprime | s | - | 13 | 0 -> 13 | 0 -> 13 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_iterative_division | h | p8 | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_sqrtsub | h | p8 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| p8_while_loop_3 | h | p8 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 2 |
| p8v_bit_count | v | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_brhash | rw | - | 2 | 0 -> 2 | 0 -> 2 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_collatz | rw | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| rw_collatz64 | rw | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| rw_countloop | rw | - | 1 | 0 -> 1 | 0 -> 1 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_horner | rw | - | 1 | 0 -> 1 | 0 -> 1 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_nested | rw | - | 6 | 0 -> 6 | 0 -> 6 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_quadrec | rw | - | 1 | 0 -> 1 | 0 -> 1 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_twoloops | rw | - | 6 | 0 -> 6 | 0 -> 6 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_varshift | rw | - | 1 | 0 -> 1 | 0 -> 1 | CHANGED | CHANGED | SAME | SAME | 0 |
| rw_xorshift | rw | - | 1 | 0 -> 1 | 0 -> 1 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_brhash | s | - | 13 | 0 -> 13 | 0 -> 13 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_countloop | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_fold64 | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_horner | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_iterative_sqrt | h | x2,x4 | 36 | 0 -> 36 | 0 -> 36 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_lfsrfind | h | x2,x4 | 14 | 0 -> 14 | 0 -> 14 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_nest3 | s | - | 13 | 0 -> 13 | 0 -> 13 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_nested | s | - | 15 | 0 -> 15 | 0 -> 15 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_quadrec | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_twoloops | h | x4 | 18 | 0 -> 18 | 0 -> 18 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_varshift | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4_xorshift | h | x4 | 6 | 0 -> 6 | 0 -> 6 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4v_crcu8 | v | u4 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4v_edn_fir | v | u4,x2 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 4 |
| u4v_fibcall | v | u4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u4v_matrix | v | - | 8 | 0 -> 0 | 0 -> 8 | SAME | CHANGED | SAME | DIFF | 2 |
| u4v_test_memory_12 | v | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| u4v_usqrt | v | u4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| u8v_crcu8 | v | u4 | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| u8v_edn_fir | v | u4,x2 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 4 |
| u8v_fibcall | v | u4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| u8v_matrix | v | - | 8 | 0 -> 0 | 0 -> 8 | SAME | CHANGED | SAME | DIFF | 2 |
| u8v_test_memory_12 | v | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| u8v_usqrt | v | u4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_binary_search | h | x2 | 8 | 0 -> 0 | 0 -> 8 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_branchloop | h | p8,x2 | 6 | 0 -> 6 | 0 -> 6 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_brhash | s | - | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_cmpchain | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_collatz | h | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_collatz64 | h | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_countloop | h | x4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_digitdiv | h | x2 | 2 | 0 -> 2 | 0 -> 2 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_digitsum | h | x2 | 2 | 0 -> 2 | 0 -> 2 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_divmods | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_divmodu | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_dot2 | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_factorial | s | - | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_fill | h | x2 | 10 | 0 -> 0 | 0 -> 10 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_fir | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_fold64 | h | x4 | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_gather | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_gcd | s | - | 14 | 0 -> 14 | 0 -> 14 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_horner | h | x4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_if_convert | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_if_loop_1 | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_if_loop_2 | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_if_loop_3 | s | - | 6 | 0 -> 0 | 0 -> 6 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_iir | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_image_resize | h | x2 | 6 | 0 -> 0 | 0 -> 6 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_ipow | h | p8,x2 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_isprime | s | - | 13 | 0 -> 13 | 0 -> 13 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_iterative_division | h | p8 | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_iterative_sqrt | h | x2,x4 | 18 | 0 -> 18 | 0 -> 18 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_lfsrfind | h | x2,x4 | 8 | 0 -> 8 | 0 -> 8 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_loop_path | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_matrix | s | - | 10 | 0 -> 0 | 0 -> 10 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_memsum | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_mul_example | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_nest3 | s | - | 16 | 0 -> 16 | 0 -> 16 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_nested | s | - | 8 | 0 -> 8 | 0 -> 8 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_nested_loop | h | x2 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_quadrec | h | x4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_share_test_1 | h | x2 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_share_test_2 | h | x2 | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_simple_example_1 | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 2 |
| x2_single_loop | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_sobel | s | - | 16 | 0 -> 0 | 0 -> 16 | SAME | CHANGED | SAME | DIFF | 6 |
| x2_spmv | s | - | 9 | 0 -> 0 | 0 -> 9 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_sqrtsub | h | p8 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_stencil_2d | s | - | 11 | 0 -> 0 | 0 -> 11 | SAME | CHANGED | SAME | DIFF | 6 |
| x2_straight | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_sum3 | s | - | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_sumi3_mem | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_bitint | s | - | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_bool_array | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 1 |
| x2_test_divui | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_test_flatten_array | s | - | 10 | 0 -> 0 | 0 -> 10 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_int16 | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_test_loop_free | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 0 |
| x2_test_memory_1 | s | - | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_memory_10 | s | - | 5 | 0 -> 0 | 0 -> 5 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_memory_12 | s | - | 3 | 0 -> 0 | 0 -> 3 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_memory_18 | s | - | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_test_memory_2 | s | - | 5 | 0 -> 0 | 0 -> 5 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_test_stdint | s | - | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_twoloops | h | x4 | 10 | 0 -> 10 | 0 -> 10 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_unused_arg | s | - | 0 | 0 -> 0 | 0 -> 0 | SAME | SAME | SAME | SAME | 2 |
| x2_varshift | h | x4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2_vector_rescale | h | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_video_filter | h | x2 | 10 | 0 -> 0 | 0 -> 10 | SAME | CHANGED | SAME | DIFF | 4 |
| x2_while_loop_3 | h | p8 | 4 | 0 -> 0 | 0 -> 4 | SAME | CHANGED | SAME | DIFF | 2 |
| x2_xorshift | h | x4 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_bit_count | v | p8 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_countnegative | v | x2 | 6 | 0 -> 0 | 0 -> 6 | SAME | CHANGED | SAME | DIFF | 4 |
| x2v_crc32buf | v | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 3 |
| x2v_crcu8 | v | u4 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_edn_fir | v | u4,x2 | 6 | 0 -> 0 | 0 -> 6 | SAME | CHANGED | SAME | DIFF | 4 |
| x2v_expint | v | - | 18 | 0 -> 18 | 0 -> 18 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_fibcall | v | u4 | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_if_loop_3 | v | x2 | 6 | 0 -> 0 | 0 -> 6 | SAME | CHANGED | SAME | DIFF | 2 |
| x2v_matrix | v | - | 10 | 0 -> 0 | 0 -> 10 | SAME | CHANGED | SAME | DIFF | 4 |
| x2v_modul64 | v | x2 | 4 | 0 -> 4 | 0 -> 4 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_ns_search | v | x2 | 15 | 0 -> 0 | 0 -> 15 | SAME | CHANGED | SAME | DIFF | 4 |
| x2v_prime | v | x2 | 3 | 0 -> 3 | 0 -> 3 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_test_memory_10 | v | x2 | 5 | 0 -> 0 | 0 -> 5 | SAME | CHANGED | SAME | DIFF | 2 |
| x2v_test_memory_12 | v | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 2 |
| x2v_test_memory_18 | v | x2 | 2 | 0 -> 0 | 0 -> 2 | SAME | CHANGED | SAME | DIFF | 4 |
| x2v_usqrt | v | u4 | 5 | 0 -> 5 | 0 -> 5 | CHANGED | CHANGED | SAME | SAME | 0 |
| x2v_xbingcd | v | x2 | 7 | 0 -> 7 | 0 -> 7 | CHANGED | CHANGED | SAME | SAME | 0 |

refused by every tree: 43 of 172 inputs

HEAD -> HEAD+fofall: 66 inputs change
  h (17 kernels): branchloop(p8) branchloop(x2) collatz(p8) collatz(x2) collatz64(p8) collatz64(x2) countloop(u4) countloop(x2) digitdiv(x2) digitsum(x2) fold64(u4) fold64(x2) horner(u4) horner(x2) ipow(p8) ipow(x2) iterative_division(p8) iterative_division(x2) iterative_sqrt(u4) iterative_sqrt(x2) lfsrfind(u4) lfsrfind(x2) quadrec(u4) quadrec(x2) sqrtsub(p8) sqrtsub(x2) twoloops(u4) twoloops(x2) varshift(u4) varshift(x2) xorshift(u4) xorshift(x2)
  v (8 kernels): bit_count(p8) bit_count(x2) crcu8(u4) crcu8(x2) expint(x2) fibcall(u4) fibcall(u8) fibcall(x2) modul64(x2) prime(x2) usqrt(u4) usqrt(u8) usqrt(x2) xbingcd(x2)
  s (7 kernels): brhash(u4) brhash(x2) factorial(x2) gcd(p8) gcd(x2) isprime(p8) isprime(x2) nest3(u4) nest3(x2) nested(u4) nested(x2) sum3(x2)
  rw (8 kernels): brhash(rw) countloop(rw) horner(rw) nested(rw) quadrec(rw) twoloops(rw) varshift(rw) xorshift(rw)

HEAD+ffm -> HEAD+ffm+fofall: 116 inputs change
  h (38 kernels): binary_search(x2) branchloop(p8) branchloop(x2) collatz(p8) collatz(x2) collatz64(p8) collatz64(x2) countloop(u4) countloop(x2) digitdiv(x2) digitsum(x2) dot2(x2) fill(x2) fir(x2) fold64(u4) fold64(x2) gather(x2) horner(u4) horner(x2) if_convert(x2) if_loop_1(x2) if_loop_2(x2) iir(x2) image_resize(x2) ipow(p8) ipow(x2) iterative_division(p8) iterative_division(x2) iterative_sqrt(u4) iterative_sqrt(x2) lfsrfind(u4) lfsrfind(x2) loop_path(x2) memsum(x2) mul_example(x2) nested_loop(x2) quadrec(u4) quadrec(x2) share_test_1(x2) share_test_2(x2) single_loop(x2) sqrtsub(p8) sqrtsub(x2) sumi3_mem(x2) twoloops(u4) twoloops(x2) varshift(u4) varshift(x2) vector_rescale(x2) video_filter(x2) while_loop_3(p8) while_loop_3(x2) xorshift(u4) xorshift(x2)
  v (17 kernels): bit_count(p8) bit_count(x2) countnegative(x2) crc32buf(x2) crcu8(u4) crcu8(x2) edn_fir(u4) edn_fir(u8) edn_fir(x2) expint(x2) fibcall(u4) fibcall(u8) fibcall(x2) if_loop_3(x2) matrix(u4) matrix(u8) matrix(x2) modul64(x2) ns_search(x2) prime(x2) test_memory_10(x2) test_memory_12(u4) test_memory_12(u8) test_memory_12(x2) test_memory_18(x2) usqrt(u4) usqrt(u8) usqrt(x2) xbingcd(x2)
  s (20 kernels): brhash(u4) brhash(x2) factorial(x2) gcd(p8) gcd(x2) if_loop_3(x2) isprime(p8) isprime(x2) matrix(x2) nest3(u4) nest3(x2) nested(u4) nested(x2) sobel(x2) spmv(x2) stencil_2d(x2) sum3(x2) test_bitint(x2) test_flatten_array(x2) test_memory_1(x2) test_memory_10(x2) test_memory_12(x2) test_memory_18(x2) test_memory_2(x2) test_stdint(x2)
  rw (8 kernels): brhash(rw) countloop(rw) horner(rw) nested(rw) quadrec(rw) twoloops(rw) varshift(rw) xorshift(rw)

f0 (fofall tree with BDC_FORK_OUT_FASTFALL=0) differs from HEAD on: none
hk (HEAD + the old knob =1) differs from HEAD+fofall on a no-memory input: none
hk differs on memory inputs (expected: the old knob put RFAST on memory functions, fofall follows link fast fall): 50
