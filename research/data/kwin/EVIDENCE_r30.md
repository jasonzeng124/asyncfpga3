# kwin_ship_r30: evidence (helper kwin, 2026-12-23; times UTC from date -u)

Toolchain: TC=$SHARED/research_tc/npnr_a18, toolchain.sh ok in every run (nextpnr 8eb763d9512916cd, named in task.txt).
Trees: origin/claude/research 29b26134bc (gendport landed) + r30.patch, uncommitted (wt5); run 3 also at 8c6f564d15 (wt6); run 4 at 2f37ab3f5d (rcache landed) + r30.patch (wt7). Route: kwin_ship_r30 task 3 =
routes_kw.tsv line 8, branchloop s4 p8 (spec research/data/pred8v29/specs/branchloop_s4.spec, reference
ref/branchloop_s4_p8.ref: rows only, "trims ship NONE", rungmd5 ship fasm 288c7753, row ship 0 = PASS 14/14 cycles 991,
lat 5100). Files: evidence/r30/.

## What kwin_ship did (filed at 0d5d53cb3f)
26 of its 211 routes have a rows-only reference with "trims ship NONE"; each came back NO-CHECK in ~2 s with gs
reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them) (results/kwin_ship/21: digitdiv s1). Its PREDICTION ("OK on
every route but share_test_2") was wrong for these 26. On the 185 other routes the reference's "trim ship" lines equal the
spec's TRIMS= file exactly (185/185; 93 of them empty / '-').

## Checks
| check | result | files |
|---|---|---|
| LOCAL CHECK run 1: the draft's body, task 3, farm-like, rebuild included | toolchain ok; board_rebuild OK, sdf a7054015 = spec's; ship trims from the spec's TRIMS (1 line) -> fasm 288c7753 = rungmd5 ship; gs NO-CHECK reason=rows-only-reference(...;rungs:ship=ok;...); meas + forced vvp shadow: SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL); verdict 'PASS 14/14 cycles 991' and lat 5100 = ref row and lat_ship -> status=OK gs=ROWS-VVP kwin=4438031 kwtail=563283/57314; smax PASS 14/14, kwin_smax_ps=8670829 (hash-chosen shadow SAME). 23.5 min wall / 22.7 CPU-min at load ~80 | localcheck_run1_t3/ |
| bug run 1 found | kw.log: "kw_task.sh: line 61: $2: unbound variable": sstamp's bare $2 under set -u dropped the meas sim= / shadow= from the result line. The same call is in kw_task.sh v2's refused-route (FALLBACK) path, so kwin_ship's share_test_2 rows at 0d5d53cb3f lack their meas stamp. Fixed (${2:-}) | localcheck_run1_t3/result.txt |
| LOCAL CHECK run 2: the fixed body, GS_BQ = run 1's rebuild | the same numbers; result line now has sim=gensim@c113d1a9/faithful/29b26134bc shadow=SAME(...IDENTICAL); no kw.log error; verdict_meas.txt and rows_check.txt copied to the result dir. 8.2 min wall | localcheck_run2_t3/ |
| LOCAL CHECK run 3: the same body, full rebuild, at origin/claude/research 8c6f564d15 (HEAD when cut: signoff and genfast landed since 29b26134bc) + r30.patch | rebuild sdf a7054015, fasm 288c7753 again; the same result line but gen=8c6f564d15: status=OK gs=ROWS-VVP kwin=4438031 kwtail=563283/57314, shadow SAME, smax PASS 14/14 8670829; no kw.log error. 28.5 min wall | localcheck_head_t3/ |
| LOCAL CHECK run 4: the same body, full rebuild, at origin/claude/research 2f37ab3f5d (rcache landed: gs_task.sh / board_rebuild.sh changed; r30.patch's gs_task.sh hunk merged by hand there) | rebuild: "rcache: miss o_branchloop_s4_a7054015_00000000_8eb763d9_2473cbdf.rc; filled", sdf a7054015, fasm 288c7753; the same result line, gen=2f37ab3f5d: status=OK gs=ROWS-VVP kwin=4438031 kwtail=563283/57314, shadow SAME, verdict PASS 14/14 cycles 991, lat 5100; smax PASS 14/14 8670829. 24.1 min wall (03:17-03:41Z) | localcheck_rcache_t3/ |
| NEG: the spec's TRIMS = an empty file | gs: "rung ship NO-CHECK: rung ship bits fasm 035163c8, the reference judged 288c7753", reason=rows-only-reference(...;rungs:ship=nocheck;...) -> status=NO-CHECK, no meas, no smax run | neg_wrongtrims/ |
| NEG: the spec's TRIMS = its one line with 3 for 2 | the same: fasm 035163c8 != 288c7753 -> status=NO-CHECK | neg_val3/ |
| NEG: the reference's ship row with cycles 992 for 991 | shadow SAME (generator = vvp), but gs=ROWS-VVP-DIFFERS(verdict(PASS_14/14_cycles_991_VERDICT:_EQUIVALENT!=ref_row:PASS_14/14_cycles_992_VERDICT:_EQUIVALENT)) -> status=NOT-SAME | neg_cyc992/ |
| table_kw.py --rerun on 30 MOCK results (made-up numbers; run outside a git checkout, so kwin_ship's own rows read MISSING) | 30 OK from the rerun in place of kwin_ship's; gs count line ROWS-VVP 26, SAME 4; a rerun result whose route= is not its ROWS entry -> exit 1 "rerun ... task 3 is route 9, not 8" | table_mock/ (MOCK) |
| mkreq_r30.py | 32 tasks (the 26 + share_test_2 s1-s4 + routes 43 / 48, whose kwin_ship tasks FAILED on the farm with no output), time 282 = 3 x route 43 (fold64 s4 x4: 94 min, routes_kw.tsv est_min; collatz64 s1 p8 next: 37 min + vvp 2447 s + trace vvp 64 s + 2 = 81) | requests_NOT_FILED/kwin_ship_r30.sh |

## NOT shown
- Any of the other 25 rows-only routes, and any share_test_2 task at 29b26134bc (a share_test_2 s4 local check was started
  and stopped by hand to keep to 2 cores; gendport reports share_test_2 s2 SAME).
- That the spec's TRIMS gives rungmd5 ship on the other 25: only on branchloop s4 (the request's NO-CHECK says so if not).
- The forced shadow on a long route (not run): bench_gate.sh cuts vvp at max(1800 s, 120 x the generator's run); on
  gensuite_c's history that bound is about 4x the vvp (collatz64 s1: generator run 81 s -> 9720 s against vvp 2447 s;
  s2: 64 s -> 7680 s against 1797 s), so no cut is expected, but it is history, not a run.
- ROWS-VVP is checked against today's vvp of the same bits, not a recorded run: a vvp change since the local edge would
  pass both sides; the row checks (verdict line, cycles, lat = the stored row) are what tie it to the record.
