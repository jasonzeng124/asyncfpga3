# m11 switch test: result (main session, 2026-12-24; PREDICTION.txt stamped before the runs)
Local clone of HEAD 692e406c720 with research/data/v32/v32_code.sh pointing v32_tc at $SHARED/npnr/tc/m11 (nextpnr
2dc4edc13efbf58f, the farm build np_np_build_m11, toolchain.sh BD_NPNR_REQUIRE=a21 rc 0); rule 9e84d69e6af3 and flow
4d7c9b50b038 unchanged (v32_code.sh is not a flow path). Each run = the filed request file's own task (st.sh), 2 CPUs.

| row | farm a21 + Python (status, kwin_smax_ps, sdf / fasm, wall) | local m11 + C++ round | equal? |
|---|---|---|---|
| v34w1p_s/8 bit_count p8 s1 | PASS CLEAN, 3500548, 62c893bb / 37b97401, 1008 s | PASS CLEAN, 3500548, 62c893bb / 37b97401, 1404 s | byte-equal |
| v34w1p_s/11 test_memory_12 x2 s1 | PASS CLEAN, 455842, 145defd1 / 3f1bb52c, 1098 s | PASS CLEAN, 455842, 145defd1 / 3f1bb52c, 750 s | byte-equal |
| v34w1p_m/7 lfsrfind x2 s1 | PASS CLEAN, 10509114, dbe887ba / 7fc3cc38, 3161 s | PASS CLEAN, 10763637 (+2.4 %), f3e7cb1b / 4e516187, 2537 s | outcomes equal, route differs |

lfsrfind: identical through iteration 0 (start_0 / sizes_0 / it_0 equal; the in-place round 0: 4 evaluations, 146
elements, 89.8 s Python vs 12.9 s C++). Iteration 1 starts from the same route (bench clock 86.1326 both, 171 elements)
and its in-place rounds diverge: Python "round 4 clean", 153 elements; C++ (full-precision flow build, research files of
c2d4f478bc3 checked: yes) rounds short 8 / 2 / 7 / 1, 150 elements, "short 1" -> one row raised, two more iterations.
Whether the full-precision build's rounding (PROGRAM 4.5: the C++ value stands) or a port bug explains it is npnr's
compat-build check (FOR-NPNR.md 12-24). Evidence: $SHARED/helpers/m11switch/ (lfsr_m11_sizer.tar.xz = the C++ round
files of iterations 1-3, the three out/ dirs, the clone patch).

PREDICTION vs result: byte-equal on 2-3 of 3 predicted, 2 of 3 measured (in range; "all 3" at p = 0.6 missed); outcome
bar held on 3 / 3 (same status / clean, kwin within +-3 %). Wall 0.68-1.39x the farm's (bit_count's sizer did 0 rounds:
nothing to gain; local CPUs not farm CPUs).
Decision: the committed rule said "switch for NEW work, keep the refresh's waves on a21". PROGRAM open work 8 (owner
02:45 UTC 12-24) is explicit that EVERY farm request runs the C++ round from the switch, and 4.5 retires the old path once
the outcome bar holds: that order wins over the rule written here. So new requests, including the refresh's wave 2 and its
declared reruns, run on m11, each row stamped with its nextpnr (a21 rows = Python sizer, m11 rows = C++ round; divack4
kernels fall back to Python inside m11: stamped as such).
