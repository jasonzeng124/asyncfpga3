| kernel | set | table form / seeds | seeds measured | ours SLOW_MAX ns (table) | measured mean kwin ns (full vector set) | bench fall out ns | ratio | (b1) bound: every call minus its clear path | ratio_best table -> bench fall out |
|---|---|---|---|---|---|---|---|---|---|
| quadrec | h | u8 / 2,3,4,5 | 2,3,4,5 | 4345.8 | 4345.8 | 4332.4 | 0.99691 | 0.99228 | 1.4390 -> 1.4346 |
| test_memory_10 | v | x2 / 1,2,3,4 | 1,2,3,4 | 1138.7 | 1138.7 | 1131.0 | 0.99323 | 0.98421 | 2.4058 -> 2.3895 |
| test_memory_12 | v | x2 / 2,3,4,5 | 2,3,4,5 | 466.3 | 466.3 | 466.3 | 1.00000 | 0.98529 | 2.7836 -> 2.7836 |
| varshift | h | u4 / 2,3,4,5 | 2,3,4,5 | 5609.6 | 5609.6 | 5604.9 | 0.99917 | 0.99583 | 1.6518 -> 1.6504 |
| while_loop_3 | h | p8 / 2,3,4,5 | 2,3,4,5 | 966.7 | 966.7 | 966.7 | 1.00000 | 0.97771 | 0.5633 -> 0.5633 |

- the 37 + the validation 21 (36 kernels; measured here: quadrec,test_memory_10,test_memory_12,varshift,while_loop_3): 1.8685 -> 1.8679 (x 0.99970)
- the 37 only (26 kernels; measured here: quadrec,varshift,while_loop_3): 1.7044 -> 1.7042 (x 0.99985)
- validation only (10 kernels; measured here: test_memory_10,test_memory_12): 2.3727 -> 2.3710 (x 0.99932)
