# memtree helper REPORT

## STATE (04:43 UTC 2026-12-22, first helper; the job ends 2026-12-23 05:31Z per the coordinator, /tmp persists)
Deliverables: $WD/keep/ (MANIFEST.txt names each file's repo path); the full write-up is keep/README.md.
- done:
  - patch: keep/mt.patch (bdc/emit.py, md5 45f1fc64, base 6d764e24ac) = mt3.patch (M3: TOKLINK latch + STORE_OPLINK
    links on a tree port's L..L S chain, guard `tree_tl`; md5 39802533) + mt2.patch (M2: block-0 stores keep their
    join, the single-block loop's stores go to the loop token; md5 09c39722). Composition checked byte for byte.
  - guards: M3's matches formal's Lean (MemOrderChain.lean, formal JOURNAL 04:39: L..L S sound under no-RAW; L S L NOT
    covered, the guard excludes it). M2 still a HYPOTHESIS (formal Q2 unanswered).
  - emission diff, 162 fixtures: 5 change (tm10 + tm18 x2, cloud and validation; tm12 validation x2), 114 identical,
    43 refused by both, none newly refused.
  - RTL: tm10/12/18 PASS. M3 negative control that CAN fail (tm5 at N=16, deps stripped, store slowed 400 el.):
    FAIL 0/4 with the exact stale RAW word; deps kept: PASS; tm10/18 with the same slowing: PASS.
  - PILOT tm12 s1 (M2): PASS/EQUIVALENT/clean, 432 vs v30 378 ns (1.143, latmin 11 vs 10 every call): REGRESSION.
  - PILOT tm10 s1 (M3), first run before loss: EQUIVALENT, draws PASS; latmin 18 vs 20 on the 3-trip calls, equal
    elsewhere (sum 79 vs 83 aclk).
  - A/B prepared NOT filed: keep/request_mt_ab.sh (array=1-10, MT_PATCH=mt3.patch: M3 only), keep/mt_ab.sh,
    keep/tasks.txt (lines 11-15 = M2, held), keep/control_v30.tsv; PREDICTION in README (04:10, before pilots).
- running (outputs land after this report):
  - tm10 pilot's second suite_x4 run, PID 1893838 (orphaned on purpose, see README "Incident"), and its finisher
    /tmp/bot/runs/memtree/finish_t1.sh PID 1908701: writes /tmp/bot/runs/memtree/out/t1/{result.txt,built_from.txt,
    task.txt}, touches out/t1/FINISHED, and copies out/t1 to $WD/keep/pilots/t1. Quote ITS lat_call_sum_ns against
    v30's 1014 (sdf 0fbdbc2d); expect route 3108217f again.
- next (successor / research):
  1. read out/t1/result.txt + built_from.txt (toklink 1 in the shipped netlist) and add it to README "Local pilots".
  2. read formal's A104 in formal/FOR-RESEARCH.md when written; M2's Q2 answer.
  3. GLS trace of tm12's pilot route (t5/hw/su_test_memory_12_1_0, sdf 5831071e) for the +1 aclk before any M2 A/B;
     candidate: a FIFO on the loop token's entry tap (it holds trip 1->2 in lockstep with store 1; see RTL traces).
  4. If research adopts the plan: commit research/data/memtree/* + the request; file M3 alone.
