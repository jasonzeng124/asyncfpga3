# table3 patch v2: LANDED 12-23 19:16Z (main session): audit T274 C1-11 (duplicates) and C1-14 (labels)

table3_v2.patch (md5 cd2724eeba7480f6f60f8e9e3671c874, 12 files) applied at 4d5be3ad8b on top of v1 (89df47d649).
Rule code unchanged: 38b998c0e8d1, code_dirty=0. No memo-key or dynsta-set file.

## C1-11: a rerun replaces only when declared; any other duplicate, identical or conflicting, is rc 1
- assemble_full_v30.sh and assemble_full_v32.sh (same gap): a (kernel, seed) row twice per side and group -> rc 1.
- supersede.py: waves may not share a row; reruns declared with --rerun NAME, applied in declared order; an undeclared
  rerun or an unknown --rerun exits 1.
- kernel_table.py: duplicate keys in --ours, --rejudge, --ours-area, --dyn-info, --dyn-cols, --dyn-repaired, --v34 stop
  the table; declarations --rejudge-rerun rj_ship_ar (mk passes it) and --ours-rerun LABEL. NOT-TASKED / MISSING fill a
  key but never conflict. The area table drops negative-control rows (at HEAD an OK NEG row was averaged into area).
- collect_ours_area.py: one row per route from the declared kwin rerun (table_kw's rule); at HEAD iterative_sqrt s2 x4
  had two OK rows (cpl and kwin_hr). mk_kernel_table.sh exits nonzero when collect_ours_area or kernel_table refuses.

## C1-14: every ratio names its corner, the CLEAN fraction and the model error
- Model error for ours: boardcmp model_error.tsv K:r_konly_smax, 0.504 [0.475..0.521] over 84 routes. Dynamatic's
  sign-off has NO silicon figure and the table says so (collatz's D:dyn_edge_vs_sta_smax 0.395 is an edge, not an
  operating point). Per-kernel figures in columns me_*. Without the model-error file every label prints NOT AVAILABLE.

## Checks (main session; HEAD = 4d5be3ad8b tools with the new tests copied in -> patched), tests_main/
| test | HEAD | patched |
|---|---|---|
| test_assemble_dup | rc 1, 4 FAIL | rc 0, 6 ok (POS rc 0 with 4 SAME) |
| test_collect_ours_area | rc 1, 4 FAIL | rc 0, 4 ok |
| test_kernel_table_dup | rc 1, 14 FAIL | rc 0, 17 ok |
| test_kernel_table_label | rc 1, 9 FAIL | rc 0, 8 ok |
| test_supersede | rc 1, 12 FAIL | rc 0, 14 ok |
| test_kernel_table_v34 / _rejudge | (v1: pass) | rc 0 / rc 0 |

## Helper's dry run (dryrun_v2p/, mk at cluster 6cf719aded)
- 82 rows: NOT-CLEAN 41, WAITING 2, NO-REQUEST 8, NO-ROUTE 24, REFUSED 7; the first 59 TSV columns byte-identical to
  v1's, only the three me_* columns new. Labels: CLEAN 0 / 41 kernels, our routes signed off 0 / 160, Dynamatic hold
  passing 44 / 166.
- Real data: 48 rj_ship_ar rows replace rj_ship_a; v1's area file is refused (iterative_sqrt s2 x4); supersede on the
  1745 dynbuf rows + f20cr + the 4 arc reruns (cluster 7a04470b4b): 41 replaced (34 NO-CHECK -> OK, 6 -> CONTROL-FAILED,
  1 -> NO-CHECK), 2 filled; cols 1562 -> 1596, refusals 183 -> 149; without --rerun it exits 1 at edn22 row 8.
  f20arc 580 and f22arc 23 had not finished: pass 2 again after they do.
