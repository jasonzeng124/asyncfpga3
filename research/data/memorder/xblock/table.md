| kernel | calls x runs | X: plain slow j1 j2 j3 | X sl | XD: plain slow j1 j2 j3 | XD sl | F: plain slow sl j1 |
|---|---|---|---|---|---|---|
| insertion_sort | 5x2 | P P P P P | P | P P P P P | P | P P P P |
| kmp | 2x2 | P P P P P | P | P P P P P | P | P P P P |
| gemver | 1x2 | P P P P P | P | P P P P P | P | P - - - |
| cnn | 1x2 | P P P P P | - | - - - - - | - | - - - - |
| polyn_mult | 1x2 | P P P P P | P | P P P P P | P | P - - - |
| test_memory_11 | 3x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_3 | 6x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_8 | 6x2 | P P P P P | P | P P P P P | P | P P P P |
| threshold | 2x2 | P P P P P | P | P P P P P | P | P P P P |
| while_loop_2 | 3x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_7 | 6x2 | P P P P P | P | P P P P P | P | P P P P |
| wrap_if | 2x2 | P P P P P | P | P P P P P | P | P P P P |
| nested_conditionals_1 | 3x2 | P P P P P | P | P P P P P | P | P P P P |
| nested_conditionals_2 | 3x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_13 | 4x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_14 | 4x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_15 | 4x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_16 | 4x2 | P P P P P | P | P P P P P | P | P P P P |
| test_memory_17 | 4x2 | P P P P P | P | P P P P P | P | P P P P |
| path_profiling | 2x2 | P P P P P | P | P P P P P | P | P P P P |
| kernel_2mm | 1x2 | P P P P P | P | P P P P P | P | P - - - |
| kernel_3mm | 1x2 | P P P P P | P | P P P P P | P | P - - - |
| covariance | 1x2 | P P P P P | P | - P - - - | - | - - - - |
| jacobi_1d_imper | 1x2 | P P P P P | P | P P P P P | P | P P P P |

| kernel | NEGJ: plain slow j1 | NEG: plain slow j1 | NEGD: plain slow vslow j1 j2 j3 | XD32: plain slow j1 j2 j3 | NEGD32: plain slow j1 j2 j3 |
|---|---|---|---|---|---|
| insertion_sort | P P P | P P P | P P **F3** P P P | P P P P P | P P P P P |
| kmp | P P P | P P P | P P stop P P P | P P - - - | P P - - - |
| gemver | P - - | P P - | P P - P P P | - - - - - | - - - - - |
| cnn | - - - | - - - | - - - - - - | - - - - - | - - - - - |
| polyn_mult | P - - | **F1** **F1** - | **F1** **F1** - **F1** **F1** **F1** | - - - - - | - - - - - |
| test_memory_11 | P P P | P P P | P P P P P P | P P P P P | **F3** **F3** **F3** **F3** **F3** |
| test_memory_3 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_8 | P P P | P P P | P **F2** **F2** **F2** **F2** **F2** | P P P P P | **F2** **F2** **F2** **F2** **F2** |
| threshold | P P P | P P P | P P stop P P P | P P - - - | P P - - - |
| while_loop_2 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_7 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| wrap_if | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| nested_conditionals_1 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| nested_conditionals_2 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_13 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_14 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_15 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_16 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| test_memory_17 | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| path_profiling | P P P | P P P | P P P P P P | P P P P P | P P P P P |
| kernel_2mm | P - - | P P - | P P - P P P | - - - - - | - - - - - |
| kernel_3mm | P - - | P P - | P P - P P P | - - - - - | - - - - - |
| covariance | - - - | - - - | - P - - - - | - - - - - | - - - - - |
| jacobi_1d_imper | P P P | P P P | P P P P P P | P P P P P | P P P P P |
