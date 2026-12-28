# helper retime: v32 campaign prep (combination check + v32 layout), report due 17:30 UTC
Worktree /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/retime/wt (detached; 42f9e2f848 since 15:2x). TMPDIR /tmp/bot/tmp/retime.
Deliverables being built in wt/research/data/v32/ and wt/research/tools/headline38/assemble_v32.sh; copied to keep/ at the end.

## STATE (2026-12-22T16:18Z): FINISHED. Nothing of mine is running.
- Deliverables: keep/ (171 files, MANIFEST.txt = repo path + md5 + note). Nothing committed or filed.
  Main: keep/research/data/v32/README.md (sections 0-8), research/tools/headline38/assemble_v32.sh (BASE u8m).
- brhash RTL done: ifx8 PASS 10/10, ifx4 PASS 10/10, basex8 PASS 10/10, neg (xor constant +2) FAIL 3/10.
- Real rebuild countnegative s1 at h8 (2283f552a7 + x8 landing): OK sdf ed18d4ce = spec's.
- Worktree wt/ left in place (detached 42f9e2f848 + untracked v32 files = keep/). Remove with
  `rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune`. /tmp/bot/tmp/retime holds the scan trees and dry-run clones (lost at job end).
- Left (README section 7): mk_v32.py writing set-f per-form lines itself (no subset needs them); the validation x8 trials
  (validation item); committing the x8 landing (two patches in landing_u8/, after waiting A/B requests are submitted);
  re-run v32_check + one dry run + mk_v32_specs.sh e1 at the x8 landing commit.

