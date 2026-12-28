# complete: ours' leading partial forms, and what each missing route needs (helper complete, 2026-12-23)

Source table: research/data/static/table_kt_0900Z. The same assembler was re-run three times:
- at origin/claude/cluster 446e9b2a91 (10:00Z), where varshift x8 became complete (CLEAN 1.350) and the headline was 0.836 over 18;
- with this patch, at research 3ee5ec8232 and cluster 069f9388b8 (10:30Z), output in /tmp only. There the headline is still
  0.836 over 18, and every kernel is PROVISIONAL or worse, because no rj_ship wave has landed;
- at research 258fcc03cd and cluster 6d7465b89f (11:07Z), with this patch: the same, except that edn_fir is now WAITING
  (kwin_ship_cpl).

Forms rule: research/tools/static/forms_table.py pick_full. A form competes only if it has an OK row on every seed of the
kernel's full seed set. Ratios are SLOW_MAX over SLOW_MAX against Dynamatic's table pick (npnr_a21).

Nextpnr: every route of ours below was routed by npnr_a18 8eb763d9512916cd. That covers flow v30 a18, x4all_a, u8b_v30 and
val_build. Every local rebuild and judge here ran with the same binary, and `TC=npnr_a18 BD_NPNR_REQUIRE=a18
cells/verify/toolchain.sh` returned rc 0.

Each kernel gets two predicted ratios:
- "partial means": the complete form's mean = the picked form's mean x (partial form / picked form, on the shared seeds).
  This is the brief's method.
- "build figure": each missing route's own build-time bench figure (its suite lat_call_sum_ns) x the same kernel and
  form's kwin_smax / build-lat ratio on its OK seeds. This uses what is known about the missing route itself. It is the one
  stated in keep/PREDICTION.txt (stamped 09:55:54Z, before any rebuild).

## Per kernel, sorted by how much the table would move

