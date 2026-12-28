# dynbuf_all -- Dynamatic's best clock on every kernel (PROGRAM 4.2 "Its best clock", section 5 item 3)

Helper dynbuf2 of cluster-research-34200543-1, 2026-12-23. Extends README.md's 5-kernel sample to every headline
(37 + digitsum) and validation kernel that has a Dynamatic front, in every form the static table routes it: 77
kernel/fronts of 54 kernels (scope_all.tsv; validation kernels without a front: test_constant_array, matvec, complexdiv,
external_integration have no fixture/front; modul64's on-merges dynamatic-opt fails at the unit-impl attribute).
NOTHING IS ROUTED YET. Numbers here are model numbers (estimator cycles, buffer counts), not speed.

## Flow
1. LOCAL (done 2026-12-23): per kernel/front, mkfreq.py on the staged front's vectors -> $SHARED/dyn38/milp_in/<kf>/
   freq_vec.csv; front_milp.sh on-merges = the staged front's hw.mlir byte for byte (77 of 77; 3 needed the fixture the
   front was made from, recovered from git by fixhist.sh and staged in milp_in/fixhist: countnegative / xbingcd
   front_val from d08b5b9517, share_test_2 front from 07f2ae7bea); fpga20 at CP 3 on all 77 (73 ok, 4 infeasible:
   expint front_val, varshift x2 / u4 / u8; CBC time limit on 43). These 154 arms are packed in
   $SHARED/dyn38/milp_out/<kf>/{om,fpga20_3}.tar.gz and REUSED by the sweep (not rerun).
2. dynbuf_milp (farm, 154 tasks; research/cluster/requests/dynbuf_milp.sh, rows milp_tasks.tsv from
   mk_milp_tasks.py): fpga20 and fpl22 at CP 2 2.5 3 4 5 6 8 16 32 64 100 (no automatic extension), one task per
   (kernel/front, algorithm); each arm -> $SHARED/dyn38/milp_out/<kf>/<algo>_<cp>.tar.gz + $OUT/<arm>.line.
   Dynamatic for the farm: $SHARED/dynbuf_tc/{bin/dynamatic-opt (CBC build), dyn/ (cluster binary copy + data/),
   lib/libclang.so.18git, cbc/bin/cbc}; RUNPATH $ORIGIN/../lib resolves with an empty environment; memsum on-merges and
   fpga20 CP 3 with the copy = the local arms byte for byte.
