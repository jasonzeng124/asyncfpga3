x2/gs_merge.py checks (gsx, 2026-12-22), on two cmpstep_v2.sh task outputs of gensuite_c/15 (branchloop s1 p8, fresh mode)
split by GS_RUNSEL: oA = ship, ke, ke1, d1, d2 (its result has tbatch=46944), oB = d3_m0..2, d4_m0; reference
research/data/speed/gen/suite/ref/branchloop_s1_p8.ref.  merge_results.txt, one line each, in order:
 m1 oA + oB                              -> SAME (9/9, edge replayed over the union: yes)
 m2 oA + oB2 (one run DIFFERS in oB2)     -> DIFFERS
 m3 oA alone (4 runs missing)            -> NO-CHECK (missing=..., edge incomplete)
 m4 oA + oB with task.txt GS_TB=40000    -> FAILED (TBATCH differs across the tasks)
 m5 oA + oB3 (one row TOOL-FAILED)       -> TOOL-FAILED
