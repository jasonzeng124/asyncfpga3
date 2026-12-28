# LANDING: the x8 form (u8m) and the v32 requests under the STATIC headline -- commands in order (helper x8land, 2026-12-22, times from date -u)

Nothing here is applied, committed, pushed or filed. `$WD` = `$SHARED/helpers/x8land`. Every check below ran on LOCAL
STAND-IN commits in a private clone (`git clone --shared` of /tmp/bot/repo at /tmp/bot/tmp/x8land/dr/clone).
- Checked base: research d8b4c087c4 (the task's HEAD). Re-checked by `preflight.sh` at c42773d019 and by
  `preflight_static.sh` at ec74dc61b7: none of the landing's paths changed in between.
- **Changed at ~22:50Z (coordinator, after the owner's 22:38 static headline):** v32 files NO edge request on either side,
  and v32's nextpnr is npnr's a21. The x8 landing (steps 0-3) is unchanged. The v32 part is now `v32_static.patch` (step 4):
  requests v32r_v / v32r_l / v32r_s (a21 rebuilds of the 32 reused arm routes, SAME-ROUTE check) and v32dr (Dynamatic's
  route + STA, 8 tasks). The old drafts v32e1_v / _l / _s and v32d are deleted by it.
- nextpnr used here: npnr_a18 8eb763d9512916cd (two rebuilds at hx, step 2e); npnr a21 e5015ac1c00ecc25 ($SHARED/npnr/tc/a21,
  through a fake SHARED; step 5); Dynamatic's 6e5d224472232d5d (v32dr, step 5). toolchain.sh OK before each.

## LAND v32 NOW (the x8 form is in HEAD: 74fafd69f6 on)
Checked by `preflight_v32.sh` at research **1f0b52ab10** (keep/checks/preflight_v32_1f0b52ab10.txt):
```
== preflight_v32 pv_1f0b52ab10 at 1f0b52ab10 rulec SPEC: part 60.3 records the sign-off direction (worst case) and hands 60. (2026-12-22T23:56:53Z)
x8 landed here: 1 loop line(s); 11 frontend_u8 fixtures; recut dir: land_x8.sh x8_landing_after_join.patch x8_landing_at_d8b4c087c4.patch 
v32 paths changed since d8b4c087c4 (the base the patch was cut on, + the x8 landing): 
v32_static.patch (be04a7fe) rc=0:  16 files changed, 338 insertions(+), 77 deletions(-)
unroll8_README_correction.patch (ad3f8767) rc=0
v32_check rc=0 (silent)
mk_v32.py rc=0, mk_v32_specs.sh e1 if_ab mt_ab so_ab rc=0 (part e1V: 8 routes part e1L: 8 routes part e1S: 16 routes ): files they changed: 0
bodies parse
requests_NOT_FILED: v32dr.sh v32r_l.sh v32r_s.sh v32r_v.sh 
pytest bdc rc=0: 126 passed, 1 skipped in 137.85s (0:02:17)
dry_at_static: v32_check rc=0 (silent)
dry_at_static: dry runs: 40 tasks;  8 status=FLOW-FAILED; 32 status=REBUILD-FAILED;
dry_at_static: records vs the stand-in hs_s: 0 of 40 differ (normalised)
dry_at_static: real SHARED, v32r_s task 1: status=FLOW-FAILED (no nextpnr at $SHARED/research_tc/npnr_a21 (flow v32's toolchain is not installed)) spec=research/data/v32/specs/x2/if_c
dry_at_static: formcheck rc=0: TOTAL: 40 task(s) checked, 0 MISMATCH
(records compared with the fixed norm(); keep/checks/cmprec_static.txt: 0 of 40 differ, the control 40 of 40)
```
Commands (`$WD` = `$SHARED/helpers/x8land`):
```
cd /tmp/bot/repo                     # research's tree, clean, on claude/research (x8 landed)
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/x8land
git diff --name-only 1f0b52ab10 HEAD -- research/data/v32 research/data/unroll8/README.md research/tools/suite/board_rebuild.sh cells/hw/build_bench.sh cells/verify/toolchain.sh   # must print NOTHING (else: bash $WD/keep/scripts/preflight_v32.sh HEAD pv_now)
md5sum $WD/keep/recut_20261222/v32_static.patch $WD/keep/unroll8_README_correction.patch   # be04a7fe28012597421bfc873e23a657, ad3f87677ec1d7623a30c8be83066f54
git apply --index $WD/keep/recut_20261222/v32_static.patch          # 16 files under research/data/v32 (step 4 lists them)
git apply --index $WD/keep/unroll8_README_correction.patch          # research/data/unroll8/README.md: the RESULT's correction
( . research/data/v32/v32_code.sh; v32_check; echo rc=$? )         # rc=0, nothing else
python3 research/data/v32/mk_v32.py > /dev/null; git status --porcelain | grep -v '^[AMDR] '   # nothing: mk_v32.py rewrites nothing
R=research/data/v32/landing_u8/recut_20261222; mkdir -p $R/a21_switch
cp $WD/keep/recut_20261222/v32_static.patch $WD/keep/LANDING.md $WD/keep/MANIFEST.txt $WD/keep/evidence_x8land.tar.xz $R/
cp $WD/keep/a21_switch/toolchain_a21.patch $WD/keep/a21_switch/toolchain_a21_check.txt $R/a21_switch/
git add $R                                                          # + research/LOCK; commit (step 4's message)
```
- This does NOT file anything and does NOT switch the toolchain: v32b / v32r_* refuse to run until a21 is installed as
  `$SHARED/research_tc/npnr_a21` (step 6). v32dr needs no a21 (Dynamatic stays on 6e5d224472232d5d) and can be filed
  after this commit (step 7).
- Then `bash $WD/keep/scripts/dry_at_static.sh <the v32 commit> dry_L` must print the step 5 lines.

## x8: LANDED by research at 74fafd69f6 (2026-12-22 23:5x UTC) with these commands (kept as the record)
Checked by `preflight_static.sh` at research **ec74dc61b7** (keep/checks/preflight_static_ec74dc61b7.txt): landing paths
unchanged since d8b4c087c4; land_x8.sh rc=0, tree c4cf99b3e0d7; the one-step patch gives the same tree; v32_check rc=0;
pytest bdc 126 passed / 1 skipped; test_landed_suite_x4 identical to the committed record. At a later HEAD the first command below is the guard: if it prints nothing, the checked delta holds.
```
cd /tmp/bot/repo                     # research's tree, clean, on claude/research
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/x8land
git diff --name-only d8b4c087c4 HEAD -- research/tools/suite/suite_x4.sh cloud/fixtures/frontend_u8 research/data/autorw/cache_v11.tsv research/data/validation/autorw/cache_val.tsv research/data/exitmerge/cache_em.tsv research/data/exitmerge/v2/cache_em.tsv research/data/ifconv/cache_if.tsv research/data/prefetch/cache_pf.tsv research/data/v32/held_tools research/tools/headline38/assemble_full_v32.sh   # must print NOTHING
md5sum $WD/keep/recut_20261222/land_x8.sh                                   # 52a91113ac693a5cc234fc13501fd4da
bash $WD/keep/recut_20261222/land_x8.sh                                     # run from the repo root; ends "staged: 19 files; tree ..."
python3 -m pytest -q -p no:cacheprovider bdc/                               # 126 passed, 1 skipped
( . research/data/v32/v32_code.sh; v32_check; echo rc=$? )                 # rc=0, nothing else
mkdir -p research/data/v32/landing_u8/recut_20261222
cp $WD/keep/recut_20261222/{land_x8.sh,x8_landing_at_d8b4c087c4.patch,x8_landing_after_join.patch} research/data/v32/landing_u8/recut_20261222/   # LANDING.md, MANIFEST.txt, evidence come with the v32 commit
git add research/data/v32/landing_u8/recut_20261222                         # + research/LOCK by your helper; commit (step 3's message)
```
- land_x8.sh prints the "before / after / moved / memo invariants" lines listed in step 1; at ec74dc61b7 the staged tree is
  c4cf99b3e0d7370cd82ec0db93c2cfb583e5b128 (before the recut files are added).
- Order (b) (the validation join first) is `land_x8.sh join` after the join commit (section "Order (b)").
- v32 (step 4, `v32_static.patch`) is a SEPARATE later commit; its checks are listed in steps 4-5.

## Patches: md5s, and whether each applies at HEAD

| file (repo path) | md5 | at d8b4c087c4 / c42773d019 / ec74dc61b7 |
|---|---|---|
| research/data/v32/landing_u8/u8_landing.patch | f75d0a443d6a6b2ca6bfca663a0fa53f | applies unchanged |
| research/data/v32/landing_u8/u8_brhash_ifconv.patch | 352cc13d5608fe2bb09ff78f5800a7aa | applies with `--exclude=research/data/prefetch/cache_pf.tsv`, as research's 16:2x note says (that hunk is stale on purpose; cache_pf.tsv is re-made instead) |
| research/data/v32/landing_u8/u8_brhash_ifconv_after_join.patch | acd13439360771ca307ec4d72d1ffed5 | applies after suitejoin2.patch + u8_landing.patch |
| research/data/validation/merge/suitejoin2.patch / _abguards / _after_x8 / u8val_after_both.patch | 86981aa6.. / 808ecc94.. / 9af8890d.. / 251be2d0.. | apply in both orders (below) |
| research/data/v32/held_tools/assemble_full_v32.sh | 0edafc5aaa9de3334fd83244a6a35f9a | moved unchanged (similarity 100 %) |

**No committed patch needed a re-cut.** New files, to be committed under `research/data/v32/landing_u8/recut_20261222/`:

| file | md5 | what |
|---|---|---|
| land_x8.sh | 52a91113ac693a5cc234fc13501fd4da | **The x8 landing, run from the repo root.** u8_landing.patch, then u8_brhash_ifconv.patch less cache_pf.tsv (`land_x8.sh join`: the _after_join variant); re-bases every memo that started with cache_val.tsv and that the patch left stale; moves assemble_full_v32.sh; checks the memo invariants. |
| x8_landing_at_d8b4c087c4.patch | 3b1898c96efa3bdbe701ec6a9116092d | The same delta as one patch (19 files, +3544 / -3): tree b6068101 at d8b4c087c4, 9a9aa2a7 at c42773d019, = land_x8.sh's. |
| x8_landing_after_join.patch | c7e223ef2e072000f12d06e19231d82f | The same, after the join commit (hjx's tree 5ee800d6). |
| v32_static.patch | be04a7fe28012597421bfc873e23a657 | **v32 under the static headline**, applied after the x8 landing (either order): 16 files under research/data/v32 (below). Applies at hx, hjx, hjxv, the c42773d019 stand-in and d8b4c087c4. |
| ../a21_switch/toolchain_a21.patch (proposal, research's call) | 09edbdf6ce4c4b63bb607590e0603e4e | cells/verify/toolchain.sh: an OPT-IN a21 fingerprint (BD_NPNR_REQUIRE=a21), CHECKED to fail on a18 (step 6). |

**What v32_static.patch changes** (all under research/data/v32/):
- `v32_code.sh`: pins v32's nextpnr (`V32_NPNR=npnr_a21`, `V32_NPNR_SHA=e5015ac1c00ecc25`, `V32_NPNR_FP='chains of type %s
  column by column'`) and adds `v32_tc`: it refuses unless `$SHARED/research_tc/npnr_a21` exists with that sha, that
  fingerprint, the in-process re-place and the sizer, and toolchain.sh passes on it; then exports TC and BD_NPNR_REQUIRE=a21.
- `v32_build.sh` (v32b) uses v32_tc instead of its npnr_a18 block.
- NEW `v32_route.sh` (v32r_*): v32_edge.sh's checks, v32_tc, board_rebuild.sh of the e1 spec (as edge_task.sh's step 1),
  then `status=SAME-ROUTE` (the rebuilt sdf is the arm's) / `ROUTE-DIFFERS` / `REBUILD-FAILED`. No GLS, no edge.
- NEW `v32_dynroute.sh` (v32dr): v32_dyn.sh's checks and 8acc13adfc's tools, build38.sh + gls38.sh, then the five STA
  columns as 8acc13adfc's edge38.sh computes them, with 8acc13adfc's dyn_sta.py and HEAD's; keeps both SDFs (gzip). No edge.
- `mk_v32.py`: emits v32r_v / v32r_l / v32r_s (2 cores, 16G, time 3x the kernels' longest farm build) and v32dr (2 cores,
  16G, 60 min) instead of v32e1_* / v32d; plan.txt and requests_NOT_FILED/ regenerated by it (mk_v32.py rewrites nothing
  after the patch).
- `dryrun/stubs.diff`: also stubs board_rebuild.sh. `README.md`: a "STATIC headline" section at the top.
- Not touched: v32_edge.sh, v32_dyn.sh (records), fingerprints.txt, edge_tasks.txt, specs/, dyn_tasks.txt, reuse_counts.tsv.

## Step 0: preconditions. Check all three before landing.
1. **Every held-batch request must be SUBMITTED, not only filed.**
   - A farm task checks out the head it sees at submission.
   - fofall_a1 / fofall_a2 / divack3_ab / pm_ab grep `for f in u4:x4 p8:p8`, so they FLOW-FAIL if submitted after
     the landing.
   - sc / bp / sm_u8s1 do not grep the loop. Their specs read research/data/unroll8/fixtures, which equal the landed
     frontend_u8 fixtures (keep/checks/u8_fixtures_vs_unroll8.txt).
   ```
   git fetch -q origin claude/cluster
   for r in fofall_a1 fofall_a2 divack3_ab pm_ab sc_u8s1 bp_u8s1 sm_u8s1; do printf '%-11s ' $r; git show origin/claude/cluster:results/$r/status.txt 2>/dev/null | grep -m1 '^commit' || echo 'NOT SUBMITTED -> wait'; done
   ```
   - Requests waiting at 22:30Z (gendyn_a2, racefind_v1, ruleval_v3, ruleval_v8) are unaffected:
     - specscan: 0 of 175 rebuild inputs differ between HEAD and the landed tree (keep/checks/specscan_hx.txt).
     - Their bodies read none of the landing's paths.
   - Any later refile of the 13 bodies that grep the old loop FLOW-FAILs, by design (v32 README section 0 (a)).
2. **The landing's paths are unchanged since the checked base.** This must print nothing:
   `git diff --name-only d8b4c087c4 HEAD -- research/tools/suite/suite_x4.sh cloud/fixtures/frontend_u8 research/data/autorw/cache_v11.tsv research/data/validation/autorw/cache_val.tsv research/data/exitmerge/cache_em.tsv research/data/exitmerge/v2/cache_em.tsv research/data/ifconv/cache_if.tsv research/data/prefetch/cache_pf.tsv research/data/v32 research/tools/headline38/assemble_full_v32.sh`
3. **Recommended: `bash $WD/keep/scripts/preflight_static.sh HEAD pf_now`** (about 15 min, 1 core; /tmp/bot/repo untouched).
   It does steps 1, 2, 4 and 5 on a stand-in. At ec74dc61b7 it printed (keep/checks/preflight_static_ec74dc61b7.txt):
   ```
   == preflight pfs_ec74dc61b7 at ec74dc61b7 farm: withdraw ruleval_v3 and ruleval_v8 (owner 23:16 item 2); file ruleval_v8s (2026-12-22T23:39:14Z)
   landing paths changed since the checked base d8b4c087c4: 0 (the landing delta is the checked one)
   land_x8.sh rc=0: memo invariants hold: cache_val starts with cache_v11; cache_if == cache_val; cache_em.tsv cache_em.tsv cache_pf.tsv start with cache_val staged: 19 files; tree c4cf99b3e0d7370cd82ec0db93c2cfb583e5b128 
   x8_landing_at_d8b4c087c4.patch at pfs_ec74dc61b7's base: applies, same tree as land_x8.sh (c4cf99b3e0d7370cd82ec0db93c2cfb583e5b128)
   v32_static.patch (be04a7fe) rc=0:  16 files changed, 338 insertions(+), 77 deletions(-)
   v32_check rc=0 (silent)
   mk_v32.py rc=0, mk_v32_specs.sh e1 if_ab mt_ab so_ab rc=0 (part e1V: 8 routes part e1L: 8 routes part e1S: 16 routes ): files they changed: 0
   memo files starting with cache_val.tsv: cache_em.tsv cache_em.tsv cache_if.tsv cache_pf.tsv cache_val.tsv 
   pytest bdc rc=0: 126 passed, 1 skipped in 165.43s (0:02:45)
   test_landed_suite_x4: identical to research/data/v32/landing_u8/test_landed_suite_x4.txt (tmp path aside)
   dry_at_static: v32_check rc=0 (silent)
   dry_at_static: dry runs: 40 tasks;  8 status=FLOW-FAILED; 32 status=REBUILD-FAILED;
   dry_at_static: records vs the stand-in hs_s: 0 of 40 differ (normalised)
   dry_at_static: real SHARED, v32r_s task 1: status=FLOW-FAILED (no nextpnr at $SHARED/research_tc/npnr_a21 (flow v32's toolchain is not installed)) spec=research/data/v32/specs/x2/if_c
   dry_at_static: formcheck rc=0: TOTAL: 40 task(s) checked, 0 MISMATCH
   ```

## Step 1 (order a, the current plan: x8 before the join). Land.
```
cd /tmp/bot/repo                                   # research's tree, clean, at claude/research
mkdir -p research/data/v32/landing_u8/recut_20261222
cp $WD/keep/recut_20261222/* research/data/v32/landing_u8/recut_20261222/
cp $WD/keep/LANDING.md $WD/keep/MANIFEST.txt research/data/v32/landing_u8/recut_20261222/    # optional (evidence)
md5sum research/data/v32/landing_u8/recut_20261222/{land_x8.sh,*.patch}      # = the table above
bash research/data/v32/landing_u8/recut_20261222/land_x8.sh
```
- git apply prints "new blank line at EOF" whitespace warnings for the fixtures. These are expected: the files end in
  a blank line and are applied as they are.
- Then it prints:
```
before: research/data/exitmerge/cache_em.tsv starts with cache_val.tsv; own rows 2: binary_search:exitmerge ns_search:exitmerge
before: research/data/exitmerge/v2/cache_em.tsv starts with cache_val.tsv; own rows 2: prime:exitmerge_v2 ns_search:exitmerge_v2
before: research/data/ifconv/cache_if.tsv starts with cache_val.tsv; own rows 0:
before: research/data/prefetch/cache_pf.tsv starts with cache_val.tsv; own rows 1: ns_search:prefetch
u8_landing.patch: applied
u8_brhash_ifconv.patch (less cache_pf.tsv): applied
after: research/data/exitmerge/cache_em.tsv (rewritten by the patch) = new cache_val.tsv + its own rows
after: research/data/exitmerge/v2/cache_em.tsv re-based: new cache_val.tsv (164 lines) + its 2 own row(s) = 166 lines
after: research/data/ifconv/cache_if.tsv (rewritten by the patch) = new cache_val.tsv + its own rows
after: research/data/prefetch/cache_pf.tsv re-based: new cache_val.tsv (164 lines) + its 1 own row(s) = 165 lines
moved: research/data/v32/held_tools/assemble_full_v32.sh -> research/tools/headline38/assemble_full_v32.sh
memo invariants hold: cache_val starts with cache_v11; cache_if == cache_val; cache_em.tsv cache_em.tsv cache_pf.tsv start with cache_val
staged: 19 files; tree <depends on HEAD: b60681013783... at d8b4c087c4, 9a9aa2a7a3f9... at c42773d019>
```
- The one-step alternative is `git apply --index research/data/v32/landing_u8/recut_20261222/x8_landing_at_d8b4c087c4.patch`.
  It gives the same tree, but only while step 0.2 prints nothing. land_x8.sh re-derives the memo re-bases itself.

## Step 2: checks in the landed tree, before committing (expected output from hx / c42773d019)
```
python3 -m pytest -q -p no:cacheprovider bdc/                       # 126 passed, 1 skipped (HEAD: the same)
. research/data/v32/v32_code.sh; v32_check; echo rc=$?                # rc=0, prints nothing
python3 research/data/v32/mk_v32.py > /dev/null; V32_NOFETCH=1 bash research/data/v32/mk_v32_specs.sh e1 if_ab mt_ab so_ab | tail -n 4
git diff --stat                                                       # empty: nothing rewritten (everything else is staged)
L=$PWD bash $WD/keep/scripts/test_landed_suite_x4_x8land.sh | sed 's#/tmp/bot/tmp/x8land/#/tmp/bot/tmp/retime/#' | cmp - research/data/v32/landing_u8/test_landed_suite_x4.txt && echo SAME
```
- mk_v32_specs.sh prints `part e1V: 8 routes / part e1L: 8 routes / part e1S: 16 routes / specs: 32 written`.
- test_landed_suite_x4 prints SAME: the seven cases A-G as committed. A x8 fastest -> x8; B/C/D/F -> x4; E -> x8;
  G collatz -> x2 with no x8 run.
  - Its control is HEAD's suite_x4.sh. There A ships x4 and E ships x2 (keep/checks/test_landed_suite_x4_NEG_n0.txt).

Checks done here beyond those (records in keep/checks/):
- a. **v32_check negatives.** HEAD fails with "suite_x4.sh lacks 'for f in u4:x4 u8:x8 p8:p8'". HEAD + u8_landing
  only fails with "cloud/fixtures/frontend_u8/brhash/... is -, v32's is 834c28a5" (v32check_heads.txt).
- b. **x8 fixtures remade by HEAD's own frontend** (with the samecond check 261599b51f and ifconv):
  - FE_UNROLL_N=8 remakes 14 / 14 x8 fixtures byte for byte: the landing's 11, plus fibcall / usqrt / crcu8 from
    u8val_after_both.
  - Each one's netlist under HEAD's bdc (storeonly + A111) = u8m's (u8_forms.tsv).
  - NEG: at FE_UNROLL_N=4 the remake differs from the x8 fixture and equals x4 (x8remake_hjxv.txt).
  - So the x8 rows stay u8m's.
- c. **Memo files** (memo_prefix_heads.txt): after the landing, every memo that started with cache_val.tsv still does.
  The npf head (cache_pf not re-made) shows cache_pf and v2/cache_em failing it.
- d. **assemble** (assemble_hx_hjx.txt):
  - assemble_v32.sh self-tests: BASE u8m and BASE v30 give 4 SAME; neg gives 4 DIFFERS. This holds at hx and at hjx.
  - assemble_full_v32.sh at its new path:
    - at hx (no join): rc=1, "No such file ... suite_full.txt". It needs the join.
    - at hjx: 4 SAME group checks. On BASE=v30 self-test rows its full table equals full_v30's past the 4-line header
      (title / time stamps). On u8m rows the h37 group is 0.782.
- e. **Real rebuilds at hx**, the e1 specs, as edge_task.sh step 1 runs them: npnr_a18 8eb763d9512916cd, toolchain.sh OK (keep/rebuild/):
  - if_convert s1: `board_rebuild: if_convert seed 1 OK -- sdf b81780a4, trimmed fasm f2532f20, bit 7e47712c` (22:14-22:44Z).
    The sdf is so_ab's arm route; the trimmed fasm equals helper solanding's pre-A111 rebuild.
  - loop_path s1: `board_rebuild: loop_path seed 1 OK -- sdf 11ed4ff9, trimmed fasm b69c9c40, bit 98969090` (22:44:56-23:01:53Z).
  - So the landed tree rebuilds both arm routes unchanged.
- f. **listcheck2 / listverify2 at the join heads** (listcheck2_summary.txt):
  - hjx: 83 / 59 / 59-of-59; WANT_U8=0 PASS; WANT_U8=1 FAILs on fibcall / usqrt.
  - hjxv: WANT_U8=1 PASS; WANT_U8=0 FAILs.
  - Each is the other's control.

## Step 3: commit (one commit; stage research/LOCK with your helper as usual). Message draft, house style:
```
x8 form LANDED (u8m, adopted 42f9e2f848): suite_x4.sh tries u8 after x4; 11 frontend_u8 fixtures (brhash's under ifconv)

helper x8land's land_x8.sh (recut_20261222, md5 52a91113): u8_landing.patch f75d0a44 + u8_brhash_ifconv.patch 352cc13d
less cache_pf.tsv; cache_pf.tsv and exitmerge/v2/cache_em.tsv re-based on the new cache_val.tsv (their own rows kept);
assemble_full_v32.sh moved from v32/held_tools to research/tools/headline38. Measured on stand-ins at d8b4c087c4 and
c42773d019: v32_check rc=0 (HEAD and HEAD + u8_landing alone fail it); bdc 126 passed; landed suite_x4.sh on a fake
suite_one.sh = the committed 7 cases; HEAD's frontend remakes 14/14 x8 fixtures and their netlists are u8m's; e1 specs
rewritten unchanged; board_rebuild at the landed tree on a18 gives the arm sdfs (if_convert s1 b81780a4, loop_path s1 11ed4ff9).
Not shown: no x8 route built here; the landed suite_x4.sh ran only on a fake suite_one.sh; a21 is not in.
```

## Step 4: v32 under the static headline (the commands are in "LAND v32 NOW" above; this is its commit message)
```
v32 under the static headline: no edge requests; v32r_* (a21 rebuilds of the 32 reused arm routes) + v32dr (Dynamatic route + STA); unroll8 RESULT corrected

helper x8land's v32_static.patch (md5 be04a7fe) after the owner's 22:38 method: v32_code.sh pins npnr a21 (e5015ac1c00ecc25;
v32_tc checks the sha and the literal 'chains of type %s column by column', absent in a18 8eb763d9512916cd); v32_route.sh
(v32r_v/l/s, 32 tasks: rebuild each reused arm route on a21, SAME-ROUTE / ROUTE-DIFFERS) and v32_dynroute.sh (v32dr, 8:
build38 + gls38 + the five STA columns, no edge); mk_v32.py emits them instead of v32e1_* / v32d. Measured on stand-ins at
ec74dc61b7 and 1f0b52ab10: every task runs to the flow step (board_rebuild stubbed) on a fake SHARED whose npnr_a21 is
$SHARED/npnr/tc/a21, and stops with "no nextpnr at $SHARED/research_tc/npnr_a21" on the real one; the same tasks at
d8b4c087c4 (no x8) all refuse. One real v32r task on a21 (if_convert s1): SAME-ROUTE, sdf / fasm / frames = a18's; it
first found that the request's PART=e1S leaked into build_bench.sh as the FPGA part (fixed: unset). One real v32dr task:
ROUTED with its STA columns.
unroll8/README: x8's headline move v30 -> u8m is ours x0.981 and Dynamatic x1.041 (67 % of it in log terms is Dynamatic);
progress is reported on ours alone.
Not shown: a21 is not installed in research_tc; 31 of the 32 routes were not rebuilt on a21; no speed figure (sta / kwin).
```

## Step 5: at the landing commits L, before filing v32 (about 10 min, 1 core)
`bash $WD/keep/scripts/dry_at_static.sh L dry_L` -- expected (as at the stand-in hs, x8 landing + v32_static.patch):
```
v32_check rc=0 (silent)
dry runs: 40 tasks;  8 status=FLOW-FAILED; 32 status=REBUILD-FAILED;
records vs the stand-in hs_s: 0 of 40 differ (normalised)
real SHARED, v32r_s task 1: status=FLOW-FAILED (no nextpnr at $SHARED/research_tc/npnr_a21 (flow v32's toolchain is not installed)) spec=research/data/v32/specs/x2/if_c
formcheck rc=0: TOTAL: 40 task(s) checked, 0 MISMATCH
```
- v32r_*: every check passes (spec, fixture, vectors, v32_check, v32_tc on a21), then the stubbed board_rebuild.sh records
  TC = npnr_a21 (nextpnr e5015ac1c00ecc25), BQ_FASM_REPORT=1, the spec and the fixture md5, and the task ends REBUILD-FAILED
  "board_rebuild: STUB" by design. v32dr runs with TC=/nonexistent: it passes the manifest, input_md5, committed-fixture
  and v32_check checks, then stops at toolchain.sh, by design.
- The real-SHARED line is the switch's guard: until step 6 is done, every v32b / v32r task stops there.
- Control at d8b4c087c4 + v32_static.patch (no x8 landing; keep/checks/NEG_dry_at_static_n0v.txt): v32_check rc=1 "not
  flow v32: research/tools/suite/suite_x4.sh lacks 'for f in u4:x4 u8:x8 p8:p8'"; 40 / 40 FLOW-FAILED on it; records vs
  hs_s: 40 of 40 differ (keep/checks/cmprec_static.txt).
- **Caveat on the "records ... differ" line:** dry_at_static.sh's first norm() took no file argument, so every comparison
  it printed before 2026-12-23 00:0x compared two empty strings (it printed "0 of 40" even for the control). Fixed; the
  two runs that count were re-compared with keep/scripts/cmprec.sh: the ec74dc61b7 stand-in 0 of 40 differ, the
  control 40 of 40. dry_at.sh (the pre-static drafts) had the right norm(): its "0 of 40" lines stand.

**Real runs on the stand-in hs (records in keep/real/):**
- **v32r_s task 1 (if_convert s1) on a21, first run (23:03-23:26Z, stand-in 75d1e53188): REBUILD-FAILED, and it found a
  bug.** The request line `PART=e1S exec bash ...` exports PART; cells/hw/build_bench.sh reads PART as the FPGA part
  (`${PART:-xc7z010clg400-1}`), so the rebuild routed and then fasm2frames failed ("Part None not found").
  - The route itself is a18's, byte for byte (keep/checks/a21_route_identity_if_convert_s1.txt): sdf b81780a4 (= the
    spec's), untrimmed fasm 0115a1f8 and routed json 6904373b, equal to the a18 rebuild at hx. That is the first check of
    npnr's claim on a v32 route.
  - Fix: v32_route.sh takes PART and unsets it (v32_static.patch be04a7fe). The board_rebuild stub now records PART; the
    dry runs show PART=unset on all 32 v32r tasks.
  - **v32_edge.sh and v31_edge.sh (never filed) have the same leak**: every v32e1_* / v31 edge task would have ended
    REBUILD-FAILED. No filed request exports PART (grep of research/cluster/requests).
- **v32r_s task 1, rerun on the fixed body:** `status=SAME-ROUTE kernel=if_convert seed=1 ... sdf=b81780a4 rc=0 nextpnr=e5015ac1c00ecc25 (board_rebuild:
  if_convert seed 1 OK -- sdf b81780a4, trimmed fasm f2532f20, ...)` (stand-in b72530fdc9, 23:49-00:05Z, 947 s, 1.0 GB).
  Against the a18 rebuild at hx: sdf, trimmed and untrimmed fasm, routed json and .frames are byte-identical; only the
  .bit md5 differs, because its header embeds the .frames path (keep/checks/a21_route_identity_if_convert_s1.txt).
- **v32dr task 1 (Dynamatic countnegative s1, 23:26-23:37Z, 672 s wall, 1.9 GB; build 394 s, gls_build 253 s, sta 11 s):**
  `status=ROUTED`, nextpnr 6e5d224472232d5d. nextpnr_ps 12067.1. Both dyn_sta.py's (8acc13adfc's and HEAD's; the same
  file today, e5e65212a3) give: nextpnr SDF 12067.0, prjxray SLOW_MAX 18720.0, meas (dyn_corner) 9813.1, meas (GLS band)
  9943.0. route_sdf d014b06d, xray_sdf 95e5eb4a, fasm eee12c8e. OUT keeps both SDFs gzipped (161 K + 205 K)
  (keep/real/out_v32dr_t1/).

## Step 6: the a21 switch (research's, NOT done here; FOR-NPNR 22:23 adopts a21 for flow v32)
What it needs, in order:
1. **Install** (one copy, as npnr_a18 was): `cp -a $SHARED/npnr/tc/a21 $SHARED/research_tc/npnr_a21`, then
   `sha256sum $SHARED/research_tc/npnr_a21/openxc7/bin/nextpnr-xilinx | cut -c1-16` must print e5015ac1c00ecc25 and
   `TC=$SHARED/research_tc/npnr_a21 cells/verify/toolchain.sh` must pass (10 ok today). v32_tc checks both again per task.
2. **patches/**: `git show origin/claude/npnr:npnr/patches/a21/npnr-async-timing.patch > patches/nextpnr-xilinx-async-timing.patch`
   (sha256 5d2a2f956ffb4977; today's file is a18's, f3cce985b48df28a; a21 = a18 + the DSP-chain legaliser fix, 216 diff
   lines), plus an "a21" paragraph in patches/README.md beside a18's (npnr/data/a21/README.md: the fix, "every placement
   that legalised before is unchanged").
3. **toolchain.sh fingerprint, CHECKED to fail on a18:** the literal `chains of type %s column by column` (a21's log_info
   when it compacts a chain type column by column). `strings -a | grep -cF`: 1 in a21 e5015ac1c00ecc25, 0 in a18
   8eb763d9512916cd, 0 in the image's 6e5d224472232d5d (keep/checks/a21_fingerprint_candidate.txt). toolchain.sh's
   CHECKS today print 10 ok on a18 AND a21: they cannot tell them apart.
   - It cannot go into CHECKS unconditionally: the image binary (Dynamatic's builds, the default $TC) and every a18 flow
     in flight would fail (patches/README.md says the same of a18's literal).
   - `keep/a21_switch/toolchain_a21.patch` makes it opt-in: `BD_NPNR_REQUIRE=a21` adds a18's literal and a21's to the
     checks (`a18` adds a18's; unknown names exit 2; unset = today's 10 checks). v32_tc already exports
     BD_NPNR_REQUIRE=a21, so every toolchain.sh a v32 build runs (board_rebuild.sh, lane2.sh) asks for it once this lands.
     Checked (keep/a21_switch/toolchain_a21_check.txt): a21 REQUIRE=a21 rc=0 (12 ok); **a18 REQUIRE=a21 rc=1, MISSING
     (a21)**; image REQUIRE=a21 rc=1; every binary unset rc=0 (10 ok); bogus rc=2.
4. Then re-run step 5: the real-SHARED line must show the task passing v32_tc.

## Step 7: file v32 (ADOPTED = ifconv,storeonly; 40 tasks, 80 cores at once)
WHEN: after step 6 (v32r_*: v32_tc refuses otherwise) and, for v32dr, the staged export at $SHARED/dyn38/front_v32 (it is
there; its manifest is committed). v32b: none (tasks_build.txt is empty for this ADOPTED set).
**Research's decisions, not made here:** countnegative is PROVISIONAL (pm_ab); the PREDICTION lines are yours, written
before filing.
```
for r in v32r_v v32r_l v32r_s v32dr; do cp research/data/v32/requests_NOT_FILED/$r.sh research/cluster/requests/$r.sh; done
# fill the placeholders ONLY in the filed copies (mk_v32.py regenerates requests_NOT_FILED):
sed -i 's/<ADOPTION COMMIT(S)>/ifconv 72f125bf83, storeonly de379f3545 + A111 003638fb16, M3 fcb428e871, x8 (u8m 42f9e2f848) L/' research/cluster/requests/v32*.sh
#   ... and replace each "# PREDICTION: <research, before filing>" line with the prediction
grep -n '<' research/cluster/requests/v32*.sh     # nothing left
for p in e1V e1L e1S; do echo "$p $(grep -c "^$p	" research/data/v32/edge_tasks.txt)"; done   # 8 8 16 = v32r_v 1-8, v32r_l 1-8, v32r_s 1-16; v32dr 1-8 = dyn_tasks.txt's 8
```
- Commit and push; the filed copies need L in the pushed history.
- A v32r task that ends ROUTE-DIFFERS: a21 placed that arm route otherwise, so (kernel, seed) becomes a v32b build
  (`python3 research/data/v32/mk_v32.py --rebuild K:S`), and its row waits for it.

| request | array, cores, mem, time | tasks: kernel s1-4 (set) | arm route (sdf s1) | form (= the landed rule's) |
|---|---|---|---|---|
| v32r_v | 1-8, 2, 16G, 710 | 1-4 countnegative (v), 5-8 xbingcd (v) | if_ab/1-4 (ed18d4ce), if_ab/5-8 (7b7f3213) | x2 (xbingcd tries x2,p8; p8 BUILD-FAILED on all 4 arms) |
| v32r_l | 1-8, 2, 16G, 620 | 1-4 loop_path (h), 5-8 nested_loop (h) | so_ab/1-4 (11ed4ff9), so_ab/9-12 (dc2034f8) | x2 |
| v32r_s | 1-16, 2, 16G, 290 | 1-4 if_convert, 5-8 single_loop (h); 9-12 test_memory_10, 13-16 test_memory_18 (v) | so_ab/13-16 (b81780a4), so_ab/5-8 (2e882a68), mt_ab/1-4 (3108217f), mt_ab/5-8 (b4478f7d) | x2 |
| v32dr | 1-8, 2, 16G, 60 | 1-4 countnegative, 5-8 xbingcd: Dynamatic (v) | input 92623676 / 7598a6cc = committed fixtures | x2 (form-matched to ours) |

- formcheck (keep/checks/formcheck_hs.txt; the task lists are the old drafts', relabelled): 40 tasks, 0 MISMATCH. Each
  reused arm route tried exactly the forms the landed tree tries and shipped the spec's form. No v32 task is on a kernel
  with an x8 fixture (17 kernels have one; v32's rows for them are u8m's). Control: 6 MISMATCH (formcheck_NEG.txt).
- Times: 3x the longest farm build of the part's kernels (an INPLACE rebuild re-runs the route with the sizes fixed: local
  rebuilds took if_convert 30 min (build 63), loop_path 17 min (build 114)). v32dr: build38 + gls38 took 179-201 s on the
  farm (val_dyn_s2n/23, /29), so the 60 min floor.

## Order (b): the validation join first, then x8
- The join's own preconditions are in research/data/validation/merge/README.md: the held-out table recorded with
  prime's rows.
- Join commit:
  ```
  git apply --index research/data/validation/merge/suitejoin2.patch && git apply --index research/data/validation/merge/suitejoin2_abguards.patch
  bash research/tools/headline38/assemble_full_v30.sh && git add -A research/data/headline38
  ```
  Then the x8 commit:
  ```
  bash research/data/v32/landing_u8/recut_20261222/land_x8.sh join
  git apply --index research/data/validation/merge/u8val_after_both.patch     # research's decision: APPLY, after both
  ```
- land_x8.sh join printed the same lines, plus "cache_v11.tsv (rewritten by the patch) = new cache_val.tsv + its own
  rows". The tree was 5ee800d6 (hjx).
- Checks at hjx / hjxv: the step 2 checks, step 4's dry runs (0 of 40 records differ from hx's), formcheck 40/40 OK,
  and the assemble and listcheck checks above.
- **Order (a) followed by the join later.** After x8: suitejoin2_after_x8.patch + suitejoin2_abguards.patch +
  assemble_full_v30.sh, then u8val_after_both.patch.
  - This applies at hx. Its tree equals hjx's except one time-stamp line in full_v30/table_s.txt and table_best.txt.
  - So both orders end at the same tree.

## Not shown
- No speed figure: under the static headline the table is helper sta's (Dynamatic's STA) and kwin's (our kernel window);
  v32r only shows whether a21 reproduces each arm route, and v32dr gives the STA columns of today's dyn_sta.py.
- Only one route (if_convert s1) was rebuilt on a21 here; npnr's claim (every placement that legalised under a18 is unchanged) is
  what v32r tests on the other 31.
- a21 is not installed in $SHARED/research_tc, toolchain_a21.patch is not applied, patches/ still holds a18.
- No x8 route was built or timed. brhash's x8 form (new under ifconv) has a zero-delay RTL check only (retime).
- The landed suite_x4.sh ran only against a fake suite_one.sh.
- Dry runs stop at the flow step (board_rebuild stubbed; v32dr at toolchain.sh with TC=/nonexistent).
- The real landing commits do not exist yet; steps 0.3 and 5 repeat the checks on them.
- The held batch's own bodies were not re-dry-run here; the validation kernels' x8 trials (fibcall / usqrt / crcu8) are
  not prepared.