## STATE (2026-12-22T16:14Z)
- DONE: real rebuild countnegative s1 (if_ab arm spec) at h8 = 2283f552a7 + x8 landing: OK, sdf ed18d4ce = spec's, trimmed
  fasm 0105530b (= stand-in rebuild's), 15:43-16:13 (records/at_2283f552a7/rebuild_countnegative_s1.log).
- brhash RTL (zero delay, vec.exp = C oracle's): ifx8 834c28a5 PASS 10/10 (1806 cyc), ifx4 6a0e83ac PASS 10/10 (1834),
  basex8 13b6a97b PASS 10/10 (2114). RUNNING: neg (u8rtl/rtl.sh, PID of vvp 3515019); after it: stop rtl.sh (it would
  redo ifx4/basex8), fill README @@NEG@@, mkkeep.sh, final report.

## STATE (2026-12-22T15:56Z)
- brhash x8 under ifconv (the ifconv x x8 kernel): RTL PASS 10/10 (zero delay; vec.exp = the C oracle's). Still running:
  neg (u8rtl/rtl.sh), ifx4 + basex8 (u8rtl/rtl_p.sh), ~20 min each.
- Real rebuild countnegative s1 at h8 running (started 15:43, /tmp/bot/tmp/retime/ana/rebuild_countnegative_s1_at_h8.log).
- README section 2 table refreshed with the x8 column. Everything else as at 15:44.

## STATE (2026-12-22T15:44Z)
- Since 15:38: dry runs at the REAL ifconv landing 2283f552a7 + x8 landing (variant h8; records/at_2283f552a7/): e1v t1/t5,
  e1s t1 reach the stub; v32d t1/t5 pass all checks, stop at toolchain.sh (TC=/nonexistent, by design); specs at h8 byte-equal;
  negatives neg_hnou8 / neg_hnobr FLOW-FAIL in v32_check. v32_check at 2283f552a7 itself: fails only on the x8 lines (rc=0 less them).
- set f (one form per task) added to v32_build.sh (+ mk_v32_specs.sh / v32_edge.sh accept it; per-form rule fixed to
  suite_x4.sh's "clean where the route shipping SO FAR is"); dry-run varshift s3 x2/u4/u8 OK, wrong-md5 line FLOW-FAILs.
- assemble_v32.sh real mode at h8, nothing landed: 37 = table_u8ms 0.782, 16 of the 21 MISSING.
- provisional.txt (countnegative, edn_fir; firffm marker flaw) -> plan.txt + v32e1_v header.
- RUNNING: real rebuild countnegative s1 (if_ab arm spec) at h8 (/tmp/bot/tmp/retime/ana/rebuild_countnegative_s1_at_h8.log,
  toolchain.sh OK, npnr_a18 8eb763d9512916cd), started 15:43; brhash RTL: u8rtl/rtl.sh (ifx8 then neg) + rtl_p.sh (ifx4, basex8).
- NEXT: fill README @@BRHASH_RTL@@, mkkeep.sh -> keep/ + MANIFEST, final report (by 17:30).

## STATE (2026-12-22T15:38Z)
- Coordinator msgs 2 (u8m ADOPTED) and 3 (ifconv LANDED 72f125bf83, HEAD 2283f552a7; firffm marker flaw) being folded in.
- (c) DONE: no candidate / M3 / prefetch changes any x8 fixture or netlist of the unroll8 kernels (+nested, + validation x8):
  scan/u8/u8_forms.tsv (mk_u8.py from fe/em raw files) -> v32 rows for them = u8m's. FINDING: ifconv x x8 on brhash (suite
  kernel, no table row): x8 834c28a5 != x4 6a0e83ac under ifconv -> NEW x8 form only with both; netlist 3362a4a8.
- (d) DONE: assemble_v32.sh BASE=u8m default; selftest SAME vs table_u8ms 0.782 / u8mbest 0.825 (+ val), neg DIFFERS;
  ifconv+storeonly variant also SAME/DIFFERS on the 37.
- (a) DONE (draft): landing_u8/u8_landing.patch (f75d0a44) + test (7 cases) + u8_brhash_ifconv.patch (352cc13d; made AT
  2283f552a7: brhash x8 fixture + memo row in cache_v11/val/em/if/pf, cache_pf RE-BASED: ifconv's landing left
  research/data/prefetch/cache_pf.tsv not starting with cache_val.tsv -> pf_ab.sh arm pf FLOW-FAILs on any rerun at >= 72f125bf83;
  pf_ab itself was submitted 14:34Z at c19292fa1c, unaffected).
- mk_v32.py: x8 section (fingerprints: suite_x4 grep u8:x8, 14 x8 fixture lines incl. brhash, one x8 emit; STOP if an x8 kernel
  of the 37/21 changes: none of 16 subsets does), provisional.txt (countnegative, edn_fir: firffm flaw) into plan + v32e1_v header.
- v32_check at 2283f552a7: as is FAILS on the x8 grep (x8 not landed: expected); less the x8 lines: rc=0 (all ifconv/M3 lines hold).
- RUNNING: dryrun/run_dry_u8.sh (variants h8 / neg_hnou8 / neg_hnobr at 2283f552a7; records/at_2283f552a7/); /tmp/bot/tmp/retime/u8rtl/rtl.sh
  (brhash x8 RTL: ifx8, neg, ifx4, basex8). pfscan RTL DONE: empf PASS 13/13 + 10/10, neg FAIL 8/13 + 4/10.
- NEXT: README final, keep/ + MANIFEST, final report by 17:30.

## STATE (2026-12-22T15:26Z) -- superseded
- wt moved to 42f9e2f848 (detached; no flow-path change since 8cf1c24572, checked by git diff of bdc cells cloud kernels research/tools).
- (c) DONE: the 10 committed x8 fixtures (research/data/unroll8/fixtures: the 9 + nested) are remade byte-identical by the
  frontend at FE_UNROLL_N=8 in trees base (HEAD), if, all (four), all5 (four + prefetch); their netlists are identical under bdc
  of v30, HEAD (M3), HEAD+divack, HEAD+storeonly, HEAD+all -> v32's rows for the unroll8 kernels are u8m's rows, no rebuild.
  Validation x8 fixtures (fibcall/usqrt/crcu8/...) unchanged too (table16). FINDING: ifconv x u8m interaction on brhash (a suite
  kernel, not in the 37 / 21): under ifconv its x8 (834c28a5) differs from its x4 (6a0e83ac), so brhash GAINS an x8 form only
  when both land (at HEAD its x8 = its x4: no form). Rechecking in trees all/all5/em (run4).
- (a) landing patch drafted: wt/research/data/v32/landing_u8/u8_landing.patch (suite_x4.sh forms loop u4:x4 u8:x8 p8:p8 +
  header; cloud/fixtures/frontend_u8 for the 10; memo rows already in cache_v11.tsv). Fake-suite_one test: 7 cases as the rule.
  13 bodies grep 'for f in u4:x4 p8:p8' (A/B bodies, vbuild.sh, u8_v30.sh...): they refuse a head with the landing.
- RUNNING: /tmp/bot/tmp/retime/u8chk/run3.sh, run4.sh (frontend checks, 1 core); pfscan rtl streams (2 vvp).
- NEXT: mk_v32.py u8m base (fingerprints, guard for per-form builds), v32_code.sh, assemble_v32.sh base u8m + selftest vs
  table_u8ms, dry run at ifl + u8 landing, README, keep/, final report by 17:30.

## STATE (2026-12-22T15:10:40Z)
- DONE: combination scan complete (table16.tsv): 26 changed inputs, 0 interactions (all-four netlist = the single candidate's
  everywhere; no input touched by two) -> RTL check has no subject. mk_v32.py for ADOPTED=ifconv: the 37 unchanged; the 21:
  countnegative, xbingcd (if_ab arms), test_memory_10/18 (M3, mt_ab arms); no v32b; v32e1_v 8x4/720, v32e1_s 8x2/60, v32d 8x4/720.
  Dynamatic staged at $SHARED/dyn38/front_v32 (countnegative, xbingcd ok). KEY FINDING: Dynamatic's estimator gains more from
  ifconv than ours (cycles 16460->8270, 1286->134): crude v32 val rows countnegative 1.351->~2.1, xbingcd 1.031->~1.26 (worse).
  xbingcd's new p8 form PNR-FAILED on all 4 if_ab arms (ships x2).
  Dry runs: all bodies pass at my stand-in AND at iflanding's staged landing (snapshot 14:30); 5 negatives FLOW-FAIL;
  assembly selftest SAME x4 / neg DIFFERS; fake-landed + bad-result tests; full-suite draft = full_v30 on v30 rows.
- NEWS from research commits (14:5x): divack NOT adopted as is (b00493ce9b); exitmerge sound (A107) but undecided, its landing
  patch changes (refusal checks; helper exitwide v2) -> rescan when it lands; prefetch in the repo (c19292fa1c, pf_ab filed).
- DONE also: real rebuild of test_memory_10 s1 (mt_ab arm route) at iflanding's staged landing: OK, sdf 3108217f = the spec's.
- DONE also: real rebuild of countnegative s1 (if_ab arm) at the stand-in: OK sdf ed18d4ce = spec's. prefetch x exitmerge on
  ns_search = a REAL two-candidate kernel (fixture eca61def, netlist 8a7257cc, built by no A/B); prefetch changes nothing else on
  top of the four.
- RUNNING: RTL check of ns_search arms (base/em/pf/empf/empf_neg, C-derived answers), 3 streams /tmp/bot/tmp/retime/pfscan/rtl.sh
  (TAG a/b/c), ~30 min.
- NEXT: README final (draft /tmp/bot/tmp/retime/README_v32_draft.md), keep/ + MANIFEST, final report. Re-check v32_check at
  iflanding's real landing commit if it appears before 17:30.
