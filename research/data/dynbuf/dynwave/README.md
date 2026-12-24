# dynwave: the v34.1b re-judge wave for Dynamatic's routed rows (DRAFTED, NOT FILED)

Helper dynwave of cluster-research-34200543-1, 2026-12-23 (CPUs 22-24). Every number comes from the farm results on
origin/claude/cluster (status.txt / result.txt of the dynbuf_* requests, read 18:4xZ) or from the start-tests in
starttests/. Every route used **npnr_a21 e5015ac1c00ecc25**: cells/verify/toolchain.sh with BD_NPNR_REQUIRE=a21 gave rc 0
(toolchain_a21.txt), and every body runs it again. The predictions in PREDICTION.txt were each stamped before the run they
predict.

## 0. Found on the way: two v34.1b landing items (sent to main and land341b)
1. **carrydi's DI patch breaks the dynsta runtime xray_delay.patch.** carrydi's patch adds `sdf_insts.add(_in)` to
   xray_delay.py, and that shifts hunk 4 of research/data/static/patches/dynsta/xray_delay.patch. Every Dynamatic body then
   stops at the patch loop: start-tests S2c / S5c gave `FLOW-FAILED reason=patch-xray_delay.patch-neither-applies-nor-is-present`.
   - Fix: recut/dynwave_dynsta_xray_delay_recut.patch (md5 5de84b91). Its +/- lines are byte-identical to the old runtime
     patch; only the context changes.
   - It lands as ONE part with carrydi's DI patch. land341b has stacked it and sees 9/9 runtime patches applied.
   - New dynsta set md5 (C): **902edb1d502b**. It was 15be91e1b0da with the clock band alone, and 79eab0fba0d5 at HEAD.
   - It reproduces S2 field for field (S2r), and turns f20c 489 into OK at the DI P (S5r).
2. **The patch loop depends on locale** (dynfair's finding). Under en_US collation the glob orders dyn_sta_check.patch
   before dyn_sta.patch, which changes the apply order and the PMD5 stamp.
   - Fix: lcall/dynwave_route_body_lc_all.patch (md5 1621045b). It adds `export LC_ALL=C` to mkreq.py's template
     research/tools/dynbuf/req/route_body.sh and adds a new test, research/tools/dynbuf/req/test_body_locale.sh.
   - NEG, HEAD template: C 79eab0fba0d5 vs en_US 9e26854121ec. On the v34.1b stack: 902edb1d502b vs 759b9957b020. TEST FAIL.
   - Fixed template: the same md5 under both locales, 902edb1d502b on the stack. TEST PASS.
   - The drafts carry the same line. Filed requests are records and are not touched: they ran in C on the farm.

## 1. Minimum work per row: the full body on every row (no subset, no cached-route shortcut)
- **No Dynamatic route is cached anywhere**, so every row needs build38.sh before its STA columns can be recomputed:
  - the farm sends back no SDF / fasm / JSON: dynsta_task.sh deletes them, and the farm returns text only;
  - `$SHARED/rcache` holds 127 entries, all ours (`o_*`);
  - `$SHARED/dyn38` holds only the staged fronts (inputs).
- **The rebuild is deterministic:** S1 and S2 give the farm's fasm_md5 and npsdf_md5, e.g. e5cdc15f2898 / 1b5887ff7860
  for f22c 345.
- **The STA reads an SDF this checkout's patched xray_delay.py wrote, never a cached one** (coordinator's check 1):
  - dynsta_route.sh runs `rm -rf $B`, then build38.sh, then gls38.sh;
  - gls38.sh:41 writes `$B/gls/xray.sdf` with `$R/cells/gls/fid/xray_delay.py`, where R is the task's own checkout;
  - dynsta_cols.sh reads that SDF, plus `xray_rec.sdf`, which dynsta_route.sh:85 writes with the same writer;
  - the hold step runs the patched writer once more and cmp's it against gls38's xray.sdf, and its fields are filled only
    if they are byte-identical. They are filled on every start-test, and its log counts the DI arcs: carry4_di_arcs
    256 / 418 / 136 / 560 / 1740 on 345 / 408 / 489 / 196 / 672, the same as dyntool's counts;
  - the only cache in that path, gensim_cache, lives inside `$B`.
