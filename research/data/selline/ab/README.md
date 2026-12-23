# selline A/B draft: one matched delay per mux input vs the v34 refresh (NOT FILED)

## What it compares
- **Control** = the v34 refresh's own routes (research/data/v34, helper v34flow's draft): v34_build.sh at the filing commit's
  rule code, flow code and emission. Nothing extra is run for the control.
- **Arm** = the SAME task lines (kernel, seed, form) of research/data/v34/tasks_v34.txt, run by the same body with
  keep/patches/selline_v2.patch applied and committed in the TASK'S OWN checkout (arm.sh). Nothing of the patch lands on
  the branch: lane2.sh builds at HEAD and the codes are read from committed blobs, so the commit is task-local.
  arm.sh refuses unless the checkout before the patch passes research/data/v34/v34_code.sh v34_check (the arm's base IS
  the control's code), and refuses a checkout that already has the legs. v34sel/v34_build.sh then refuses unless the
  patched checkout has the arm's pinned rule code / flow code / emission (pin_arm.sh pins them; NEG below).
- The patched rule judges one-line routes exactly as HEAD's: rejudge_rule.sh on the collatz HEAD control route at both
  rule codes gives identical signoff_rows (83 rows, slow and fast), verdicts and gating (keep/routed/rejudge_collatz_control/).
  So control rows judged at v34's code and arm rows at v34 + patch differ only where the muxes differ.

## Rows
- Stage 1: the 16 kernels of tasks_sample.txt (a sample BY KIND, chosen 2026-12-23T20:10:31Z before any result), seeds 1-4
  of the form the v34 refresh PICKED for each (sel_rows.py on research/data/v34/picks_at_wave2.tsv) = 64 tasks. Every
  one of them must change emission (mk_v34sel.sh refuses a row whose arm netlist equals the control's: census says 89 of
  set f's 90 kernel-forms change; crcu8 u8 is the one that does not).
- Stage 2 (only if stage 1 says LAND or is inside 1 point of a clause): the other 37 kernels of set f, same rule, 148 tasks.
- File the arm AFTER the v34 refresh's wave 1 is collected (the picks) -- its rows then are lines the control runs anyway.

## Cost (mk_requests_v34.py's own estimate; tasks_stage1_proxy_x2.txt, picks proxied by x2 as the picks do not exist yet)
  stage 1: 64 tasks, 2 cores, 16G: selab1_l 52 tasks time=720 (8 at the cap: selab1_l_r1.sh resumes them), selab1_m 12 tasks
  time=405; core-hours low / centre / high = 180 / 274 / 452 (requests_example_NOT_FILED/cost.txt). Stage 2 ~2.3x that.

## How main files it (after the v34 refresh has landed, is pinned, and wave 1's picks exist)
In a CLEAN worktree of origin/claude/research at the v34 filing commit (selline patch NOT applied), with
$K = $SHARED/helpers/selline/keep:
    git apply --check $K/patches/selline_v2.patch                      # must apply at the filing commit (checked: 754cda21975)
    ROWS=$(python3 $K/ab/sel_rows.py $K/ab/tasks_sample.txt research/data/v34/picks_at_wave2.tsv research/data/v34/tasks_v34.txt)
    bash $K/ab/mk_v34sel.sh "$ROWS" $K/patches/selline_v2.patch        # writes research/data/v34sel/ (arm md5 per row)
    git add research/data/v34sel && git commit -m "selline A/B arm folder (stage 1, 64 rows; not filed)"
    bash research/data/v34sel/pin_arm.sh                               # pins the ARM's codes; prints the NEG
    git commit research/data/v34sel/v34_code.sh -m "selline A/B arm: pin rule code R', flow code F'"
    python3 research/data/v34sel/mk_requests_v34.py --wave 2 --rows "$ROWS" --name selab1 --cost research/data/v34sel/cost.txt
    # -> research/data/v34sel/requests_NOT_FILED/selab1_{l,m}.sh (+ _r1 resume part); test ONE locally, then copy to
    #    research/cluster/requests/ and push (farm parts check out at submit).
Collect: python3 research/data/v34sel/compare_sel.py --rows research/data/v34sel/tasks_v34.txt \
    --arm '<results of selab1_*>/*/result.txt' --control '<results of the v34 requests>/*/result.txt' --tsv selab1.tsv

## Decision (compare_sel.py; PREDICTION.txt sec. D, 20:06:27Z)
LAND if every arm route is EQUIVALENT, the arm's CLEAN fraction is not below the control's by more than 5 points, the
geomean over kernel-forms of (arm 4-seed mean / control 4-seed mean) kwin_smax_ps is <= 1.03 -- over all AND over all but
if_loop_3 (stricter than the prediction's wording, fixed here before any A/B result: one kernel at ~0.25 moves a 16-kernel
geomean by ~8 %) --, no kernel-form above 1.10 with its arm's fastest seed slower than the control's slowest, and if_loop_3
<= 0.5. A key with a result on one side only: INCOMPLETE (fail closed). CLEAN is re-derived from the tokens as
collect_v34.py does (both corners, rj CLEAN under the line's own rule code, both kernel windows PASS and whole, a21,
clean trees). Area (k_lut) reported, never gated.

## Checks run (all local, 2026-12-23)
- test_compare_sel.sh: LAND case + 7 mutants (not EQUIVALENT, geomean w/o if_loop_3 1.05, one kernel-form 1.33 outside its
  range, if_loop_3 0.60, CLEAN fraction -33 points, a missing arm result, an arm line without selab=1): each gives the
  expected NO-LAND / INCOMPLETE with its clause; rc 0.
- mk_v34sel.sh on a scratch clone (8cca605118d + v34flow's research_data_v34 committed, pinned to that clone's codes, its
  one v34.1b-only fingerprint dropped since 8cca605118d predates v34.1b): rows 87,4,77 -> refused ("row 77 (crcu8 u8): the
  arm emits the control's netlist 4a520dfc"); 64 stage-1 proxy rows -> written in 28 s, every row's netlist changed
  (if_loop_3 47b9a538 -> 2dc649c7, collatz 2799bb06 -> 670aa833, = the census's arm md5s).
- pin_arm.sh there: arm rule code d9b6b0deeb75, flow code ce3d06e82a69; "v34sel v34_check rc 0 on the patched worktree";
  NEG "v34sel v34_check refuses this unpatched checkout: ... test_memory_10 emits 9056abb5, v34 emits 4cbe80f1".
- arm.sh up to the build (a fresh clone of that commit, the exec replaced by the checks v34_build.sh makes first):
  base v34_check rc 0, patch applied + committed locally, ARM-CHECK-OK rule_code=d9b6b0deeb75, row 87 emits 2dc649c7 =
  its expect. NEG: a second run on the now-patched checkout -> status=FLOW-FAILED (arm: ... already has legs ...).
- NOT run: a whole arm task end to end on a farm-like checkout (route + rj + kernel windows + area). Do one before filing.
