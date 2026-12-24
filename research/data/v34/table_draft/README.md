# DRAFT of the v34.1b refresh table (not the final table)

Built 2026-12-24 ~15:2xZ with research/tools/static/mk_kernel_table.sh in a worktree at f9a07d22d8f (the refresh's last
filing commit, rule 9e84d69e6af3), with HEAD's mk_kernel_table.sh + kernel_table.py copied over it (commit d4a4c9407a3's
archive fix and the --dyn-best change of the same commit as this README). origin/claude/cluster as named in inputs.txt.

Not final: 7 refresh rows WAITING (fold64 u4 s2/3/5, iterative_sqrt u4 s2-5: v34w2c_l / v34w2d_m); not audited.

New here: Dynamatic's PROGRAM 4.2 figure (research/data/dynbuf/table_all.tsv, md5 da7f2ae4cac3: pick.py's seed-1 pick
over on-merges + MILP buffering at every CP tried + port B, mean over held-out seeds 2-5, slow sign-off) is the headline
column; the a21 on-merges menu's ratio stays beside it. The 4.2 figure has no hold check, no area and no meas column here.

**Flag (dynedge, 12-24 ~14:55Z):** flow v33 (a909b5f2861) changed binary_search / ns_search / prime / expint's fixtures
after the MILP sweep; whether any table_all.tsv row of these kernels used the v33 fixture is being checked. Of them,
binary_search is in the 4.2 geomean (ratio 2.709). **Checked 15:07Z: not affected** (research/data/dynbuf/dynedge/REPORT_next1.md).
Superseded by research/data/v34/table_v341b (complete refresh, pick round 2).
