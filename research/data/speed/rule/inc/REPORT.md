# rule_inc: the rule incremental across sizer rounds (on top of rulefast7 v3)

## STATE (04:28 UTC): DONE. Nothing running.
Deliverables in keep/ (MANIFEST.txt names each file's repo path); the write-up is keep/README.md
(-> research/data/speed/rule/inc/README.md). Nothing committed, nothing filed.
Verdict: exact cross-round reuse exists only for the base run's tighten.walk tables in rounds where the sizer moved almost
nothing (horner r4 -> r5: 46 % of the base run; r1-r4: 0.4-2.2 %); forks: 0 %. rule_inc (CA_INC_DIR) is built and SAME
on every check; horner r5 full rule -12.8 % CPU; ~1-2 % of a task. Recommendation: do not land for speed unless the
in-place sizer (size_step.sh) shows its consecutive calls behave like horner's last round (not measured: no inputs kept).
If continued (successor): (1) measure size_step.sh consecutive calls with keep/meas_chain.sh-style runs (needs a u8b /
trip task's per-call inputs kept); (2) if worth it, wire CA_INC_DIR=$O/rule_inc into auto_size.sh rule() and
inplace/size_step.sh, test task 5 of keep/rvinc_task.sh locally, then file keep/ruleval_inc.sh after ruleval_v3 passes.
Cleanup done 04:30: worktrees $WD/wt, $WD/wt2 and the copy trees (v3tree, nc1tree, nc2tree, wtm) removed and
pruned; the .pkl files and corner SDFs under runs/ deleted (runs/ keeps the text outputs, 38 MB). To rebuild NEW:
git worktree add --detach <dir> HEAD; git apply research/data/speed/rule/rulefast7_v3.patch; git apply keep/rule_inc.patch
(or keep/rulefast7_v3_plus_rule_inc.patch alone). The measurement build: + keep/inc_meas_hooks.patch and
keep/inc_meas.py into research/tools/. Scripts in keep/ have this helper's absolute paths (/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc, /tmp/bot/speed/rule/rounds).

## Results (all with the FINAL code unless marked)
- fibcall r1 -> r3 (file from r1's base run), full rule: 0.31 SAME (91.1 -> 86.9 s CPU), 0.20 SAME (86.6 -> 87.9 s);
  8530 tables carried, 1240 refused.
- ke chain usqrt r1-r4: SAME x4 (10 files + stdout).
## Earlier entries (03:40 UTC), FINAL code (wt2 = keep/rule_inc.patch sha256 2f9029e1d6799d3e on v3)
- usqrt 0.31 r1-r4 chain (one CA_INC_DIR): SAME (9 files + stdout) on all 4 rounds; CPU old/new 43.7/44.7 (cold),
  33.9/35.1 (r2: 4780 carried, 922 stale), 34.2/33.9 (r3: 5199/537), 33.3/31.9 (r4: 5709/29).  runs/cmp/usqrt_0.31/rows.tsv
- Negative controls, usqrt 0.31 (runs/nc/*/rows.tsv): nc1 (no check) r2 DIFFERENT on 7 files (lines.tsv,
  negative_sized.tsv, report.txt, sizes.vh, tighten.log, verify.txt, stdout); nc2 (weights left out of the check) r2
  DIFFERENT on report.txt, tighten.log, verify.txt (4953 carried vs 4780 right: 173 stale tables accepted).

- Measurement, horner s2 x8 0.31 (keep/meas/horner_r*_031.txt): base run 182-195 s CPU; memo excl 166-177 s
  (twalk 85-90, ED 19-21, topo 42-52), unmemoized 16-18.  EXACT read-set reuse of the base run: r1->r2 1.2 %,
  r2->r3 2.2 % (twalk 18792 of 20602 entries reusable but they are the cheap ones: 4.2 of 89.5 s; the 1760 stale
  walks cost 85.3 s, 48 ms each); canonical order would add 0.2 points.  Fork proxy: 0.0 % (232 lines).

- Where horner's base-run walk CPU is (keep/meas/horner_r3_031_twalk_breakdown.txt): 288 CONFINED LONGEST walks
  (mean 2830 pins) cost 65.0 s, 226 ms each, while the 288 shortest walks over the same tables cost 8.1 s (28 ms):
  tighten.walk's label-correcting loop re-expands pins many times when longest=True. All 288 are stale r2 -> r3.
  Side finding for rule_c (not this brief): an exact longest walk could take values from one topological pass and
  the table's insertion order from BFS order (first reach in pass d = BFS distance d), if the confined graph is a DAG.

- horner x8 0.31 warm path: r3 base run fills the file (54 MB, 20602 tables), r4 base run with CA_INC_SELFCHECK=1:
  rc 0, 18507 carried tables recomputed and equal (contents and order), 2079 refused, 16 none -- the same 18507 the
  measurement build counted reusable (independent code). Measurement r3 -> r4: 0.4 % of the base run reusable.

- horner r5 base run WARM (r4's file): 97.2 s user (cold r3/r4 base runs 179-189 s): 20585 of 20602 tables carried,
  17 refused. The late round (r4 -> r5: 38 source pins changed) is where the cache pays: about half the base run.
- usqrt 0.20 r1 SAME (cold).

- horner r5 FULL rule 0.31, OLD vs NEW warm (r4's file): SAME (9 files + stdout); CPU 616.8 -> 537.8 s (-12.8 %),
  wall 980 -> 890 s (load ~70). runs/cmp/horner_r5_full/rows.tsv
- usqrt 0.20 r1-r4: SAME x4. ke (knife-edge rule) usqrt r1: SAME (r2-r4 running).
- STALE (perturbed SDF) usqrt r4 0.31, NEW warm from r4's file: at 500/37 SAME but nc1/nc2 ALSO SAME (perturbation too
  small to show); at 50/300: NEW SAME (4242 carried, 1502 refused), nc1 and nc2 DIFFERENT (5 files). sdf_perturb.py's
  defaults are now 50/300 and the farm task has an nc2 column.

## Findings so far (03:25 UTC)
- Measurement build: /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/wt (v3 + research/tools/inc_meas.py + timing hooks in ca_fast.py; CA_INC_MEAS / CA_INC_PREV);
  scripts keep/meas_run.sh, keep/meas_chain.sh; outputs runs/<kernel>_<round>/meas_<band>/inc.txt.
- usqrt s1 r3->r4 band 0.31: base run 13.5 s CPU; memo work 9.4 s (twalk 2.3, topo 4.0), unmemoized 4.1 s.
  Exact read-set reuse: twalk 5709/5744 entries reusable; everything else stale; base-run share reusable 16.7 %.
  Fork proxy: 0.0 % (exact), 1.2 % (if the parse order were canonical).
- The corner SDF's source-pin ORDER changes every round (usqrt r3->r4: 13078 descents among 33297 common pins), so the
  incoming-arc lists (binc) change order at 3431 of 43k pins while only 36 change as multisets (keep/order_diag.py).
  skew.walk's AND / stop max takes the FIRST of equal arrivals in binc order, so the order is an input (exactness).
