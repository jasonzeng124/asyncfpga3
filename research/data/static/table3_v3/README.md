# table3 patch v3: LANDED 12-23 19:20Z (main session): the v34 refresh's kwin_meas / rtz / area columns reach the table

table3_v3.patch (md5 ce3a7d38dc85d64e8ac109a55e1aac08; kernel_table.py, mk_kernel_table.sh, new
test_kernel_table_v34cols.sh) applied at acbee23d87; rule code unchanged (38b998c0e8d1).
- v34flow's draft collect_v34.py writes kwin_meas_ps, rtz_{smax,meas}_ps and --area; at acbee23d87 the --v34 mode
  dropped them (mk wrote an empty ours_area.tsv; kernel_table never read rtz_meas_ps; the area filter dropped set-f
  rows). v3: mk passes --area when collect_v34.py has it; kernel_table reads rtz_meas_ps and accepts sets h, v, f
  (neg still dropped); the gaps line counts meas, rtz and area.
- Checks here: test_kernel_table_v34cols HEAD rc 1 (3 FAIL) -> patched rc 0; v34, dup, label, rejudge,
  collect_ours_area tests rc 0 patched (*.out). Helper: today's dry TSV byte-identical; with v34flow's draft
  collect_v34.py on its two start-test results, rc 0.
- The table command once the refresh has results (helper table3): in a clean checkout of the landing commit, rule_code
  = the refresh's, code_dirty=0: `research/tools/static/mk_kernel_table.sh research/data/static/kernel_table_v34`.
  Preconditions: collect_v34.py landed; for Dynamatic's sign-off at v34.1b, dyn_cols_{a21,v32,cmp}.tsv regenerated
  from dynwave's re-STA first.