- **P moves on most rows, both ways.** dyntool's census (keep/census/crit.tsv, 1895 dynbuf rows with a period) gives
  these critical-path classes and clock-band moves:
  - FF->FF 1385: clock skew +-23 ps, either sign;
  - FF->DSP 184: -17..-40;
  - FF->RAM 145: +7..+30;
  - RAM->FF 102: -7..-30;
  - RAM->RAM 38, RAM->DSP 22, DSP->DSP 19.

  P = ceil(sta_meas/10)*10 therefore falls on most of the 308 FF->DSP / RAM->FF / RAM->DSP rows and on about half of the
  moving FF->FF rows. Each of those needs a GLS at its new, shorter P. No threshold X can be set, so X = 0.
- **The GLS image itself changes.** The DI arcs replace prims.v's 100 ps placeholder on every used CARRY4 DI pin, and
  READ_FIRST changes the netlist, fasm and DIB window of all 215 WRAP38_PORTB=1 rows.
- **The old controls are weaker than today's, or missing:**
  - the 385 om rows, every factor's baseline, never ran controls: oma / omb at f095e385ee and omc at f1a2454308 predate
    22c1cfb598;
  - the f20 / f22 / alt / ompb waves ran before ctlfix landed (16:40Z).
- **A subset would save little.** The controls take 14 % of the task time (9.7 of 70.5 task-hours over 1522 controlled
  tasks). The whole wave is about 109 task-hours, or about 217 core-hours at 2 cores.
- **Which rows:**
  - required: all 1833 rows of routes_{om,f20,f22,edn22,ompb}. These are what pass 2 and the port-B step read.
  - optional: the 128 alt rows. Pass 2 never collects dynbuf_alt*.
  - kept: the 17 REBUILD-FAILED rows. They fail fast, and refusals stay as rows from the same wave.
- **Superseded at v34.1b** (never collected together with new rows): every old dynbuf_* wave part, f20cr, and the four
  v34.1a arc reruns.
- **The static table's 247 Dynamatic rows** (dyn_routes.tsv, dynsta_a21a/b) are om rows: same (kernel, seed, form, front,
  env), and 244 of them have the same fasm (the other 3 are NO-CHECK). table3 takes them from dynrj341b_1om*.

## 2. The drafts (drafts/, 16 files, nothing filed; generated by tools/mkdrafts.py)
**Body.** It is dynbuf_f22c.sh's executable lines (every dynbuf_* body has the same lines except NAME / RT), with:
- NAME / RT replaced;
- `export LC_ALL=C` added;
- four guards after the patch loop.

**Parts** are the original waves' parts (same rows, same memory). Each part's time is 3 x its projected slowest row,
rounded up to 15 min and capped at 720 (tools/part_times.py, data/part_times.tsv). Every routes row is in exactly one
array: 1961 rows, 0 duplicates.

