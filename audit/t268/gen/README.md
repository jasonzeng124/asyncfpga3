# T268 gen-campaign audit (helper of the independent auditor)

Inputs: research 40cb99c87a (/tmp/bot/w/research), cluster 3d1c97838c (/tmp/bot/w/cluster/results/gensuite_{a,b,c,v}),
held patches research/data/speed/held/. Prior evidence: audit/t267/gen, audit/t267/bar (not redone).

## Plan (10:06 UTC)

(1) Read gs_task.sh's compare step and edge_from.py, list exactly what is compared and what yields NO-CHECK; find
research's negative controls (c985a87970) and check them; build my own negative controls by copying 2-3 landed SAME
task dirs to scratch, perturbing one per-call line / one verdict / one edge in the generator output or the reference,
and re-running only the compare step (my own extraction of it), plus a constructed @ANE DONE/HANG case to see whether
a NO-CHECK can hide a DIFF. (2) Trace >= 10 references in ref/ back to the farm records (request/task, stored vvp
logs) and check sdf/fasm md5 of what gen ran vs what vvp ran; look for partial references. (3) Coverage table: suite
kernels/forms vs routes in gensuite_a/b/c/v + held Dynamatic campaign; X-refusal and NO-CHECK routes; whether edges
are recomputed or only fixed-delay verdicts. (4) gensuite_c task 13 (fold64 s1 x4 d6_m0): rerun vvp and gen locally
on that route/rung if the route can be had, and find the cause. (5) Recount b/v (and c) from raw result files with my
own script. Verdicts land below as they are found; working log in NOTES.md.

## Findings
(none yet)
