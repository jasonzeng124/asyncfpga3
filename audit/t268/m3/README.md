# T268 / M3 audit (tree-port latch on one-block L..L S chains, fcb428e871)

## Plan
Assume the claim is wrong until reproduced. (1) Arms/controls: read every results/mt_ab/<task>/ record on the
cluster branch (built_from.txt, lane head, toklink counts, sdf/fasm md5, latency), check the arm lane contains
fcb428e871 (or mt3.patch), find the v30 farm records the controls cite and compare md5s/latency byte-for-byte,
and recompute ratios/ranges/geomean with my own script (no use of ab_judge.py except as a comparison).
(2) Scope: run bdc emission at fcb428e871^, fcb428e871 and HEAD 40cb99c87a over every fixture dir/form the
flow uses (found by reading the flow scripts, not research's 128-list) and diff. (3) Soundness: read the A104
Lean statement and the landed emit.py condition, look for a kernel that passes the condition but breaks the
premise (cross-iteration RAW/WAR, aliasing, ordering), and if found emit it at HEAD and run RTL vs. my own C
oracle; check the Lean build / #print axioms if time allows. Verdicts below are updated as findings land.

## Verdicts (in progress)

### Q1 Arms / controls / numbers: CONFIRMED (with two caveats below)
Evidence: `ab_recompute.tsv` (my script `scripts/recompute_ab.py`, reads only farm result.txt/task.txt and the spec
headers; research's judge and control_v30.tsv not used).
- Farm request mt_ab ran at commit 17e4f2fe68 (results/mt_ab/status.txt). The arm body applies research/data/memtree/mt3.patch
  (md5 3980253384..., the same at 17e4f2fe68 and HEAD) and commits it in a private worktree; every arm task.txt says
  "HEAD^ + mt3.patch 39802533" and built_from.txt shows lane head "<hash> mt3.patch (local only)", emit.py tree_tl-lines 9
  (ctl tasks 9/10: lane head 17e4f2fe6, tree_tl-lines 0).
- 17e4f2fe68:bdc/emit.py + mt3.patch == fcb428e871:bdc/emit.py except one comment block (lines 4718-4722: "HYPOTHESIS" ->
  the A104 citation). No other commit touches bdc/ between 17e4f2fe68 and fcb428e871, nor between fcb428e871 and HEAD
  40cb99c87a (git log -- bdc/). So the arm built exactly what landed.
- Expected-place difference: every arm shipped netlist has `toklink` 1 (ctl 0), same slt_ count as ctl (93 / 71), compile log
  adds BDC_STORE_OPLINK (2 stages) and BDC_MEM_TOKLINK on uload1 (tm10) / uload2 (tm18) -- the last load of the chain.
- Controls: each spec header (research/data/validation/specs/x2/<K>_s<S>.spec line 1) names part_x2/val_build_sN_T; I read
  those farm records myself: val_build_s1/13, s2/30, s3/47, s4m/64 (tm10), s1/15, s2/32, s3/49, s4m/66 (tm18). sdf and
  lat_call_sum_ns equal control_v30.tsv for all 8. fasm md5 is NOT recorded by the farm (no fasm/md5 field in any record),
  so only the sdf md5 prefix could be compared.
- ctl tasks 9/10 reproduce val_build_s1/13 and s1/15: identical result line (sdf 0fbdbc2d / fdf6632d, luts, ceret, lat),
  identical benchres_*, draw_*, draws, equiv, exp, memexp, runstable and every auto/ file except log.txt / sizer_0.txt,
  which differ only in timestamps, head hash and wall seconds.
- v30 builds were at 00e44cfee (s1-s3) and 2282b7de9 (s4m); git diff to 17e4f2fe68 over bdc/ cells/ research/tools/ kernels/
  research/data/suite and the validation fixtures/autorw/vec adds only unused new files (cells/hw/pulse_width/*, dyn38c and
  oestop patches, rulefast/ruleval_any.sh). So controls for seeds 2-4 are like-for-like code, though not re-run.
- Recomputed: tm10 ratios 0.9467 0.9639 0.9755 0.9458, geomean 0.9579, range 0.946-0.975; tm18 0.9500 0.9500 0.8810 0.9500,
  geomean 0.9322, range 0.881-0.950. All 8 arm tasks PASS 4/4, EQUIVALENT, rule clean, form x2. Matches ab_result.txt and the
  commit message exactly.
- Caveats: (a) "ctl reproduces" is seed 1 only (2 of 8 controls re-run); (b) n=4 seeds per kernel; tm18's geomean is pulled
  by one seed (0.881) -- three of four seeds are 0.950. tm10/18 have no u4/p8 validation fixtures, so "forms all" = x2 only.
