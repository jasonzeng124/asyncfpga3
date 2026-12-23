#!/usr/bin/env python3
"""mkreq_cmp.py [LOCALCHECK] -- (run at the repo root) writes research/data/kwin/routes_cmp.tsv and
research/data/kwin/requests_NOT_FILED/kwin_ship_cmp.sh: the kernel window at ship of the COMPLEMENT routes of the
kernels whose shipped form differs across seeds (routes_kw.tsv + v32's x8 ship list), so that a form becomes a candidate
under the static table's forms rule (research/tools/static/forms_table.py: a form competes for a kernel only with an OK
row on the kernel's full seed set; PROGRAM 4.2 "pick the form per kernel, not per (kernel, seed)").

A complement route is TASKED only when it has both (a) a board spec that rebuilds it (INPLACE, SDF md5 checked) and
(b) a packed vvp reference of a judged ship run (mkref.py of the edge task that judged it): the flow's builds tried every
form per seed (suite_x4.sh / X4_ALWAYS), but only some non-shipped forms were ever judged at the measured band with a
recorded run (the tfedge_cut1 / cut2 edges of tripcut_a's x2 routes).  Every other complement is listed in COMPLEMENTS
below with the reason it is not tasked (it is a row with a reason in the table until it is timed).
The references are made here by mkref.py into research/data/kwin/ref_cmp/ (full references: gs SAME path).
Plus ONE negative control (set neg): lfsrfind s2 x2 with a copy of its reference whose ship rung carries one extra trim
(BD_SZ_BRIDGE_I_UDUT_UANDI1 = 1; the route's size is 5, research/data/tripfuse/board_cutall/lfsrfind_s2_start.vh): the
bits must miss the reference's rungmd5 ship -> NO-CHECK, no run.  Not a table row."""
import os
import re
import subprocess
import sys

D = "research/data/kwin"
# (set, kernel, seed, form, spec, reference source) -- the complement routes that have a judged ship run
TASKED = [
    ("h", "branchloop", 1, "x2", "research/data/tripfuse/board_cutall/branchloop_s1.spec", "tfedge_cut1/2"),
    ("h", "branchloop", 2, "x2", "research/data/tripfuse/board_cutall/branchloop_s2.spec", "tfedge_cut2/4"),
    ("h", "branchloop", 4, "x2", "research/data/tripfuse/board_cutall/branchloop_s4.spec", "tfedge_cut1/3"),
    ("h", "ipow", 4, "x2", "research/data/tripfuse/board_cutall/ipow_s4.spec", "tfedge_cut1/40"),
    ("h", "iterative_sqrt", 1, "x2", "research/data/tripfuse/board_cutall/iterative_sqrt_s1.spec", "tfedge_cut2/30"),
    ("h", "iterative_sqrt", 3, "x2", "research/data/tripfuse/board_cutall/iterative_sqrt_s3.spec", "tfedge_cut1/45"),
    ("h", "lfsrfind", 2, "x2", "research/data/tripfuse/board_cutall/lfsrfind_s2.spec", "tfedge_cut1/48"),
    ("h", "lfsrfind", 3, "x2", "research/data/tripfuse/board_cutall/lfsrfind_s3.spec", "tfedge_cut1/49"),
    ("h", "lfsrfind", 4, "x2", "research/data/tripfuse/board_cutall/lfsrfind_s4.spec", "tfedge_cut1/50"),
]
# every other complement of a mixed kernel: (set, kernel, seeds, form, why not tasked)
COMPLEMENTS = [
    ("h", "ipow", "1,2,3", "p8", "ipow s3 p8 BUILD-FAILED (pred8c128 task 15: PNR FAILED): p8 can never be complete for "
     "ipow, so s1 / s2 p8 (specs + local edges exist) are not needed; ipow is judged on x2"),
    ("h", "lfsrfind", "1", "x4", "built (x4all_a/85 u4, sdf a2569aaa, PASS 4/4, slower than x2) but never judged at the "
     "measured band with a recorded run: no reference; no board spec either (mk_board_specs.py from x4all_a/85 with u4/auto)"),
    ("h", "lfsrfind", "1,2,3,4", "x8", "built (u8m_rule.txt: PASS, slower on all 4) but no x8 spec or reference"),
    ("h", "iterative_sqrt", "2,4", "x4", "built (x4all_a/82, /84 u4: x4_sdf ec3e7..., 388b6..., slower than x2) but no "
     "reference and no board spec"),
    ("h", "iterative_sqrt", "1,3,4", "x8", "x8 BUILD-FAILED on s1 / s3 and FAIL on s4 (u8m_rule.txt): x8 can never be "
     "complete for iterative_sqrt; its s2 x8 row is not a candidate"),
    ("h", "branchloop", "3", "p8", "built (pred8_v29 local task 3, sdf 6319933b, PASS, slower than x2) but no spec and no "
     "reference (the local part's directory is not in the repo)"),
    ("h", "horner", "1,3", "x8", "built (u8m_rule.txt: PASS, slower) but no x8 spec (research/data/unroll8/specs has s2 / s4 "
     "only) and no reference"),
    ("v", "edn_fir", "2", "u4", "spec research/data/validation/specs/u4/edn_fir_s2.spec exists; no reference (the "
     "validation edges ran only the shipped form)"),
    ("v", "edn_fir", "1,3,4", "x2", "specs research/data/validation/specs/x2/edn_fir_s{1,3,4}.spec exist; no reference"),
]
NEG = ("neg", "lfsrfind", 2, "x2", "research/data/tripfuse/board_cutall/lfsrfind_s2.spec", "tfedge_cut1/48",
       "BD_SZ_BRIDGE_I_UDUT_UANDI1=1")