3. dynbuf_om* (farm, 385 tasks): on-merges seeds 1-5 of every kernel/front (independent of 2).
4. After dynbuf_milp: stage + route waves (helper dynbuf2, or by hand):
       . ./env.sh-like: R=<worktree> SHARED=...
       python3 research/tools/dynbuf/stage2.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out \
           $SHARED/dyn38/front_milp research/data/dynbuf
       python3 research/tools/dynbuf/summarize.py research/data/dynbuf
       for w in f20 f22 alt; do python3 research/tools/dynbuf/mkreq.py $w research/data/dynbuf/scope_all.tsv \
           research/data/dynbuf/placements.tsv research/data/dynbuf research/cluster/requests; done
   stage2.py stages every distinct placement (hw.mlir md5; a placement equal to on-merges is not staged) as
   $SHARED/dyn38/front_milp/<front>__<arm>/K, writes arms_all.tsv (every arm, ok / infeasible / failed with reason; NOT arms.tsv, the 5-kernel sample's, which kernel_table.py reads),
   placements.tsv (model-kind group = algorithm, cycles, census; rep = its smallest-CP member, alt = the rest),
   refused.tsv, front_milp_manifest.sha256; mkreq.py writes routes_<wave>.tsv, the request files and
   fronts_manifest.sha256 (MILP lines + the on-merges fronts' committed lines). mkreq.py needs
   research/data/dynbuf/header_vars.txt (STHEAD STRESULT STTIME STRSS MANDATE: one start-test of the wave, the date
   of the sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38) and stops on any unfilled placeholder.
   Waves: f20 / f22 = seed 1 of every rep (GLS sample per kernel: its placement with the most FIFO_BREAK_NONE
   buffers, PASS at P / FAIL at P/2); alt (optional) = seed 1 of every alt.
   Late arms (helper dynbuf4, 2026-12-23): after a wave is filed, its routes file and requests are never regenerated
   (parts still in the queue check out the head). Arms that arrive later (edn_fir's 20 fpl22 arms, dynbuf_milp_edn) are
   staged by the same stage2.py run (it only adds dirs; refuses to rewrite one), then
       python3 research/tools/dynbuf/mkreq.py f22+edn22 research/data/dynbuf/scope_all.tsv \
           research/data/dynbuf/placements.tsv research/data/dynbuf research/cluster/requests
   writes the rows wave f22 has now that the filed routes_f22.tsv lacks (routes_edn22.tsv, request dynbuf_edn22,
   tables tag dynbuf_f22:...; header req/header_supp.txt, header_vars_edn22.txt, part_times.tsv line dynbuf_edn22),
   and only after checking that every filed row is still a row of the wave, column for column.
5. Pass 2 (from 2026-12-24, v34.1b, config C: main's decision after helper dyncol's sensitivity):
       python3 research/tools/dynbuf/pass2.py research/data/dynbuf
   chooses the results dirs by rule, not by glob: every dir whose request routes a research/data/dynbuf routes file and
   whose result.txt lines carry this tree's dynsta set (patches=), alt wave included -- PROGRAM 4.2 "each side takes
   its best per kernel by its own static time", and an alt is a routed placement of ours like a rep; stage by the
   routes name (pick* -> p2, *pb / pb* -> pb, the rest -> p1); declared reruns ("# NAME: RERUN" header) through
   supersede.py; collect_cols.py with the set's collect_cols.patch -> cols_p1 / cols_pb (/ cols_p2) + refused_*;
   stage p2's held-out seeds of a PORT-B pick (picks.txt line ending 'portb', routed with WRAP38_PORTB=1 added) ->
   cols_p2_pb / refused_p2_pb, told by each pick-wave row's routes env against its placement's p1 env (port B already
   forced on the placement's own wave by the RTL scan stays in cols_p2; pass2.py's docstring "wrapper"; helper dynedge
   2026-12-24: heldout/README.md's hand split, made a rule). The held-out table:
       python3 research/tools/dynbuf/pick.py table PLC research/data/dynbuf/cols_p1.tsv research/data/dynbuf/cols_p2.tsv \
           --refused research/data/dynbuf/refused_p1.tsv --refused research/data/dynbuf/refused_p2.tsv --arms ARMS \
           --portb-cols research/data/dynbuf/cols_pb.tsv --portb-cols research/data/dynbuf/cols_p2_pb.tsv \
           --portb-refused research/data/dynbuf/refused_pb.tsv --portb-refused research/data/dynbuf/refused_p2_pb.tsv \
           > research/data/dynbuf/table_all.tsv      # PLC / ARMS: dyncol/README.md round 2 (scope_all + rolled joined)
   pick.py then lists an unrouted alt as missing like a rep. Test: research/tools/dynbuf/test_pass2.sh (`old` and
   `before` modes FAIL). The commands below are the pre-v34.1b record (v34.1a and before):
       python3 research/tools/static/collect_cols.py results/dynbuf_om? results/dynbuf_f20? results/dynbuf_f22? \
           results/dynbuf_edn22 results/dynbuf_f20cr --refused research/data/dynbuf/refused_p1.tsv > research/data/dynbuf/cols_p1.tsv
   (dynbuf_f20cr re-runs f20c's tasks 457 / 458, which died at launch with no result.txt: their f20c dirs count only
   as "without result.txt". The dynbuf_f20? glob does not match it, so it is named.)
   **Reruns filed 2026-12-23 at c100d8aad5 (v34.1a): dynbuf_f20arc / dynbuf_f22arc / dynbuf_omarc / dynbuf_ednarc** re-judge
   the lost-arc NO-CHECK rows with the fasm2net const-LUT fix. Name them in pass 2 (no glob matches them). collect_cols.py
   does NOT deduplicate, so each rerun row must REPLACE the original wave's row of the same routes file and row before
   pick.py: research/tools/dynbuf/supersede.py (helper table3) prints one task dir per (routes file, row) by ONE stated
   rule (audit T274 C1-11): the waves are originals and may not share a row (a duplicate, identical or not, exits 1); a
   results dir declared with --rerun NAME replaces the row's dir when its task has a result.txt (a rerun without one
   replaces nothing); reruns apply in the order of the --rerun options (the order filed: f20cr, the *arc reruns, later
   f20clk / f22clk); an undeclared rerun, a --rerun naming no given dir, or a result naming another route than its row
   (routes file = the request's RT= line) exits 1. collect_cols.py reads the printed dirs:
       python3 research/tools/static/collect_cols.py $(python3 research/tools/dynbuf/supersede.py --log research/data/dynbuf/supersede_p1.log \
           results/dynbuf_om? results/dynbuf_f20? results/dynbuf_f22? results/dynbuf_edn22 results/dynbuf_f20cr \
           results/dynbuf_f20arc results/dynbuf_f22arc results/dynbuf_omarc results/dynbuf_ednarc \
           --rerun dynbuf_f20cr --rerun dynbuf_f20arc --rerun dynbuf_f22arc --rerun dynbuf_omarc --rerun dynbuf_ednarc) \
           --refused research/data/dynbuf/refused_p1.tsv > research/data/dynbuf/cols_p1.tsv
   (test: research/tools/dynbuf/test_supersede.sh: 6 NEGs incl. the undeclared rerun and two originals sharing a row,
   identical and conflicting; `direct` mode, collect_cols.py straight on every dir, FAILS it. Helper table3's run on
   cluster 7a04470b4b at 19:03Z (date -u), before f20arc 580 / f22arc 23 finished: 1745 rows, 41 replaced (34 NO-CHECK -> OK,
   6 -> CONTROL-FAILED, 1 -> NO-CHECK), 2 filled by f20cr; cols 1562 -> 1596 rows, refusals 183 -> 149. Without the
   --rerun options it exits 1 at edn22 row 8.)
   The same step goes in front of every later collect_cols.py call that takes a wave and its rerun (cols_pb, cols_p2).
       python3 research/tools/dynbuf/pick.py pick research/data/dynbuf/placements.tsv research/data/dynbuf/cols_p1.tsv \
           --refused research/data/dynbuf/refused_p1.tsv --arms research/data/dynbuf/arms_all.tsv \
           --next research/data/dynbuf/next_p1.tsv > research/data/dynbuf/picks.txt 2> research/data/dynbuf/picks_decision.txt
       python3 research/tools/dynbuf/mk_milp_tasks.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out \
           research/data/dynbuf/milp_tasks_next.tsv --cps research/data/dynbuf/next_p1.tsv   # the edge rule's next steps
       python3 research/tools/dynbuf/mkreq.py pick research/data/dynbuf/scope_all.tsv research/data/dynbuf/placements.tsv \
           research/data/dynbuf research/cluster/requests research/data/dynbuf/picks.txt     # dynbuf_pick*: seeds 2-5
       # after dynbuf_pick:
       python3 research/tools/static/collect_cols.py results/dynbuf_pick? --refused research/data/dynbuf/refused_p2.tsv \
           > research/data/dynbuf/cols_p2.tsv
       python3 research/tools/dynbuf/pick.py table research/data/dynbuf/placements.tsv research/data/dynbuf/cols_p1.tsv \
           research/data/dynbuf/cols_p2.tsv --refused research/data/dynbuf/refused_p1.tsv \
           --refused research/data/dynbuf/refused_p2.tsv --arms research/data/dynbuf/arms_all.tsv \
           > research/data/dynbuf/table_all.tsv
   Port B as a candidate (PROGRAM 4.2 "port B for Dynamatic where ours has them"; audit T272 A4-3, replaces the 15:08Z
   global yes / no of ompb_decision.txt): after pass 1,
       python3 research/tools/static/collect_cols.py results/dynbuf_ompb --refused research/data/dynbuf/refused_pb.tsv \
           > research/data/dynbuf/cols_pb.tsv
       python3 research/tools/dynbuf/pick.py pick ... --portb-cols research/data/dynbuf/cols_pb.tsv \
           --portb-refused research/data/dynbuf/refused_pb.tsv --scan research/data/dynbuf/rtl_scan.tsv \
           --portb-next research/data/dynbuf/portb_next.tsv
       python3 research/tools/dynbuf/mkreq.py pb research/data/dynbuf/scope_all.tsv research/data/dynbuf/placements.tsv \
           research/data/dynbuf research/cluster/requests research/data/dynbuf/portb_next.tsv     # dynbuf_pb*
   then collect results/dynbuf_pb? with results/dynbuf_ompb into cols_pb.tsv / refused_pb.tsv and rerun the pick with
   --portb-cols / --portb-refused (every later pick.py call takes them). A store placement's port-B wrapper is the
   candidate '<col>+portb', picked by the same seed-1 rule (a tie goes to on-merges, then to the wave's wrapper); the
   factor's on-merges baseline is the better on-merges wrapper by the same rule (column om_used). portb_next.tsv =
   seed 1 of every default-wrapper store placement within 20 % of its kernel's best seed-1 figure (pick.py
   PORTB_WITHIN; the largest per-seed port-B gain over ompb's 82 pairs was 13.7 %) + the on-merges port-B seed 5.
   A MILP port-B pick's line in picks.txt ends in 'portb' and WAVE pick routes its seeds 2-5 with WRAP38_PORTB=1.
   Refusals stay as rows (PROGRAM 4.2; audit T272 A4-6a): collect_cols.py --refused writes every route it does not use
   (CONTROL-FAILED, NO-CHECK with GLS-FAILED / REBUILD-FAILED, ...) with its status and reason; pick.py requires the file
   and shows each refusal as a table row (row=refused), counts them per kernel (column 'refused'), names a refused
   held-out seed of the reported figure (column 'seeds'), and never picks a refused route.
   Figure = cycles over the suite call set x sta_so_slow; pick on seed 1 over every candidate of every form (tie ->
   on-merges); reported = held-out mean over seeds 2-5; factor = pick / on-merges in the pick's form. Edge rule (audit
   T272 A4-6c; pick.py's docstring): the grid is the CPs TRIED for the pick's kernel/front and algorithm (arms_all.tsv,
   any status), not a list; a pick whose placement's CP span has no tried CP below is flagged "edge: may improve: CP
   <0.75 x>" (2 -> 1.5), none above "edge: may improve: CP <1.5 x>" (100 -> 150), and a neighbour more than 1.5x away
   gets "refine: CP <midpoint>" (the doubling steps 8 -> 100: 12, 24, 48, 82). pick.py --next writes those CPs;
   mk_milp_tasks.py --cps turns them into milp_tasks_next.tsv for a dynbuf_milp-style request (same body, TB =
   that file); then stage2 / mkreq / pick again. stage2.py keeps an already staged placement's name (an arm at a
   smaller CP that reproduces it only extends its arms column: without that, milp_next1's CP 24 of test_memory_12 would
   rename its routed pick fpl22_32 and stage it again; test_stage2_names.sh); the new placements are routed by
       python3 research/tools/dynbuf/mkreq.py new SCOPE PLACEMENTS OUTDIR research/cluster/requests --wave-name NAME
   = seed 1 of every MILP placement, rep or alt, that no default-wrapper routes file of OUTDIR routes at seed 1
   (test_mkreq_new.sh; a store kernel's new placement needs its rtl_scan.tsv row first: rtl_scan.py). An edge closes once its next step was tried (an infeasible 1.5 closes
   it). Decision rule: PREDICTION_all.txt.
   FIXTURES (helper dynedge, 2026-12-24): a MILP arm reads FIXROOT/<k>/comp/handshake_transformed.mlir from the request's
   own checkout, and no input check covered it. Flow v33 (a909b5f2861, 12-23) changed binary_search's, ns_search's,
   prime's and expint's after their fronts were staged: dynbuf_milp_next1 (02396e6dce7) placed binary_search's v33
   circuit (fpga20 CP 12, under front's name) and failed ns_search's CP 12 / 24 (Dynamatic's CFG check); dynbuf_milp_l3600a
   (728b14cd47a) ran expint's 11 arms (milp_out_l3600) on the v33 fixture too. research/tools/dynbuf/fixture_guard.sh K
   FIXROOT FRONT_K WORK says whether the fixture's on-merges circuit is the staged front's hw.mlir byte for byte
   (test_fixture_guard.sh); on next1's 37 tasks as the farm saw them: 35 MATCH, DIFFERS on exactly those two. The 3 next1
   arms are left out of placements.tsv / arms_all.tsv (stage2 ran on a view of milp_out without them) and re-run on the
   fixture the fronts were made from (fixhist/<kf>/, = the sweep's: milp_tasks_next1fx.tsv, dynbuf_milp_next1fx, whose
   body runs the guard; a later MILP request should carry it too). Routes of next1's 33 new placements: routes_next1.tsv
   (dynbuf_next1a/b; part_times.tsv, header_vars_next1.txt).
   Rolled C (PROGRAM 4.2 "including the original rolled C"; audit T272 A4-1b): a second scope with its own files,
   research/data/dynbuf/rolled/ (scope_all.tsv and its waves' files are not touched). scope_rolled.tsv = the rolled-C
   front ($SHARED/dyn38/front/<k>, files = research/data/dynsil/k38/front_manifest.sha256) of the 23 headline kernels
   scope_all.tsv lacks; fixroot = $SHARED/dyn38/milp_in_rolled/fixhist/<k>@front (fixhist.sh's fixture whose on-merges
   hw.mlir = the staged front, 23 / 23) and milp_in_rolled/<k>@front/freq_vec.csv (mkfreq.py), sha256 in
   milp_in_rolled.sha256 (milp_in/ is read-only; stage2.py finds frequencies in any milp_in*/ beside MILP_OUT). The
   on-merges arms are staged in $SHARED/dyn38/milp_out/<k>@front/om.tar.gz. Requests: dynbuf_milp_r (the sweep, TB =
   rolled/milp_tasks_rolled.tsv, body = dynbuf_milp_edn's with the input names changed), dynbuf_omra (on-merges seeds
   1-5) and dynbuf_omrpba (port B, the 6 store kernels); after dynbuf_milp_r:
       python3 research/tools/dynbuf/stage2.py research/data/dynbuf/rolled/scope_rolled.tsv $SHARED/dyn38/milp_out \
           $SHARED/dyn38/front_milp research/data/dynbuf/rolled
       python3 research/tools/dynbuf/mkreq.py f20 research/data/dynbuf/rolled/scope_rolled.tsv \
           research/data/dynbuf/rolled/placements.tsv research/data/dynbuf/rolled research/cluster/requests --wave-name f20r
   (f22 likewise, --wave-name f22r). mkreq.py --wave-name NAME writes OUTDIR/routes_NAME.tsv and dynbuf_NAME<a..>.sh,
   whose body reads OUTDIR's routes file and OUTDIR/fronts_manifest.sha256 (a union: lines already there stay;
   test_rolled_scope.sh). The rolled rows join the pick as candidates of their kernel: collect_cols.py takes the rolled
   waves' result dirs with the others; pick.py takes ONE placements / arms file, so append rolled/placements.tsv and
   rolled/arms_all.tsv (headers dropped) to scope_all's copies first (the pick over the joined files is not tested yet).
   CBC limit sensitivity (audit T272 A4-6d): research/tools/dynbuf/cbc_resolve.py writes the task table of a re-solve at
   CBC 3600 s (dynbuf_milp_l3600a/b: dynbuf_milp_edn's body, MILP_TIMEOUT=3600, output $SHARED/dyn38/milp_out_l3600 so
   the 300 s arms stay). Before the pick: the 5 kernel/fronts with no ok arm solved to optimality + the 10 largest-gap
   arms (milp_tasks_l3600.tsv, 103 arms, worst case 113.7 CPU h); after it: cbc_resolve.py ... --picks <pick.py table>.
   Compare each arm's line.txt (cbc code, cycles_sum, hw md5) with the 300 s arm's; a changed best arm of a picked
   kernel/front is staged and routed as a pick wave.


   PACKED REQUESTS (helper dynpack, 2026-12-24; weekly review 12-24 part 3a): `mkreq.py ... --pack N` (2-16) runs N
   routes rows per farm task, one after the other (req/pack_wrap.sh: the single-row body unchanged in a quoted heredoc, the
   checkout restored before every row, a per-row limit = the row's budget, $OUT/r<row>/ per row, $OUT/pack.txt), cores=1
   (the body is single-threaded: one row alone 1:37.5 at 1 core / 1:35.2 at 2), time = the largest task's sum of its rows'
   budgets (OUTDIR/row_times_<wave>.tsv, else REQ_TIME) + 2. The request carries PACK=N; pass2.py / supersede.py map
   REQDIR/T/r<row>/ to routes row <row> and check it (test_pack.sh, test_pass2.sh's packed p2 wave). Without --pack the
   output is byte-identical to before. First use: the hold3 re-route of the 4.2 picks' held-out routes,
   research/data/dynhold/README.md (WAVE rows, --body hold3).

## Checks (each can fail; files here)
- cbc_check.txt: the CBC dynamatic-opt's on-merges output = the cluster binary's on 174 / 174 fixtures;
  cbc_check_neg.txt: the same comparison on on-merges vs CBC fpga20 (memsum) says DIFF.
- freq_check_all.txt: mkfreq.py = Dynamatic's exp-frequency-profiler on the C main's call: 85 SAME, 0 DIFFERS, 43
  outside the estimator (LSQ / internal arrays) of the 128 fixtures with cf IR; all 54 scope kernels SAME.
  freq_check_neg.txt: mkfreq.py with back-edge counts +1 (chk/neg_tools): 9 SAME (no back edge), 76 DIFFERS.
- om start-test (dynbuf_omb task 251, memsum s1): every column = dyn_cols_a21.tsv's row.
- dynbuf_milp start-test (task 106, memsum fpl22): 11 / 11 arms ok; negative control (one milp_in sha256 changed):
  status=FLOW-FAILED staged-input-differs.

## What this does not show
- No route exists yet: no figure, factor or pick. The MILP's CP is Dynamatic's clocked-circuit model, not our routed
  period; the sweep only generates candidates.
- CBC stopped on its 300 s limit on many arms (43 of 77 at CP 3): those placements are incumbents, not optima (as in
  Dynamatic's own flow). Over all arms: 752 of 1619 ok MILP arms have >= 1 MILP time-limited; the 3600 s re-solve
  (cbc_resolve.py) is a sensitivity on a subset, not a re-run of the sweep.
- Arms are reused across machines (local CP 3, farm the rest); a time-limited MILP's incumbent can depend on CPU speed.
