# T267 dyn_inv notes (helper of the independent auditor) -- running log
- 02:04 UTC start. Inputs: /tmp/bot/w/research (29c8542ff9), /tmp/bot/w/cluster (71cd680747). Scratch /tmp/bot/t267/dyn_inv.
- edge38.sh read at 8acc13adfc (git show in /tmp/bot/repo). sweep38.sh appends a row only when a run finishes.
- Resume paths found: farm wrappers dynedge38_u8bf/u8bfm/u8r/u8rr/u8rs/u8rt/u8ru/u8v/u4bc and val_dyn_s1m/s1r/s2n/s3n/s4n
  (state saved every 5 min to $SHARED, DYN38_RESUME=1 for the body); local runner job_dyn.sh (since bea162c926, 12-18).
- 02:12 search38.py (own reimplementation) + index.py + replay_all.py written. 675 sources indexed (599 farm task dirs incl.
  NO-RESULT starts, 76 local dirs); 573 have an edge38 row + sweep rows and were replayed.
  * 560 / 573 replay EXACTLY (no unrecorded run needed, every recorded row used, EDGE / FIRST_FAIL / runs / awk wall equal);
    553 of them at the recorded J (farm cpus); 7 p8 locals (pred8v29/dyn_local) fit J = 2 (runner not committed).
  * u8bf/10's wall mismatch at first was my bug: edge38.sh's awk '{s+=$13}' splits on blanks; rows with empty fields shift.
  * 13 not exact, all with the "ladder A" line of edge.txt != replayed ladder (eA/fA = final E/FF, 25 ps apart): a resume
    fingerprint. farm u8r/8, u8rr/6, u8rt/9 (+ their 3 copies in unroll8/dyn_farm) and LOCAL: pred8v29 collatz64 s1-s4,
    iterative_division s1 (p8 form, local resumes 12-16/17), unroll8/dyn_local u8_quadrec_s1 (resume=yes(34)), u8b_xorshift_s3.
- 02:13 u8v/8 ran exactly my predicted 17 missing runs of u8r/8 (all PASS, EDGE 23905 kept); u8v/9 ran exactly my 5 for
  u8rt/9 (21245 m2 FAIL -- below FIRST_FAIL, nonmono 1 -> 0; 21645/21650 m1/m2 PASS; EDGE 21620 kept). STA rows equal;
  route.txt differs only in the bit md5 (build date in the .bit header).
- 02:25 match.py: every OK row of the 6 tables matched by full value key except share_test_2 s1-s4 (v30s/v30best/u8ms/
  u8mbest): those 4 Dynamatic rows are local runs at 6becb0d785 (S9 DSP model, cells/gls != 8acc13adfc's), no sweep
  committed (headline38/dynedge38_st2.tsv, README 'Flow v25's row with share_test_2') -> cannot be replayed (UNVERIFIED).
- CONTRADICTION: val_dyn_s1m / s2n / s3n / s4n / s1r requests DO run a resume wrapper (saver every 5 min to
  $SHARED/val_dyn/dynstate/NAME, DYN38_RESUME=1, unpatched 8acc13adfc) -- research's JOURNAL 20:44 and val_dyn_pr's header
  say "without a resume". Landed val_dyn rows: all single start, resume=no, replay exact -> no impact on landed rows.
  BUT val_dyn_s1m/2 (prime s1) RUNNING elapsed 03:37 and val_dyn_s4n/53 (prime s4) RUNNING 04:04 although every other task
  of those requests started 11:59Z / 14:51Z -> they were restarted (requeue), so (if state was saved) they are resumed
  under the OLD semantics; whichever of them / val_dyn_pr lands first is the prime row (val_dyn_pr header).
  val_dyn_pr itself (397709279b, vdynr.sh, vdyn.sh without the patch) also resumes with OLD semantics on a requeue.
- 02:20 killsim.py: each of the 10 non-exact resumed sources (excluding the 3 dyn_farm copies) is reproduced EXACTLY (final
  (period, META) set) by 8acc13adfc's OLD resume after kill(s) in a refinement window (parallel-completion model):
  u8r/8 52 rows kept (= resume=yes(52)); u8rr/6 35-37 (resume=yes(35)); u8rt/9 37-45 (43); u8_quadrec_s1 33-34 (34);
  u8b_xorshift_s3 31-32 (32); iterative_division_s1 p8 53-54; collatz64 p8 s1 34-35, s3 41, s4 45; s2 two kills 42 then 73.
  u8b_twoloops_s1 (resume=yes(8)) was resumed in the ladder -> exact (old resume harmless there).
- effect.py (effect.txt): listed-fail bound moves v30s 0.829 -> 0.829, u8ms (rule 3) 0.781 -> 0.780; all-unknown-fail bound
  0.822 / 0.771 (and several seeds would have NO edge). Direction: Dynamatic only slower -> ratios only down (conservative).
- 02:30 README.md, dyn_inventory.tsv, sources.tsv, resumed_sources.tsv, missing_runs.txt, killsim.txt, effect.txt written.
  10 distinct table-feeding sources can move (all only UP): p8 collatz64 s1-s4 + iterative_division s1 (in v30s headline),
  x8 quadrec s1/s2/s3, varshift s3, xorshift s3 (u8ms; xorshift also u8mbest). varshift s3 / quadrec s3 verified by u8v.