TLIM = 120  # 3 x the largest wall of the same kind: kwin_ship's iterative_sqrt s2 x2 (task 81) 1768 s on the farm, this
            # request's own start-test (task 7, lfsrfind s2 x2, 2 shared CPUs) 2212 s -> 3 x 2212 = 111 min


def mkref(src, out):
    subprocess.run(["python3", "research/data/speed/gen/suite/mkref.py", "origin/claude/cluster:results/" + src, out],
                   check=True, capture_output=True)


os.makedirs(D + "/ref_cmp/neg", exist_ok=True)
rows = []
for n, (st, k, s, f, spec, src) in enumerate(TASKED, 1):
    if not os.path.exists(spec):
        raise SystemExit("no spec " + spec)
    ref = "%s/ref_cmp/%s_s%d_%s.ref" % (D, k, s, f)
    if not os.path.exists(ref):
        mkref(src, ref)
    t = open(ref).read()
    lat = re.search(r"^result .*?lat_ship=(\S+)", t, re.M).group(1)
    sdf = re.search(r"^rungmd5 ship sdf (\S+)", t, re.M).group(1)
    ssdf = re.search(r"^SDF=(\S+)", open(spec).read(), re.M).group(1)
    if sdf != ssdf:
        raise SystemExit("%s: reference sdf %s != spec SDF %s" % (ref, sdf, ssdf))
    rows.append([str(n), st, k, str(s), f, spec, ref, lat, src + "(full)", "NA", "x2-kwin_ship-history"])
# the NEG reference: the lfsrfind s2 reference with one extra ship trim
st, k, s, f, spec, src, trim = NEG
base = "%s/ref_cmp/%s_s%d_%s.ref" % (D, k, s, f)
negref = "%s/ref_cmp/neg/%s_s%d_%s_negtrim.ref" % (D, k, s, f)
t = open(base).read()
assert re.search(r"^trims ship 0$", t, re.M), "the NEG base reference must have no ship trims"
t = t.replace("\ntrims ship 0\n", "\ntrims ship 1\ntrim ship %s\n" % trim, 1)
t = ("# NEGATIVE CONTROL (kwin_ship_cmp's NEG task, research/data/kwin/mkreq_cmp.py): %s with one ship trim added (%s; "
     "the route's size 5); the bits must miss rungmd5 ship -> NO-CHECK.  Not a reference of any route.\n" % (base, trim)) + t
open(negref, "w").write(t)
rows.append([str(len(rows) + 1), st, k, str(s), f, spec, negref, "NA", "NEG(one-ship-trim-added:expect-NO-CHECK)", "NA",
             "x2-kwin_ship-history"])
with open(D + "/routes_cmp.tsv", "w") as o:
    o.write("# n\tset\tkernel\tseed\tform\tspec\tref\tlat_ship_rec\tsrc\test_min\tcost_src (mkreq_cmp.py: complement routes of "
            "the mixed-form kernels; n = the task number in kwin_ship_cmp; set neg = the negative control)\n")
    for r in rows:
        o.write("\t".join(r) + "\n")
    for st, k, ss, f, why in COMPLEMENTS:
        for s in ss.split(","):
            o.write("\t".join(["-", st, k, s, f, "-", "-", "NA", "not-tasked:" + why.replace("\t", " "), "NA", "-"]) + "\n")

