#!/usr/bin/env python3
"""manifest.py KEEP_DIR -- MANIFEST.txt for helper v341d's keep/: every file (path, md5, what it is), by path patterns."""
import fnmatch, hashlib, pathlib, sys

keep = pathlib.Path(sys.argv[1])
DESC = [
    ("MANIFEST.txt", None),
    ("REPORT.md", "the report (a copy of $SHARED/helpers/v341d/REPORT.md)"),
    ("PREDICTION.txt", "predictions, written 2026-12-24T21:47:51Z before any census row or routed number"),
    ("PROGRESS.txt", "progress notes, one date -u line each"),
    ("rule_code.txt", "rule_code.sh / v34_flow_code of the patched tree (dc2a14e47be8 / 72c0bd9be91b)"),
    ("spec_delta_m14.txt", "C++ spec delta for npnr's m14: what to port beyond polf_spec_cxx.patch (F', elem_arc, WalkLimit, tie order, unescape)"),
    ("patches/v341d_rule.patch", "THE patch: parts 1-5 in one, at origin/claude/research 69707e22fee"),
    ("patches/alt_fprime_gate_only.patch", "ALTERNATIVE, on top of v341d_rule.patch: F' gate-only (GATE_ONLY, not SIZED_RULES) + test 7a; rule code 349d36eebe26"),
    ("census/fprime_nonlut_elemarc.txt", "the F' rows that elem_arc moves on non-LUT cells (8 rows, max 89 ps FAST, all margins >= +2500)"),
    ("census/routes_rcache.txt", "the 128 rcache routes of polf's census that this census ran on"),
    ("patches/part1_tie.patch", "part 1: find_chains / skew.stop_order / walk_floor in name order"),
    ("patches/part2_polf_fprime_elemarc.patch", "part 2: polf's polarity t_back + rule F' (gating, sized) + elem_arc on every cell hop + WalkLimit"),
    ("patches/part3_unescape_npnr.patch", "part 3: npnr's sdf_unescape_all.patch parts 1 + 2, unchanged"),
    ("patches/part4_hold_fast.patch", "part 4: hold_fast.py's local unescape (its import from dyn_sta.py named nothing)"),
    ("patches/part5_tests.patch", "part 5: research/data/signoff/v341d/tests/test_v341d_rule.py"),
    ("tests/test_v341d_rule.py", "the unit test (cases 1-9, 3b; NEG modes nohopmin nofprime excuseall unsorted oldunesc)"),
    ("tests/out/patched.txt", "test_v341d_rule.py on the patched tree: PASS"),
    ("tests/out/neg_*.txt", "test_v341d_rule.py NEG runs: each exits 1 on its cases"),
    ("tests/out/head.txt", "test_v341d_rule.py on HEAD 69707e22fee: exit 1"),
    ("tests/out/polf_only.txt", "test_v341d_rule.py on HEAD + polf only: exit 1 (case 1 330 vs 290; no audit_fastrise)"),
    ("tests/polf/*", "polf's test_rule_f_polarity.py on the patched tree (PASS 9/9) and its 5 NEGs (each exit 1)"),
    ("tests/verify_tests_patched.txt", "cells/verify test_*.py on the patched tree: all pass"),
    ("tests/unit/*", "polf's run_unit (46 blocks) on HEAD and on the patched tree; exit codes identical by name"),
    ("tc/*", "cells/verify/toolchain.sh logs (m13 9bddef0ae9102339, a21 e5015ac1c00ecc25) before the first build"),
    ("census/summary.txt", "census tables: F rows changed per part, F' per corner, verdicts (census_agg.py)"),
    ("census/rows.tsv", "census rows: every F / F' row, route x corner x unescape, margins of the 4 walks (H P VL V)"),
    ("census/xpolf.txt", "census tool vs polf's census on the same routes: H == margin_head, P == margin_pol, P3"),
    ("census/neg_route/*", "planted F' violation on polf's if3 r1 route (+20000 ps on one uack chain wire): NEG + base TSVs, sdf md5s"),
    ("census/tie/*", "tie sample (HEAD vs HEAD+part1, 8 routes), hash-seed controls, and HEAD vs full patch (the comparison can fail)"),
    ("census/attr_if3r1/*", "every rule's base-run rows on polf's if3 r1 route: HEAD vs part3, part2, full"),
    ("census/r1_sizer/*", "round-1 sizer step reruns on the if3 s3 arm's r1 route: full (validation), HEAD, HEAD+part1"),
    ("routed/*/compare_*.txt", "arm vs control (routed_cmp.py): result fields, final sizes, sizer rounds, seed"),
    ("routed/*/F_Fp_final_*", "F / F' rows on the arm's shipped route (v341d_census.py, sign-off twin guard 0)"),
    ("routed/*/kwgate_annotate.txt", "kernel-window GLS rerun with GATE_ANNOTATE=1: ANNOTATE_DONE, SDF warn/err, kwin"),
    ("routed/*/annotate_*.log", "annot_gate.py logs of that rerun"),
    ("routed/*/*", "the arm's farm-style result files (result.txt, sizes_final.vh, sizer_0.txt, verdicts, toolchain, phases)"),
    ("tools/*", "the tools and scripts that produced every number here"),
]
rows = []
for f in sorted(p for p in keep.rglob("*") if p.is_file()):
    rel = str(f.relative_to(keep))
    d = next((d for pat, d in DESC if fnmatch.fnmatch(rel, pat)), "")
    if d is None:
        continue
    rows.append((rel, hashlib.md5(f.read_bytes()).hexdigest(), d))
w = max(len(r[0]) for r in rows)
out = ["# MANIFEST of $SHARED/helpers/v341d/keep (file, md5, what it is)"]
out += [f"{r:<{w}}  {m}  {d}" for r, m, d in rows]
(keep / "MANIFEST.txt").write_text("\n".join(out) + "\n")
print(len(rows), "files")
