run_unit (polf's tools/run_unit.sh, paths moved: keep/tools/run_unit.sh, unit_both.sh), test files from 69707e22fee.
HEAD = a git archive of 69707e22fee (no research/data); patched = /tmp/bot/tmp/wt_v341d (sparse: no research/data).
cmp.txt: 46 blocks, exit codes identical by name on both trees. The tally's NEG-by-name rule mislabels
"test_signoff_verdict.sh (with its NEG)" (exit 0 is its pass). Not passing, on BOTH trees:
  - a115 q1 floorleads NEG exits 0 (already BAD in polf's run at HEAD);
  - test_suite_ctl.sh: "collatz ... no handshake fixture" (already BAD in polf's run);
  - test_collect_rejudge.sh: needs research/data (routes_rj_a.tsv, specs) and a git checkout. Neither tree has them.
    Rerun in the full patched checkout (ff87b1fe286 + v34_code pin): PASS, all checks (collect_rejudge_full_patched.txt).