body = open(D + "/kw_body.sh").read()
assert body.count("research/data/kwin/routes_kw.tsv") == 1, "kw_body.sh's routes file reference moved"
body = body.replace("research/data/kwin/routes_kw.tsv", "research/data/kwin/routes_cmp.tsv").replace(
    "-in-routes_kw.tsv", "-in-routes_cmp.tsv")
ntask = len(rows)
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
tab = "\n".join("#   %2s  %-4s %-15s s%s %s  %s" % (r[0], r[1], r[2], r[3], r[4], r[8]) for r in rows)
nt = "\n".join("#   %-15s s%-7s %-3s %s" % (k, ss, f, why) for st, k, ss, f, why in COMPLEMENTS)
hdr = f"""#!/bin/bash
#CLUSTER array=1-{ntask} cores=2 mem=16G time={TLIM}
# kwin_ship_cmp (DRAFT by helper table 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md)
# of the COMPLEMENT routes of the kernels whose shipped form differs across seeds, for the static table (PROGRAM 5 item 3).
# Why: the table's forms rule (research/tools/static/forms_table.py, fixed by helper table) makes a form a candidate for a
# kernel only with an OK row on the kernel's full seed set; branchloop (p8 s1,2,4 / x2 s3), ipow (x2 s1-3 / p8 s4),
# iterative_sqrt (x4 s1,3 / x2 s2,4 / x8 s2 in v32) and lfsrfind (x2 s1 / x4 s2-4) then have NO complete form until the
# other seeds of some form are timed.  This request completes x2 on all four (x2 is the only form whose complement routes
# were ever judged at the measured band with a recorded run: tfedge_cut1 / cut2, the edges of tripcut_a's x2 routes,
# which are flow v30's x2 routes -- the same SDF as x4all_a's x2 arm on lfsrfind / iterative_sqrt).
# Task i = line i of research/data/kwin/routes_cmp.tsv (mkreq_cmp.py); spec = research/data/tripfuse/board_cutall/K_sS.spec,
# reference = research/data/kwin/ref_cmp/K_sS_x2.ref (mkref.py of the edge task named; full references: gs SAME path):
{tab}
# Per task (kw_task.sh v3, as kwin_ship): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's), ship's bits
# from the reference's trims (fasm md5 = its rungmd5 ship), the generator's meas judge (compared with the recorded vvp ship
# run: SAME) and SLOW_MAX judge, both with the kernel-window monitor.  nextpnr npnr_a18 (8eb763d9512916cd), as kwin_ship:
# these are flow v30's a18 routes, which v32 keeps for kernels it does not change.
# NOT TASKED (rows with a reason in the table until timed):
{nt}
# NEG (task {ntask}): lfsrfind s2 x2 with research/data/kwin/ref_cmp/neg/lfsrfind_s2_x2_negtrim.ref (its reference plus one
# ship trim, BD_SZ_BRIDGE_I_UDUT_UANDI1=1 where the route has 5): ship's bits must miss rungmd5 ship 3a80f462 -> NO-CHECK
# with no run.  A result other than NO-CHECK on task {ntask} makes the request's checks void.  Not a table row (set neg).
# time {TLIM}: 3 x the largest wall of the same kind (kwin_ship's x2 routes of these kernels: iterative_sqrt s2 x2, task 81,
# wall_s 1768; lfsrfind s1 378, ipow s1-3 758-854, branchloop s3 864; this request's local start-test task 7: 2212 s on
# 2 shared CPUs).  mem 16G (x2 rebuilds; memory note: x8 needs 32G).
# PREDICTION: <research, before filing>
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_cmp.tsv kwin_ship_cmp --out-tsv ...  (the NEG line
# is printed, never a row); research/tools/static/mk_kernel_table.sh reads it once results exist.
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
open(D + "/requests_NOT_FILED/kwin_ship_cmp.sh", "w").write(
    hdr + body.replace("__NAME__", "kwin_ship_cmp").replace("__TLIM__", str(TLIM)).replace("__ROWS__", ""))
print("kwin_ship_cmp: %d tasks (%d routes + NEG), time %d; not tasked: %d complement routes" % (
    ntask, ntask - 1, TLIM, sum(len(c[2].split(",")) for c in COMPLEMENTS)))