| request | routes | array | tasks | mem | time | slowest old task (s) |
|---|---|---|---|---|---|---|
| dynrj341b_1oma | om | 1-35 | 35 | 32G | 90 | 774 (om, no ctl; projected 1586) |
| dynrj341b_1omb | om | 36-275 | 240 | 16G | 195 | 305 (proj. 3835 = matrix x2's controlled max) |
| dynrj341b_1omc | om | 276-385 | 110 | 16G | 120 | 253 (proj. 2213) |
| dynrj341b_2f20a | f20 | 1-71 | 71 | 32G | 45 | 640 |
| dynrj341b_2f22a | f22 | 1-29,31-71 | 70 | 32G | 75 | 1228 |
| dynrj341b_2f22x | f22 | 30 | 1 | 32G | 720 | none (still RUNNING after 4 h 26 min at 18:47Z) |
| dynrj341b_3edn22 | edn22 | 1-20 | 20 | 16G | 45 | 834 |
| dynrj341b_3f20b | f20 | 72-311 | 240 | 16G | 90 | 1549 |
| dynrj341b_3f20c | f20 | 312-551 | 240 | 16G | 60 | 1003 |
| dynrj341b_3f20d | f20 | 552-625 | 74 | 16G | 30 | 457 |
| dynrj341b_3f22b | f22 | 72-311 | 240 | 16G | 60 | 1131 |
| dynrj341b_3f22c | f22 | 312-551 | 240 | 16G | 195 | 3835 |
| dynrj341b_3f22d | f22 | 552-719 | 168 | 16G | 120 | 2213 |
| dynrj341b_4ompb | ompb | 1-84 | 84 | 16G | 75 | 1382 |
| dynrj341b_5alta (optional) | alt | 1-4 | 4 | 32G | 30 | 415 |
| dynrj341b_5altb (optional) | alt | 5-128 | 124 | 16G | 15 | 246 |

**om projection.** om rows never ran controls, so their projected time is: om seconds + the GLS image (200 s, or 400 s
on u8) + the slowest ctl wall of the same kernel / form, and at least the slowest controlled row of that kernel / form.
This is generous: S4 / F2 took 2:15 against 71 s in omb.

**Names and the queue.** The farm queues waiting requests by file name, so the digit sets the priority:
1. om (baseline + static table);
2. the u8 parts;
3. the rest of f20 / f22 / edn22;
4. ompb;
5. alt.

`dynrj341b_*` sorts BEFORE `v34*`. If v34flow's refresh is filed at the same moment, this wave takes the 250-task queue
first. Main chooses the order.

## 3. Guards (each NEG-tested: starttests/neg_*)
After the patch loop, in this order:
1. `grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py`
   - NEG: the fix reversed -> `fasm2net-constlut-fix-not-in-checkout`.
2. `grep -q -- "--clock band" research/tools/static/dynsta_cols.sh`
   - NEG: HEAD -> `dynsta-clock-band-not-in-patch-set`.
3. `grep -q "def carry_di_lines" cells/gls/fid/xray_delay.py` (this is in carrydi's 53b88ac2 and in dyntool's a2e9ef93)
   - NEG: clock band + READ_FIRST, no DI -> `carry4-di-arcs-not-in-checkout`.
   - This answers the coordinator's check 2: the body refuses without the DI patch, as ednarc did for fasm2net.
4. `grep -qF '.WRITE_MODE_B(\"READ_FIRST\")' research/tools/dyn38/wrap38.py`
   - NEG: clock band + DI -> `portb-read-first-not-in-checkout`.

Without the re-cut, the patch loop itself refuses (S2c / S5c). AT FILING: re-check token 3 against the landed DI patch.

## 4. Start-tests
**Harness** (tools/st.sh):
- a full fresh worktree at origin/claude/research, with the stack applied by git apply;
- the draft copied into research/cluster/requests;
- build/frontend from cloud/fixtures/frontend;
- TASK / OUT / RUNS set, JOBS=2, a short TMPDIR, taskset 22-24.

**Stacks:**
- S = clock band dd6d3965 + dyntool DI a2e9ef93 + READ_FIRST b716482e;
- R = clock band + carrydi DI 53b88ac2 + READ_FIRST + the re-cut;
- F = R + the LC_ALL patch, launched from an en_US.utf8 shell.

All maxrss <= 1.8 GB, except S3 at 3.8 GB.

| test | row (old farm row) | new | wall | vs prediction |
|---|---|---|---|---|
| S1 (S) P DOWN | f22c 345 iir x2, FF->DSP (OK, sta 6012.4, P 6020) | OK, sta 5972.5, **P 5980 PASS**, 2990 FAIL, flip ok, so_slow 10838.0, fasm/npsdf = farm | 1:33 | MATCH |
| S2 (S) P UP + DI | f20c 408 loop_path x2 (OK, sta 7055.5, P 7060, so_slow 13777.0) | OK, sta 7127.8, **P 7130 PASS**, 3560 FAIL, so_slow 13936.0, fasm = farm | 1:40 | MATCH: = dyntool's row in every field but tree |
| S3 (S) READ_FIRST | f22d 672 video_filter x2 port B (CONTROL-FAILED, sta 7366.3) | **OK**, sta 7366.3, P 7370 PASS, 3680 FAIL, flip ok, fasm fcee717ef0c5 (= dyntool's RF fasm), 0 DIB hold violations at P | 9:19 | MATCH (1) |
| S4 (S) om + ctl + RF | om 196 image_resize x2 s1 port B (OK, 6541.7, no ctl) | OK, sta 6541.7, P 6550 PASS, 3270 FAIL, flip ok, fasm 69459815b9af (RF bits) | 2:15 | MATCH |
| S2c / S5c (carrydi, no re-cut) | f20c 408 / 489 | FLOW-FAILED at the patch loop (xray_delay.patch) | <1 min | finding 0.1 |
| S2r (R) | f20c 408 | = S2 in every field but tree / patches (902edb1d502b) | 1:21 | MATCH |
| S5r (R) DI gap row | f20c 489 single_loop x2 (CONTROL-FAILED at P 6610) | **OK**, sta 6914.2, P 6920 PASS, 3460 FAIL, so_slow 12710.0 (+631), fasm 244cf9db0529 = dyntool's st_a489di | 2:55 | MATCH |
| F1 (F) | f22c 345 | = S1 in every field but tree / patches (902edb1d502b, the C stamp under an en_US caller) | 1:39 | MATCH |
| F2 (F) | om 196 | = S4 in every field but tree / patches (902edb1d502b) | 2:18 | MATCH |
| NEG x4 | f22c 345 | the four FLOW-FAILED lines of section 3, each in < 1 s | | MATCH |

(1) S3 at P shows 8 RAMB18 ADDR setup / hold lines in the first ns of the run (4539-4865 ps). They are the same 8 lines
as in dyntool's b672rf run, and the verdict is PASS (right=1).

Heads moved during the tests (d74c5485da -> 4d5be3ad8b; journal commits only); result lines carry tree=.

## 5. PREDICTION per request (PREDICTION.txt, entry W and below; written before any farm result)
**Old outcome per part** (data/old_classes.tsv):

| part | rows | port B | OK (ctl) | OK no ctl | CF passed P/2 | CF at P | CF tool | NC lost arc | NC rebuild | no result |
|---|---|---|---|---|---|---|---|---|---|---|
| 1oma | 35 | 0 | 0 | 34 | 0 | 0 | 0 | 1 | 0 | 0 |
| 1omb | 240 | 5 | 0 | 233 | 0 | 0 | 0 | 2 | 5 | 0 |
| 1omc | 110 | 0 | 0 | 108 | 0 | 0 | 0 | 2 | 0 | 0 |
| 2f20a | 71 | 0 | 39 | 0 | 23 | 0 | 0 | 9 | 0 | 0 |
| 2f22a+x | 71 | 0 | 60 | 0 | 4 | 0 | 1 | 4 | 1 | 1 |
| 3edn22 | 20 | 0 | 16 | 0 | 0 | 2 | 0 | 1 | 0 | 1 |
| 3f20b | 240 | 0 | 204 | 0 | 18 | 3 | 0 | 5 | 8 | 2 |
| 3f20c | 240 | 26 | 208 | 0 | 30 | 1 | 0 | 1 | 0 | 0 |
| 3f20d | 74 | 15 | 63 | 0 | 5 | 2 | 0 | 4 | 0 | 0 |
| 3f22b | 240 | 0 | 220 | 0 | 5 | 2 | 6 | 4 | 3 | 0 |
| 3f22c | 240 | 26 | 222 | 0 | 8 | 5 | 1 | 4 | 0 | 0 |
| 3f22d | 168 | 36 | 155 | 0 | 3 | 4 | 0 | 6 | 0 | 0 |
| 4ompb | 84 | 84 | 84 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5alta / 5altb | 4 / 124 | 0 / 23 | 4 / 118 | 0 | 0 / 6 | 0 | 0 | 0 | 0 | 0 |
| ALL | 1961 | 215 | 1393 | 375 | 102 | 19 | 8 | 43 | 17 | 4 |

**How many P values move (W1, W2):**
- **GLS-check P** moves on ~1200 rows (range 900-1650) of the ~1895 with a period. It falls on ~600 (350-900) and rises
  on the rest.
- **Sign-off P** (sta_so_slow / sta_so_crpr_u, the pick's figure) moves on ~200 rows (25-600), all upward and only
  through DI. The clock band left it unchanged to 0.1 ps on S1 / S3 / S4 / F1 / F2, and READ_FIRST moved it on 0 of 2
  port-B rows. Measured rises: 408 +159 ps, 489 +631 ps.

**Status per class:**
- P1: old OK rows stay OK (at most 1 % CONTROL-FAILED). A FAIL at a new, lower P is a counterexample to the clock-band
  column.
- P2: the 102 "passed at P/2" rows stay CONTROL-FAILED (>= 95).
- P3: the 19 "flip FAILED at P" rows (groups A / B, 489) become OK (>= 16).
- P4: lost-arc rows: 0 lost arcs. REBUILD-FAILED rows stay as they are. The 8 tool errors: no prediction.
- P5: om rows run controls for the first time. 10-45 of the 385 come back CONTROL-FAILED on P/2 (expected 26, from the
  same kernel / form's MILP rate: iterative_sqrt u8 / x4, twoloops u8, xorshift u8 ...). Under the 0.5x default those om
  seeds leave the baseline.
- P6: fasm_md5 = the old row's on every non-port-B row, and differs on the 215 port-B rows.
- P7: sign-off P as in W2.
- P8: sta_meas is never more than ~47 ps (RAM->DSP) below the old value.
- W3: 0 rows refused by carrydi's fail-closed DI writer (0 of the 4 rows run with it).

**Decision rule:** if P1, P3 and P6 hold, the new columns replace the old ones. A P1 or P6 miss stops pass 2 for that
part until it is explained.

## 6. Collect / pick (README_all pass 2): old rows never mix with new ones
- **From 2026-12-24 (main's decision, config C) pass 2 is `research/tools/dynbuf/pass2.py research/data/dynbuf`, not
  the glob list below.** It takes every results dir whose request routes a research/data/dynbuf routes file and whose
  results carry this tree's dynsta set, so the alt wave (dynrj341b_5alt*) joins pass 1 like f20 / f22: PROGRAM 4.2 says
  "each side takes its best per kernel by its own static time", and an alt placement is a routed placement of ours like
  any rep (loop_path's port-B twin of an alt was already a candidate). Old tool sets stay out by their patches= value,
  declared reruns (header "# NAME: RERUN") go through supersede.py, and pick.py now lists an unrouted alt as missing.
  Test: research/tools/dynbuf/test_pass2.sh; its `old` mode (the lines below + c512a2063bf's pick.py) FAILS it.
- **Until c512a2063bf, pass 2 collected ONLY these new requests (no alt):**

      collect_cols.py results/dynrj341b_1om* results/dynrj341b_2f2?? results/dynrj341b_3* --refused refused_p1.tsv > cols_p1.tsv

  (helper dyncol, 2026-12-24: this line read `results/dynrj341b_1om?`, which matches only dynrj341b_1oma: the om parts were
  split to <= 80 tasks at filing (1omb1-3, 1omc1-2), so it dropped 350 of the 385 om rows. `1om*` matches every om part
  and dynrj341b_1om_r1; the other reruns (dynrj341b_2f20_r1, _2f22_r1, _2f20t_r1, _2f22t_r1) are named beside them.)
      collect_cols.py results/dynrj341b_4ompb --refused refused_pb.tsv > cols_pb.tsv

  No results/dynbuf_* directory goes into these commands.
- **Why the two cannot be mixed:**
  - collect_cols.py's line has no request, row, tree or patch-set field;
  - the cols.tsv header is the same before and after the clock band;
  - `sorted(set(out))` drops only byte-identical lines.

  An old and a new line of the same route therefore both survive, and pick.py sees two OK figures. Its
  "refused-superseded" logic covers a refused row plus an OK rerun, not two OK rows.
- **No replace step is needed for this wave**, because each routes row is in exactly one request.
  - A row without result.txt (launch failure or TIMEOUT) gives no line, so its rerun under a new name adds one line.
  - Only a rerun of a row that HAS a result.txt needs table3's replace step. Its key is (routes file, row), the rerun
    wins, and an old row never fills a missing new row.
- **tools/wave_check.py runs before pass 2.** It checks:
  1. every routes row is in exactly one request, and it lists the rows with no result;
  2. there is one patches= value (expected 902edb1d502b), and it lists the tree= values;
  3. fasm_md5 equals the old row's on every non-port-B row (`--old dynbuf_oma,...`).

  It can fail: on the OLD f20 parts + f20cr it FAILS, with 2 duplicate rows (457 / 458) and two patch sets
  (b52ce8af1757 x621, 79eab0fba0d5 x2). So today's pass 2 would already mix two tool sets.
- **Parts take the head at submission.** A landing in cells/gls, research/tools/{static,dyn38,ctl,suite/dyn_sta.py} or
  research/data/static/patches/dynsta while parts are waiting splits the wave; check (2) shows it.
- The pick wave (seeds 2-5) needs the same guards; mkreq.py's template gets LC_ALL from the patch in section 0.

## 7. What this does not show
- No farm result of the wave exists yet. The PREDICTION rests on 8 start-tested rows, dyntool's ~20 rebuilt rows and the
  old farm rows. The DI share (~200) is dyntool's sample estimate. The FF->FF part of W1 rests on 4 measured rows.
- carrydi's DI patch is its staged 53b88ac2. If it changes before landing, the re-cut must be re-checked
  (`git apply --check` after it).
- The guards check dyntool's clock band / READ_FIRST and the DI token. racehole's parts (our rule) are not checked.
- f22 row 30's run time is unknown, and 720 is a cap. The om projection is an upper model.
- Hold columns are unchanged on S1 / S2 / S4 / F1 / F2 (= the farm's). 672 improves from -275 to -33 ps (READ_FIRST).
  This is not shown wave-wide.
