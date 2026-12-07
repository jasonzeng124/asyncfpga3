# Dynamatic's integer tests that emit through bdc: their C, for the oracles

Copied byte for byte (suitew, 2026-11-17) from `$HOME/dynamatic/integration-test/<name>/` -- the Dynamatic tree
`bdc/frontend.sh` reads through the `dynamatic` link (not a git checkout, so there is no commit to quote; the sha256
of every file is below). Sources only: each test's `.c` and, where the test has one, its `.h`. Not edited.

Why here: a farm task has no `dynamatic/` directory, and the suite's expected values are compiled from the C at run
time (`research/tools/suite/oracle.sh`, `oracle_mem.sh` look in `kernels/<name>/`, then here, then
`dynamatic/integration-test/<name>/`). Why not `kernels/<name>/`: a directory there shadows Dynamatic's test in
`bdc/frontend.sh`. The frontend output of each test is `cloud/fixtures/frontend/<name>/comp/`; vectors are
`research/data/suite/vec/<name>.hex`; the suite rows are in `kernels/SUITE.md`. `gcd` (already in the suite) keeps
its own oracle, `research/data/gcd_draws/gcd_oracle.sh`.

```
2112e35b84271f9bc695ff7e6a269a8550c81f9b535d80f09ea6abcd63a20f73  factorial/factorial.c
30ef2ab4e4d0795a93d096b9d48d0da8800425b8737dcfbe44a6249cb46b620a  factorial/factorial.h
d4edd8bfb2a6481e592aaa9751acdd0b3d245ce8db1216a7ca6684238a9e5f28  fir/fir.c
8a0796c47f5f80812a5ed6d2d43865ae6598da2b709a09672514f01bdb0ae957  fir/fir.h
036f58d962370e3da7993d490b6125015a5f2104aed6bafb06516f7f654f162b  if_loop_1/if_loop_1.c
4215bb450b90abdb8a584e5a22903a31c540f3f737b1392c53293e3a926001d8  if_loop_1/if_loop_1.h
f576a069828aae8c0e5093f48f97996dd18d3cbbf28f138d3d05b06b189f27e9  if_loop_2/if_loop_2.c
ddc55fd0006119dafedb144d820d6e90ea717d26266f31aa152493701f62743b  if_loop_2/if_loop_2.h
eafc7d41441e8f145ce7d31116acdabb068a280ad6c078b88f50c173e34c10cb  iterative_division/iterative_division.c
823c896031375fe4e908202e118c7b470c238358fa4a805d34cfacdae812323e  iterative_division/iterative_division.h
2e21f1202c2529a102e7469f172935599470bf7f745a7874aed719d5fc075384  iterative_sqrt/iterative_sqrt.c
22be33417db731588aa62de04f635b80e81bec2c5333b19998d94d48cf24b6cf  iterative_sqrt/iterative_sqrt.h
f712d58a98799ae4e2777b2475a87531bb85d43f241d9892dcb2275b640a15c3  sumi3_mem/sumi3_mem.c
05a97e00f8049aa92d7a76f66675c8007b0ae64c579b57f036d80b59a55ae002  sumi3_mem/sumi3_mem.h
3752157c6573353902f37983cd66fa78abc7386841cc81a69ef44fc15794b5a2  test_bitint/test_bitint.c
1351736b34fe8e08b2d1d4ed1f6844e5b01a770bd9cffab64592d52a02d16d33  test_int16/test_int16.c
979044cd41773a523cae8d143fdb329fc7642508c48fa82c8070394fd651e6ca  test_loop_free/test_loop_free.c
51cc0885523a83fa73ca98bb744165e684b71a75d630a7b63166e2b9fe04c3ef  unused_arg/unused_arg.c
043848d88e4de1819138d6ea591de5fae71ce6c6a51edf3cc42c8d56d9388623  test_divui/test_divui.c   (added 2026-11-18, subagent divmod)
92f8ba894282dafcedccf56c7b7c971df6c886c2ca0493dfb1d8330e2b83f5cd  atax/atax.c   (added 2026-12-04, memory-ordering step 1)
82efdc80201f3bffaa27265471bbad82b089d888d96f7f1d54d4737bec25f16f  atax/atax.h
4727627fa310f05cf22a4e8de9cea7648bf07712249b7a2e791c7f592aad843d  bicg/bicg.c   (added 2026-12-04, memory-ordering step 1)
3e0861a8bc36dec2b20392452bda81f56a31adf599269c0c53636b8e6d395581  bicg/bicg.h
faddad50f3ba148e1d708e71f0710a0b33118430dc0b46b211bd719b33196349  divergent_paths/divergent_paths.c   (added 2026-12-04, memory-ordering step 1)
8219f2cb819b68ba0c7c2d414c3bd2cab5bc18f60c5842e21d1ceb0979bfbe6c  divergent_paths/divergent_paths.h
dcba5ac98222c8c615ffdc0865193dc0e78e2716973b5dd275d82095856e7b3a  loop_array/loop_array.c   (added 2026-12-04, memory-ordering step 1)
cef011b031d3ac36224e8764e20530f9dbe493d0e8eea12fa2b1020c01d06b96  loop_array/loop_array.h
2743cbfbb3279e6069e0ba430bc27c9318b3f985eec783198b2c9d9d3f5f8b29  test_memory_9/test_memory_9.c   (added 2026-12-04, memory-ordering step 1)
9c2e5e36a5b69f118a5f6f9687c8177152e6344612fe7578c023e7af665fbed0  test_memory_9/test_memory_9.h
80a646f9aab925a33f216c1ec95ead1a34fa680e0596ecba88701027dfa2e343  test_smallbound/test_smallbound.c   (added 2026-12-04, memory-ordering step 1)
4d512fe6c5578c5fa22e6f9afa43c6d21d355ca91334253c61d567bb34a4290b  test_smallbound/test_smallbound.h
7dc1b45405cb014c49614cb6812fe8b29119f40096410187134e340ac9d7fe71  while_loop_1/while_loop_1.c   (added 2026-12-04, memory-ordering step 1)
e860d0653758b209f6328170665a434598364acf24008369570841493a0eb930  while_loop_1/while_loop_1.h
10763137349d0669ef3b322135abb7cda65429e595c918641e47ece449d4829a  insertion_sort/insertion_sort.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
4e80fb27d3e9866e445cba7e062f320871f6c6260092f6fdac12a9c8052f6bd1  insertion_sort/insertion_sort.h
ed50d7eb36aaf642f28dc3f8a68f6a958381f80d8680ef0979f2be90a226881d  test_memory_3/test_memory_3.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
a733c6302931fb90d650298f3eb971dd6933b65f58608d2d17e218b94c5ffaa8  test_memory_7/test_memory_7.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
48b6b2c30610f642e639e53efa2cf6c877b69fa7e49d2fdeb09c8290200b57e1  test_memory_7/test_memory_7.h
d608703dccc89aac105b03f908be8b4497a62e7fb1d49421083f2fddbd6612d2  test_memory_8/test_memory_8.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
b0505c3e4fbbc231264b86d82650bfc7d4c1611b11d19a7ec9fe77d56a993be3  test_memory_8/test_memory_8.h
f2b69c773dad85d017457c77725cca7f2f9c6fcbe3cb2aba3033d68a87b38477  test_memory_11/test_memory_11.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
cfae43a0a3decf5925572bc377a275a0cfd724af0d4f35062337578fe5f86ccb  test_memory_11/test_memory_11.h
4a05c36ec1846addf2bbdcbf867d1f6b7e15070cf4bee70296b88e2ba02e0674  test_memory_13/test_memory_13.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
83dafc913f2811c49c71a4c7d9d25e191a372884dc369ce6687cf37d6d70c4c5  test_memory_13/test_memory_13.h
2ad625252fcd9f1d2c6d335564b90c059164dcb939397e3bb88cdb2ce08aae7c  nested_conditionals_1/nested_conditionals_1.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
9ba0f940e0b6a8e82209011441e63f537ac1c1f9883ef8667ed850ae80cfb1b6  nested_conditionals_1/nested_conditionals_1.h
745a6db2fea8ccf67c75607e1dbc6d6b0ab4e60f93f95ef40fda2428e44964ad  wrap_if/wrap_if.c   (added 2026-12-07, xblock_cov: BDC_MEM_XBLOCK's routed check)
8ab738452d0ae912ecd40fb878ba1124b0ed4a9b46af152d14528e97d9ff5e69  wrap_if/wrap_if.h
```
