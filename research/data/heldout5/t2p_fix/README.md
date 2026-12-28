# t2p as a plain fix (main session, 2026-12-24): the tree chain L L S's store alone on RAM port B, no knob
- t2p_fix.patch (md5 2dc11980) = research/data/heldout5/t2p.patch with BDC_MEM_TREE2P removed: tree2p
  whenever BDC_MEM_2PORT's chain is [load, load, store] with tree_tl, MC marks and no xblock (the arm's condition, minus the knob).
  bdc/emit.py + bdc/mem.py; rule code at HEAD 8333bb76917 + the fix: rule_code=944c8aa263c0 (HEAD 9e84d69e6af3).
- Adopted by memtree2p_ab's stamped rule (research/data/heldout5/heldout5/PREDICTION.md; journal 12-24): kwin geomean tm10
  0.892, tm18 0.839 (kwin_smax_ps 0.891 / 0.839), 8 / 8 PASS CLEAN both arms, 0 collisions; formal A120 sound.
- Census (bdc/auto.py + emit.py over the 166 fixtures of cloud/fixtures/frontend{,_u4,_p8,_u8} with v32_emit's knobs, 123 emit,
  06:11Z at 8333bb76917): the fix = HEAD + t2p.patch with BDC_MEM_TREE2P=1 on all 123 (census_md5_t2p vs _t2pk: 0 lines);
  against HEAD exactly frontend__test_memory_10 9056abb5 -> 5dcf5804 and frontend__test_memory_18 04285b92 -> 22faf77c (= memtree2p's
  census at 8cca605118d).
- Lands with v34.1c (rule code), after the v34 refresh's last filing, with npnr's re-hash (m11 refuses a changed rule tree).