| # | kernel | table now (ours pick, ratio) | leading partial form (on its seeds) | missing (seed form), and what it needs | predicted when complete | done now? |
|---|---|---|---|---|---|---|
| 1 | lfsrfind | x2 10468, **1.429** | x4 3/4: 7942 vs x2 10570 on s2-4 | s1 x4. **Done:** spec made; rebuilt fresh at e980ecf1d0 to sdf a2569aaa (fasm d6778d51); ship-only reference made (vvp shadow SAME); kwin_ship_cpl task 1 start-tested at 3ee5ec8232: **OK, kwin_smax 11089.1 ns**, controls ok/ok | **measured 1.191** (x4 mean 8728.8 ns). Partial means gave 1.073; build figure gave 1.186 | YES: drafted and start-tested. Headline 0.836 -> 0.828 |
| 2 | xorshift | no row (WAITING) | x8 3/4: 8226 (s2-4); x4 3/4 (s2 SHIP-FAILED) | s1 x8: kwin_ship_x8 task 20 refused the rebuild at HEAD (sdf 9f032851, not c3733279). Its spec carries BUILD 5582a3614d since f3eef7a4bb. **kwin_ship_x8r task 5**, start-tested: the rebuild gave "OK -- sdf c3733279" (rounds 1-4 = the build's); then **OK, kwin_smax 8333.0 ns** (gs ROWS-VVP, controls ok/ok) | **measured: x8 complete, mean 8252.8 ns, ratio 0.781**; enters the headline: 0.828 -> 0.825 over 19 | YES: kwin_ship_x8r, start-tested. x4 can never be complete (s2 fails SLOW_MAX) |
| 3 | twoloops | x4 6060, 1.413 | x8 2/4: 5364 vs 6105 on s2,3 | s1 x8 SHIP-FAILED at SLOW_MAX (x8 task 12: FAIL 1/11). s4 x8 rebuild refused (task 15: 7113c0cc, not 5f76be1a); re-run as kwin_ship_x8r task 4 (BUILD fd16ae50ad), per the coordinator | would be ~1.242 (partial means) | **IMPOSSIBLE as shipped:** s1's route fails SLOW_MAX, so a new s1 x8 route is needed (helper tlfail) |
| 4 | quadrec | x4 4429, 1.553 | x8 1/4: 4096 vs 4397 on s1 | s4 x8: x8 task 11 still running. s2 / s3 x8 rebuilds refused (x8 tasks 9 / 10: b80e8ac7 / a6477880); re-run as **kwin_ship_x8r tasks 2 / 3** (BUILD f965175e8f) | ~1.447 (partial means), if task 11 is OK too | YES: kwin_ship_x8r (+ task 11) |
| 5 | edn_fir (v) | no row (NO-REQUEST) | u4 3/4: 759666 (s1,3,4); x2 1/4 | s2 u4: the spec existed. It does **not** rebuild at HEAD (sdf c7a6d225; sizer round 1 already differs). At its BUILD 00e44cfee0 it matches: sdf e6e2804c, fasm b7c56ddb; that BUILD pin has been honoured since f3eef7a4bb. **Done:** ship-only reference (PASS 8/8, lat 522624, vvp shadow SAME). kwin_ship_cpl task 2 run locally at 258fcc03cd: **OK, kwin_smax 1009584 ns**, controls ok/ok | **measured: u4 mean 822146 ns, ratio 1.080** (the build figure gave 1.076). A memory kernel with no re-judge: NOT-CLEAN, so not in the geomean (x2 1/4 also leads on s2) | YES: drafted, run locally |
| 6 | branchloop | x2 8994, 1.080 | p8 2/4: 8739 vs 9017 on s2,4 | s1 p8 REBUILD-FAILED (r30 task 1: 50757cbd, not d4dd029b). s3 p8: no spec possible (pred8_v29 task 3's auto/ is lost) | ~1.047 (partial means) | NO: s1's spec is pinned since f3eef7a4bb and could be re-run, but s3 has no spec, so p8 stays partial without a new s3 p8 route |
| 7 | ipow | x2 3336, 0.214 | p8 1/4: 3181 vs 3352 on s4 | s3 p8 PNR FAILED (pred8c128 task 15) | would be ~0.203 | **IMPOSSIBLE:** p8 can never be complete |
| 8 | horner | x4 7262 (3 seeds), 0.232 | x8 2/3: 6989 vs 7397 on s2,4 | s3 x8 (and s1 x8, which also brings s1 into the seed set): specs made (u8b_v30 local part, BUILD 5582a3614d). At e980ecf1d0, s3's sizer round 1 matched the build's sizes (up/down/added/removed/elements 18/255/52/271/701; short 56 vs 55). The local rebuild was stopped in round 2: about 100 more minutes on 3 shared CPUs. Tasks 3/4 in **shipref mode** | partial means 0.219; build figure 0.225 (s2-4) / 0.227 (s1-4). Headline about -0.001 | DRAFTED (shipref mode), not run locally |
| 9 | iterative_sqrt | x2 6445, 0.330 | x4 2/4: 6483 vs 6532 on s1,3 | s2 / s4 x4: specs made (x4all_a/82, /84 u4, BUILD 6ae9ecda73). s2 rebuilt at its BUILD (rounds 1-5 = the build's) and its ship-only reference was made (PASS 12/12, vvp SAME). Then **kwin_ship_cpl task 5, run locally: SHIP-FAILED at SLOW_MAX** (FAIL 0/12, batch 0 HANG, odata x; meas PASS 12/12). A re-run at SLOW_MAX on shipref's own bits (same fasm 1828c4c9) hung again in batch 0 (generator: hang=1 at 1.2 ms). Its forced vvp shadow was stopped after 33 min with no output (it must simulate the whole 1.2 ms batch), so vvp's view of the hang is NOT shown. | **x4 can never be complete as shipped: x2 stays at 0.330** (the build figure had predicted x2 stays; the partial means had 0.327) | **IMPOSSIBLE as shipped.** Task 5 stays in the draft to record the failure; s4 is not tasked |

Checked, nothing to do:
- countloop: x8 is complete (4/4).
- fibcall: u4 only, 4/4; ours has no partial form. Its x8 exists only as fofall_a8's A/B arms (flow v32, npnr_a21), which are
  not shipped routes.
- varshift: x8 became complete when kwin_ship_x8 task 16 landed (s1, 5078.9 ns). Not duplicated.
- iterative_sqrt x8: only s2 was ever shipped, and its rebuild was refused (kwin_ship_x8 task 7: sdf 2aa9ec92, not
  17bf97cb). It is re-run as kwin_ship_x8r task 1, but x8 stays 1/4 whatever it gives, so it is not a partial lead.
- fold64: not a partial lead. Ours' only form, x4, is on 2 seeds. s2 x4 is SHIP-FAILED at SLOW_MAX; s4 x4 is
  REBUILD-FAILED.
- collatz64, iterative_division, sqrtsub, while_loop_3, share_test_2: their seeds were lost to r30 REBUILD-FAILED. The specs
  are pinned since f3eef7a4bb, so a re-run is possible, but they are not partial-lead cases.

## The draft request: research/data/kwin/requests_NOT_FILED/kwin_ship_cpl.sh (mkreq_cpl.py)

Each task is one line of research/data/kwin/routes_cpl.tsv, run by kw_body.sh, i.e. kw_task.sh v3 as in kwin_ship_cmp:
- the route is rebuilt and its SDF checked;
- ship's bits are checked: fasm = the reference's rungmd5 ship;
- the generator's meas run is compared with the reference's vvp-checked run (gs=SAME);
- the SLOW_MAX run is made;
- the controls run (route_ctl.sh, from 22c1cfb598);
- area.tsv is written.

There are two kinds of task:
- **local reference** (ref column = cpl/ref/NAME.ref): mkref.py of cpl/shipref/NAME, i.e. this helper's cpl/shipref.sh run.
  That run is the rebuild, ship's bits, and ONE meas judge of ship with GENSIM_SHADOW=force, in which the generator and vvp
  run the same image and must match byte for byte. Tasks 1, 2 and 5 are of this kind: lfsrfind s1 x4, edn_fir s2 u4 and iterative_sqrt s2 x4.
- **shipref mode** (ref column `shipref`): the task runs cpl/shipref.sh itself, packs it with mkref.py, and times the route
  only if the status is SHIP with a complete ship_m0. Otherwise it ends `status=NO-CHECK reason=shipref-<status>`. The
  shipref files are kept in OUT/shipref/, and the reference can be committed from them. Tasks 3-4 are of this kind: horner s3 / s1 x8, the routes whose rebuild
  takes hours on 3 shared CPUs.
- Neither kind is an edge search: they cover ship only (PROGRAM 4.1).

Controls:
- NEG1 (task 6): lfsrfind s1 x4 with its reference plus one ship trim (BD_SZ_BRIDGE_I_UDUT_UANDI0=1, where the route has 5). It must
  end NO-CHECK with no run.
- NEG2 (task 7): shipref mode on a copy of the lfsrfind s1 spec with SDF=5da96555 (every bit of a2569aaa flipped). It must end
  NO-CHECK with reason=shipref-REBUILD-FAILED. kw_task.sh's own rebuild check would also give NO-CHECK, so only that
  reason counts as a pass. It costs one full lfsrfind rebuild.

Time limit: time=330 (array <= 240). Derivation:
- 3 x a horner x8 kw task (kwin_ship_x8 task 5: 5660 s), plus one vvp-shadowed ship judge (horner s3's build gls-sim: 602 s),
  gives 313 min;
- plus 15 min for the controls (coordinator: 90-230 s CPU, up to ~950 s wall) gives 328 min.

mem: 32G, because x8 INPLACE sizers OOM silently at 16G.

Local checks (all in /tmp, CPUs 19-21, npnr_a18 8eb763d9512916cd). They are listed in the request's LOCAL CHECK header and
kept in keep/evidence/starttests/:
- task 1, at 3ee5ec8232 with the controls: OK, kwin_smax 11089085 ps, gs SAME, ctl ok/ok, area.tsv; then again from the request
  file: the same line;
- shipref mode on lfsrfind: its reference is byte-identical to the local one below the header, then the same OK line;
- task 2, edn_fir, at 258fcc03cd: OK, kwin_smax 1009584228 ps, ctl ok/ok;
- task 5, iterative_sqrt s2 x4: SHIP-FAILED at SLOW_MAX (see the table above);
- NEG1 (task 6): NO-CHECK on the fasm check (6db3fda0 vs d6778d51), no run;
- NEG2 (task 7): a fresh rebuild at BUILD 6ae9ecda73 gives "sdf a2569aaa, not 5da96555", so NO-CHECK
  reason=shipref-REBUILD-FAILED and no reference is made (715 s). This also shows lfsrfind s1 x4 rebuilds fresh at its BUILD.

## The second draft: research/data/kwin/requests_NOT_FILED/kwin_ship_x8r.sh (mkreq_x8r.py; asked by the coordinator 11:04Z)

This re-runs kwin_ship_x8's NO-CHECK tasks: routes 7, 9, 10, 15 and 20 (iterative_sqrt s2, quadrec s2, quadrec s3,
twoloops s4, xorshift s1 x8), plus its NEG, route 24, as the last task. kwin_ship_x8 refused these rebuilds before the
BUILD= / PIN= pins landed (f3eef7a4bb). The routes' specs now name their build commits: 5582a3614d, f965175e8f and fd16ae50ad.

- Body: kw_body.sh with routes_x8.tsv and ROWS="7,9,10,15,20,24". That is kwin_ship_x8.sh's body, plus AREA (with the fix
  above) and kw_task.sh's controls.
- Time: time=720, the farm's cap, as kwin_ship_x8. 3x the history is above it: iterative_sqrt s2's refused rebuild alone
  took 9768 s, and gensuite_b rebuilt it in 223 min. So the +15 min for the controls cannot be added beyond the cap.
- Table: mk_kernel_table.sh (in this patch) merges a kwin_ship_Qr rerun as it merges r30 for kwin_ship. Its result replaces
  kwin_ship_x8's for that route, and its area rows are collected.
- NEG (task 6): xorshift s2 negtrims, as kwin_ship_x8's task 24. Its spec has no pin. It rebuilds through the routed-file
  cache entry o_xorshift_s2_8d099b80_..._c91dd6f7, so a NO-CHECK whose reason is REBUILD-FAILED would void it.
- PREDICTION: research/data/kwin/x8r/PREDICTION.txt, stamped 11:05:48Z, before the start-test. Its contents:
  - each rebuild matches with p ~0.85;
  - OK on all five, with controls ok;
  - kwin_smax: isqrt s2 ~5990, quadrec s2 / s3 ~4230 / ~4270, twoloops s4 ~5305, xorshift s1 ~8240 ns;
  - NEG: NO-CHECK by the fasm check.
- Start-test: task 5 (xorshift s1, the cheapest rebuild: 865 s on the farm), at 258fcc03cd + this patch. Result:
  the rebuild gave "OK -- sdf c3733279" at 11:25Z. The task then ended OK at 11:56:50Z: kwin_smax_ps=8333032 (predicted
  ~8240), gs=ROWS-VVP (vvp shadow SAME, the verdict and lat equal to the reference's row), ctl ok/ok, area.tsv, wall 3013 s.

## What this does NOT show

- No farm run. Each task was run locally only once, except task 1, which ran twice with the same result.
  - kwin_ship_cpl, all on a loaded node: tasks 1, 2 and 5, both NEGs, and shipref mode, run only on lfsrfind with a
    cache hit.
  - Shipref mode was NOT run on an x8 route. Horner s3 / s1 x8 (tasks 3 / 4) have no local result.
  - kwin_ship_x8r: only task 5 (xorshift s1, OK). Tasks 1-4 and its NEG were not run here.
- Nothing at the FAST corner. The kw path judges meas and SLOW_MAX only, as every kwin request does.
- The new routes have no static re-judge (rj_task.sh). Under 3ee5ec8232's table rule a pick seed without one makes the
  kernel PROVISIONAL, or NOT-CLEAN for a memory kernel. edn_fir is a memory kernel, so edn_fir would enter NOT-CLEAN until
  re-judged.
- The rj waves' routes come from mkroutes_rj.py, which reads routes_kw/x8/cmp only. Adding ("cpl", "routes_cpl.tsv") there
  would renumber rj_ship_a, because memory kernels sort first. So it is NOT in this patch; do it when the rj waves are next
  regenerated.
- Shipref mode compares the generator with a vvp run of the SAME farm task, not of another machine. Its gs=SAME is
  therefore weaker than the local-reference path's.
- Horner s3 / s1 x8 have no local rebuild proof. Their specs carry BUILD 5582a3614d, which board_rebuild.sh honours since
  f3eef7a4bb. At e980ecf1d0, with no pin, s3's round 1 gave the build's sizes; that is all that is shown.

## Found on the way

- **kw_body.sh's AREA step never ran.** kw_task.sh deletes *.json (KW_KEEP=0) before the body's area.py loop runs.
  kwin_ship_cmp tasks 1-9 have no area.tsv, and ours_area.tsv is header-only. Fixed in the patch: KW_KEEP=1, then
  kw_task.sh's own cleanup after AREA. The task 1 start-test now writes area.tsv (lfsrfind s1 x4: 5570 LUT, 198 delay-line
  LUTs).
- **Table quirk (not fixed, load-bearing):** a finished request's non-OK route is still listed "waiting <request>". Examples:
  quadrec s2/s3 x8, twoloops s1/s4 x8 and xorshift s1 x8 (kwin_ship_x8), and branchloop s1 p8 (r30). This keeps xorshift
  "WAITING" rather than "NO-REQUEST".
- At 3ee5ec8232 + this patch the Complements list prints each '-' line's reason, as "(not tasked: ...)".

## How to file (the main session files; nothing was filed here)

1. Apply keep/complete.patch on claude/research. `git apply --check` passes at 258fcc03cd and at 5d295773a7, and the
   task path (kwin, ctl, board_rebuild, gs, margin, cells/gls) did not change between them. Then commit.
2. File research/data/kwin/requests_NOT_FILED/kwin_ship_cpl.sh: 7 tasks, cores=2, mem=32G, time=330.
3. File kwin_ship_x8r.sh: 6 tasks, time=720.

Both headers carry the PREDICTION (stamped before any start-test) and the LOCAL CHECK. Each body is byte-identical to the
copy that was start-tested.

The routed-file cache ($SHARED/rcache) already holds these entries, filled by the local rebuilds here:
- lfsrfind s1 (a2569aaa);
- edn_fir s2 (e6e2804c);
- iterative_sqrt s2 x4 (ec3e79c2);
- xorshift s1 x8 (c3733279).

Every spec in both drafts names BUILD= / PIN=, except the x8 NEG's, which has a cache entry.

Afterwards, mk_kernel_table.sh reads kwin_ship_cpl, and merges kwin_ship_x8r over kwin_ship_x8 route by route.
