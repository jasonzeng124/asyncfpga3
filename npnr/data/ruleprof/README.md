# Where in-place sizing spends its time (2026-12-03 21:18 UTC)

**split_11routes.txt** (split.py over the sizer dirs of the 11 desktop in-place sizing runs, from file mtimes):
after nextpnr's first route, each round is
- xray_delay.py: routed.json -> xray.log (the prjxray SDF);
- corner_audit's base audit run: xray.log -> tighten.log;
- corner_audit's per-line runs + verify + merge + race: tighten.log -> status.txt;
- then nextpnr's own edits and re-route: status.txt -> the next round's routed.json.

The two bands run side by side. Over the 11 routes, the shares of the time after the first route are:

| Step | Share |
|---|---|
| xray_delay | 13 % |
| base run | 9 % |
| per-line runs etc. | 78 % |
| nextpnr | 1 % |

The rule is 98-99 % on every route. On gcd s1 one band of corner_audit takes 17-34 min per round.

**bs3r2_031_profile.txt** (py-spy, 40 Hz, one band 0.31 of binary_search s3's round 2, 156 s of CPU, CA_JOBS=1):
- 92 % in ca_fast's forked runs (one per measured line, 114 rows in lines.tsv, about 1.4 s each, + 2 verify
  iterations); the base run about 8 %.
- By function, inclusive:
  - skew.main 47 % (skew.walk's own loop 26 % self);
  - tighten.main 31 %;
  - rule A' (rule_a_from_link / _per_site) 11 %;
  - the SDF parse 8.5 %;
  - ca_fast's fingerprints (fp_graph / _graph_fp) about 9 %.

**The harness:**
- prep.sh SRC_ROUND OUT rebuilds a round's rule inputs: xray.sdf, and ca/seed1/pnr as size_step.sh lays it out.
- ca.sh OUT BAND [WRAP...] runs corner_audit as size_step.sh does, in scratch/rp/run.sh's sizing environment:
  - AUTO_GUARD_E=0.90,1.10;
  - CA_CELL_BAND=m36;
  - CA_PAD_STALL_PS=10;
  - CA_BENCHCAP=1.
- Checked on bs3 round 2 at 0.31 against the round's own outputs. lines.tsv, negative_sized.tsv, sizes.vh and
  tighten.log are identical. skew.log, arb_fork.log and verify.txt differ only in the output path
  (OUT/rule_B vs OUT/ca/rule_B). So a faster rule can be checked byte for byte.
