#!/usr/bin/env python3
"""mkreq_cpl.py [LOCALCHECK] -- (run at the repo root) writes research/data/kwin/routes_cpl.tsv, the references in
research/data/kwin/cpl/ref/ and research/data/kwin/requests_NOT_FILED/kwin_ship_cpl.sh: the kernel window at ship of the
routes that make ours' LEADING partial forms complete (helper complete, 2026-12-23; PROGRAM 5 item 3, the static table).

The table's forms rule (research/tools/static/forms_table.py pick_full) picks a form for a kernel only with an OK row on the
kernel's full seed set.  On lfsrfind (x4), horner (x8), iterative_sqrt (x4) and edn_fir (u4) the leading form is partial only
because some seed's shipped-form route was built and judged by its flow but never timed: no board spec and/or no reference
(no edge task ever recorded its ship run).  kwin_ship_cmp's NOT TASKED block lists them.
Each route here has
  (a) a board spec that rebuilds it here (INPLACE, SDF md5 checked, FASM filled from the local rebuild): research/data/kwin/
      cpl/specs/ (mk_board_specs.py --all --inplace --stagefix --part-env, the form's run: u4/auto of x4all_a, the x8 local
      part of u8b_v30) or the validation spec;
  (b) a reference packed by mkref.py from a SHIP-ONLY judge made here (research/data/kwin/cpl/shipref.sh: the rebuild, ship's
      bits, ONE meas run of ship with GENSIM_SHADOW=force -- the generator and vvp on the same image, byte for byte SAME):
      a full reference (verdict / benchres md5s), so kw_task.sh's gs_task.sh compares the farm's generator run with this
      vvp-checked run (gs=SAME path).  No edge search (PROGRAM 4.1).
The local shipref directories are kept in research/data/kwin/cpl/shipref/NAME/ (small files only).  Per route:
  - local shipref status=SHIP: tasked with that reference (ref column = the .ref);
  - no local shipref (it was not run, or did not finish here: x8 rebuilds take hours on 3 shared CPUs): tasked in SHIPREF
    MODE (ref column 'shipref'): the task runs cpl/shipref.sh itself, packs its directory with mkref.py and goes on only on
    status=SHIP with a complete ship_m0 (else status=NO-CHECK reason=shipref-<status>); the shipref files are kept in the
    task's OUT/shipref/;
  - a local shipref that ended REBUILD-FAILED / SHIP-FAILED / SHADOW-NOT-SAME / NO-ORACLE / FLOW-FAILED, and every route that
    cannot make a form complete: a '-' line with the reason (kernel_table.py prints it in the Complements list).
Negative controls (set neg, not table rows): NEG1, lfsrfind s1 x4 with a copy of its reference whose ship rung carries one
extra trim: the bits must miss the reference's rungmd5 ship -> NO-CHECK, no run.  NEG2 (only when a task is in shipref mode):
lfsrfind s1 x4 in shipref mode with a copy of its spec whose SDF= is wrong: shipref.sh's rebuild check must refuse it ->
NO-CHECK reason=shipref-REBUILD-FAILED (kw_task.sh's own rebuild check would also give NO-CHECK, so only THAT reason passes)."""
import os
import re
import subprocess
import sys

D = "research/data/kwin"
C = D + "/cpl"
# (set, kernel, seed, form, spec, shipref name) -- in the order of how much each moves the table
CAND = [
    ("h", "lfsrfind", 1, "x4", C + "/specs/lfsrfind_s1.spec", "lfsrfind_s1_x4"),
    ("v", "edn_fir", 2, "u4", "research/data/validation/specs/u4/edn_fir_s2.spec", "edn_fir_s2_u4"),
    ("h", "horner", 3, "x8", C + "/specs/horner_s3.spec", "horner_s3_x8"),
    ("h", "horner", 1, "x8", C + "/specs/horner_s1.spec", "horner_s1_x8"),
    ("h", "iterative_sqrt", 2, "x4", C + "/specs/iterative_sqrt_s2.spec", "iterative_sqrt_s2_x4"),
]
# not tasked, with the reason (set, kernel, seeds, form, why); kwin_ship_cmp's routes file keeps its own lines
BLOCKED = [
    ("h", "branchloop", "1", "p8", "NOT ENOUGH: kwin_ship_r30 task 1 refused the rebuild (sdf 50757cbd, not d4dd029b); its spec "
     "is pinned since f3eef7a4bb (BUILD=), so a re-run can rebuild it, but p8 stays partial without s3 (next line)"),
    ("h", "branchloop", "3", "p8", "BLOCKED: no spec can be made: pred8_v29 local task 3 (sdf 6319933b, PASS) left only its "
     "result line (research/data/pred8v29/results_local.txt); its auto/ (start / seed / trims) is in neither the repo nor "
     "$SHARED/local_parts: the p8 build must run again (a new route)"),
    ("h", "horner", "1", "x4", "NOT THE LEAD: kwin_ship_r30 task 15 refused the rebuild (sdf a0803fe2, not ad21f4db); pinned "
     "since f3eef7a4bb.  horner's lead is x8 (this request's horner s1 / s3 x8 tasks); an OK s1 x4 alone would add s1 to "
     "the seed set"),
    ("h", "quadrec", "2,3", "x8", "RE-RUN DRAFTED: kwin_ship_x8r (tasks 9 / 10 of kwin_ship_x8 refused the rebuild: sdf "
     "b80e8ac7 / a6477880, not 2d38b623 / d793bc10; pinned since f3eef7a4bb)"),
    ("h", "xorshift", "1", "x8", "RE-RUN DRAFTED: kwin_ship_x8r (kwin_ship_x8 task 20 refused the rebuild: sdf 9f032851, not "
     "c3733279; pinned since f3eef7a4bb)"),
    ("h", "twoloops", "4", "x8", "RE-RUN DRAFTED: kwin_ship_x8r (kwin_ship_x8 task 15 refused the rebuild: sdf 7113c0cc, not "
     "5f76be1a); twoloops x8 still cannot be complete (s1, next line)"),
    ("h", "twoloops", "1", "x8", "IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship_x8 task 12: FAIL 1/11, meas PASS "
     "11/11): x8 cannot be complete for twoloops with the shipped s1 route"),
    ("h", "xorshift", "2", "x4", "IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship task 149: FAIL 2/19, o_req "
     "transient): x4 cannot be complete for xorshift"),
    ("h", "fold64", "2", "x4", "IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship task 41: FAIL 8/10)"),
    ("h", "fold64", "4", "x4", "NOT ENOUGH: kwin_ship_r30 task 14 refused the rebuild (sdf 14667727, not bbd5d0b0); pinned "
     "since f3eef7a4bb, but fold64 x4 cannot be complete (s2 SHIP-FAILED)"),
    ("h", "iterative_sqrt", "4", "x4", "POINTLESS: iterative_sqrt s2 x4 fails SLOW_MAX (this request's task, run locally at "
     "258fcc03cd: FAIL 0/12, HANG in batch 0; meas PASS 12/12), so x4 cannot be complete whatever s4 gives (its spec is in "
     "research/data/kwin/cpl/specs/; its local rebuild matched rounds 1-2 of x4all_a/84 at BUILD 6ae9ecda73)"),
    ("h", "ipow", "1,2,3", "p8", "IMPOSSIBLE: ipow s3 p8 BUILD-FAILED (pred8c128 task 15: PNR FAILED): p8 can never be "
     "complete for ipow"),
]
NEG_TRIM = None   # set below from the lfsrfind s1 x4 route's own sizes (one line made 1 element shorter than the route has)
TLIM = 330  # 3 x the largest wall of the same kind: a horner x8 kw task (kwin_ship_x8 task 5, horner s2: 5660 s) plus, in
            # shipref mode, one more ship judge with the vvp shadow (u8b_t11, horner s3's build: gls-sim 602 s) = 313 min;
            # + 15 min for kw_task.sh's controls (route_ctl.sh, 22c1cfb598: ~90-230 s CPU, up to ~950 s wall a route) = 328


def sh(*a):
    return subprocess.run(list(a), check=True, capture_output=True, text=True).stdout


def field(t, k):
    m = re.search(r"\b%s=(\S+)" % k, t)
    return m.group(1) if m else None


rows, notask = [], []
for st, k, s, f, spec, name in CAND:
    sr = "%s/shipref/%s" % (C, name)
    res = open(sr + "/result.txt").read() if os.path.exists(sr + "/result.txt") else ""
    stt = field(res, "status") or "NOT-RUN"
    if not os.path.exists(spec):
        raise SystemExit("no spec " + spec)
    if stt == "NOT-RUN":   # no local reference: the task makes it (shipref mode, see the docstring)
        rows.append([str(len(rows) + 1), st, k, str(s), f, spec, "shipref", "NA", "shipref-in-task(no-local-reference)", "NA",
                     "%s-kw-history" % f])
        continue
    if stt != "SHIP":
        why = re.sub(r"\s+", " ", res.strip())[:220]
        notask.append((st, k, str(s), f, "BLOCKED: local shipref %s: %s" % (stt, why)))
        continue
    ref = "%s/ref/%s.ref" % (C, name)
    os.makedirs(os.path.dirname(ref), exist_ok=True)
    sh("python3", "research/data/speed/gen/suite/mkref.py", sr, ref)
    t = open(ref).read()
    t = re.sub(r"(from dir )\S*?/(research/data/kwin/cpl/shipref/)", r"\1\2", t, count=1)   # a repo path, not the worktree's
    open(ref, "w").write(t)
    lat = re.search(r"^result .*?lat_ship=(\S+)", t, re.M).group(1)
    sdf = re.search(r"^rungmd5 ship sdf (\S+)", t, re.M).group(1)
    fa = re.search(r"^rungmd5 ship .*fasm (\S+)", t, re.M).group(1)
    ss = open(spec).read()
    ssdf = re.search(r"^SDF=(\S+)", ss, re.M).group(1)
    sfa = re.search(r"^FASM=(\S+)", ss, re.M).group(1)
    if sdf != ssdf:
        raise SystemExit("%s: reference sdf %s != spec SDF %s" % (ref, sdf, ssdf))
    if sfa not in ("00000000", fa):
        raise SystemExit("%s: spec FASM %s != the shipref's trimmed fasm %s" % (spec, sfa, fa))
    if not re.search(r"^complete ship_m0 yes", t, re.M):
        raise SystemExit("%s: ship_m0 is not complete" % ref)
    rows.append([str(len(rows) + 1), st, k, str(s), f, spec, ref, lat, "shipref:%s(full,vvp-shadow-SAME)" % name, "NA",
                 "%s-kw-history" % f])
# the NEG reference: the lfsrfind s1 x4 reference with one extra ship trim
neg = [r for r in rows if r[2] == "lfsrfind" and r[3] == "1"]
if neg:
    base = neg[0][6]
    tr = open("%s/shipref/lfsrfind_s1_x4/neg_trim.txt" % C).read().split()[0]   # MACRO=LEN, chosen from the route's sizes
    negref = "%s/ref/neg/lfsrfind_s1_x4_negtrim.ref" % C
    os.makedirs(os.path.dirname(negref), exist_ok=True)
    t = open(base).read()
    assert re.search(r"^trims ship 0$", t, re.M), "the NEG base reference must have no ship trims"
    t = t.replace("\ntrims ship 0\n", "\ntrims ship 1\ntrim ship %s\n" % tr, 1)
    t = ("# NEGATIVE CONTROL (kwin_ship_cpl's NEG task, research/data/kwin/mkreq_cpl.py): %s with one ship trim added (%s, "
         "shorter than the route's line); the bits must miss rungmd5 ship -> NO-CHECK.  Not a reference of any route.\n" % (base, tr)) + t
    open(negref, "w").write(t)
    NEG_TRIM = tr
    rows.append([str(len(rows) + 1), "neg", "lfsrfind", "1", "x4", neg[0][5], negref, "NA",
                 "NEG(one-ship-trim-added:expect-NO-CHECK)", "NA", "x4-kw-history"])
# NEG2: shipref mode on the lfsrfind s1 x4 spec with a wrong SDF= (only when some task is in shipref mode)
NEG2_SDF = None
if neg and any(r[6] == "shipref" for r in rows):
    bs = open(neg[0][5]).read()
    m = re.search(r"^SDF=(\S+)$", bs, re.M)
    NEG2_SDF = "%08x" % (int(m.group(1), 16) ^ 0xffffffff)   # every bit of the recorded md5 prefix flipped
    negspec = "%s/specs/neg/lfsrfind_s1_badsdf.spec" % C
    os.makedirs(os.path.dirname(negspec), exist_ok=True)
    open(negspec, "w").write("# NEGATIVE CONTROL (kwin_ship_cpl's NEG2, research/data/kwin/mkreq_cpl.py): %s with SDF=%s "
                             "(the recorded %s, every bit flipped): the rebuild cannot match it, so shipref.sh must end "
                             "REBUILD-FAILED and make no reference.  Not a route.\n" % (neg[0][5], NEG2_SDF, m.group(1))
                             + bs.replace("\nSDF=%s\n" % m.group(1), "\nSDF=%s\n" % NEG2_SDF, 1))
    rows.append([str(len(rows) + 1), "neg", "lfsrfind", "1", "x4", negspec, "shipref", "NA",
                 "NEG2(shipref-mode,wrong-SDF:expect-NO-CHECK-reason=shipref-REBUILD-FAILED)", "NA", "x4-kw-history"])
with open(D + "/routes_cpl.tsv", "w") as o:
    o.write("# n\tset\tkernel\tseed\tform\tspec\tref\tlat_ship_rec\tsrc\test_min\tcost_src (mkreq_cpl.py: the routes that make "
            "ours' leading partial forms complete; n = the task number in kwin_ship_cpl; set neg = the negative control; "
            "'-' = not tasked, with the reason)\n")
    for r in rows:
        o.write("\t".join(r) + "\n")
    for st, k, ss, f, why in notask + BLOCKED:
        for s in ss.split(","):
            o.write("\t".join(["-", st, k, s, f, "-", "-", "NA", "not-tasked:" + why.replace("\t", " "), "NA", "-"]) + "\n")

body = open(D + "/kw_body.sh").read()
assert body.count("research/data/kwin/routes_kw.tsv") == 1, "kw_body.sh's routes file reference moved"
body = body.replace("research/data/kwin/routes_kw.tsv", "research/data/kwin/routes_cpl.tsv").replace(
    "-in-routes_kw.tsv", "-in-routes_cpl.tsv")
SRMODE = r'''# SHIPREF MODE (kwin_ship_cpl, research/data/kwin/mkreq_cpl.py): a route with no local reference (ref column 'shipref') gets
# one first, in this task: research/data/kwin/cpl/shipref.sh -- the rebuild (SDF md5 = the spec's), ship's bits, ONE meas
# judge of ship with GENSIM_SHADOW=force (the generator and vvp on the same image, byte for byte) -- then mkref.py of its
# directory.  Only status=SHIP with a complete ship_m0 is a reference; anything else ends the task (status=NO-CHECK
# reason=shipref-<status>).  The shipref's small files are kept in $OUT/shipref/ (the reference can be committed from them);
# kw_task.sh's rebuild then hits the routed-file cache entry that shipref's rebuild filled.  Ship only: not an edge search.
if [ "$REF" = shipref ]; then
  SRO=$RUNS/sr; research/data/kwin/cpl/shipref.sh "$SPEC" "$SRO" > "$OUT/shipref.log" 2>&1
  mkdir -p "$OUT/shipref/g/ship_m0"
  ( cd "$SRO" 2>/dev/null && for f in result.txt rows.tsv exp.txt memexp.txt log.txt rungs/ship.txt rungs/ship.md5 \
      g/ship_m0/verdict.txt g/ship_m0/benchres.txt g/ship_m0/kwin.txt; do
      [ -f "$f" ] && mkdir -p "$OUT/shipref/$(dirname "$f")" && cp "$f" "$OUT/shipref/$f"; done )
  head -1 "$SRO/g/ship_m0/meas/env.simstamp.txt" > "$OUT/shipref/g/ship_m0/simstamp.txt" 2>/dev/null
  tail -3 "$SRO/rebuild.txt" > "$OUT/shipref/rebuild_tail.txt" 2>/dev/null
  SRS=$(sed -n 's/^status=\([A-Z-]*\).*/\1/p' "$SRO/result.txt" 2>/dev/null | head -1)
  if [ "$SRS" = SHIP ] && python3 research/data/speed/gen/suite/mkref.py "$SRO" "$OUT/shipref.ref" > "$OUT/shipref_mkref.txt" 2>&1 \
     && grep -q '^complete ship_m0 yes' "$OUT/shipref.ref"; then
    REF=$OUT/shipref.ref
    echo "shipref: SHIP, reference $REF ($(sed -n 's/^rungmd5 ship //p' "$REF" | head -1); $(sed -n 's/^result //p' "$REF" | cut -c1-200))" >> "$OUT/task.txt"
    rm -rf "$SRO/bq" "$SRO/h" "$SRO/g/ship_m0/meas"; git worktree prune 2>/dev/null
  else
    echo "status=NO-CHECK reason=shipref-${SRS:-none} set=$ST form=$F route=$N kernel=$K seed=$S $(sed 's/^status=[^ ]* kernel=[^ ]* seed=[^ ]* //' "$SRO/result.txt" 2>/dev/null | head -1)" > "$OUT/result.txt"
    kill $PP 2>/dev/null; wait $PP 2>/dev/null
    rm -rf "$SRO/bq" "$SRO/h" "$SRO/g/ship_m0/meas"; git worktree prune 2>/dev/null
    echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"; cat "$OUT/result.txt" >> "$OUT/task.txt"; exit 0
  fi
fi
'''
ANCH = "# KW_KEEP=1: kw_task.sh keeps the routed JSON"
assert body.count(ANCH) == 1, "kw_body.sh's kw_task.sh line moved"
body = body.replace(ANCH, SRMODE + ANCH)
ntask = len(rows)
neg1 = [r[0] for r in rows if r[1] == "neg" and r[6] != "shipref"]
neg1 = neg1[0] if neg1 else "-"
neg2 = [r[0] for r in rows if r[1] == "neg" and r[6] == "shipref"]
neg2txt = ("# NEG2 (task %s): lfsrfind s1 x4 in shipref mode with research/data/kwin/cpl/specs/neg/lfsrfind_s1_badsdf.spec (SDF=%s,\n"
           "# the recorded md5 prefix with every bit flipped): shipref.sh's rebuild check must refuse it -> status=NO-CHECK\n"
           "# reason=shipref-REBUILD-FAILED (kw_task.sh's own rebuild check would also say NO-CHECK, so only that reason passes).\n"
           "# It costs one full lfsrfind rebuild (the cache key holds the SDF).  Not a table row.\n" % (neg2[0], NEG2_SDF)) if neg2 else ""
lc = open(sys.argv[1]).read().rstrip("\n") if len(sys.argv) > 1 else "(none yet)"
pred = open(C + "/PREDICTION_request.txt").read().rstrip("\n") if os.path.exists(C + "/PREDICTION_request.txt") else "(none yet)"
tab = "\n".join("#   %2s  %-4s %-15s s%s %s  %s" % (r[0], r[1], r[2], r[3], r[4], r[8]) for r in rows)
nt = "\n".join("#   %-15s s%-5s %-3s %s" % (k, ss, f, why) for st, k, ss, f, why in notask + BLOCKED)
hdr = f"""#!/bin/bash
#CLUSTER array=1-{ntask} cores=2 mem=32G time={TLIM}
# kwin_ship_cpl (DRAFT by helper complete 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md)
# of the routes that make ours' LEADING partial forms complete, for the static table (PROGRAM 5 item 3).
# Why: the forms rule (research/tools/static/forms_table.py pick_full) picks a form only with an OK row on the kernel's full
# seed set.  In table_kt_0900Z ours' faster form is partial on lfsrfind (x4 3/4: 7942 vs x2 10570 ns on s2-4), horner (x8 2/3),
# iterative_sqrt (x4 2/4) and edn_fir (u4 3/4, no complete form at all), each only because a shipped-form route was built and
# judged by its flow but never timed (no board spec, no reference: no edge ever recorded its ship run).
# Task i = line i of research/data/kwin/routes_cpl.tsv (mkreq_cpl.py).  Specs: research/data/kwin/cpl/specs/ (mk_board_specs.py
# --all --inplace --stagefix --part-env from x4all_a's u4/auto runs and u8b_v30's local x8 part) and the validation spec;
# each rebuilt here to its recorded SDF; FASM=00000000 (the placeholder, as in 116 / 118 board_cutall specs: the bits are pinned
# by kw_task.sh's check that ship's fasm = the reference's rungmd5 ship, which the local rebuild made).  References: research/data/kwin/cpl/ref/K_sS_F.ref,
# mkref.py of research/data/kwin/cpl/shipref/NAME (cpl/shipref.sh: the rebuild, ship's bits, ONE measured-band judge of ship
# with GENSIM_SHADOW=force -- generator and vvp on the same image, SAME).  Full references: the gs SAME path.  No edge search.
# Ref column 'shipref' = SHIPREF MODE (no local reference: the x8 rebuilds take hours on the helper's 3 shared CPUs): the task
# runs cpl/shipref.sh itself first (the same steps), packs it with mkref.py, and times the route only on status=SHIP with a
# complete ship_m0, else status=NO-CHECK reason=shipref-<status>; its files are kept in OUT/shipref/ (commit the reference from
# them).  Its gs=SAME is then generator vs a vvp run of the same task, not of another machine.
{tab}
# Per task (kw_task.sh v3, as kwin_ship / kwin_ship_cmp): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's,
# BQ_FASM_REPORT=1 reports the trimmed fasm), ship's bits (fasm md5 = the reference's rungmd5 ship), the generator's meas judge
# (compared with the reference's vvp-checked ship run: SAME) and SLOW_MAX judge, both with the kernel-window monitor; the
# controls (research/tools/ctl/route_ctl.sh: every line at 1 element must FAIL, a flipped C word must fail its call; either
# BAD = CONTROL-FAILED; result tokens ctl_fail= ctl_flip=); area.tsv (kw_body.sh: KW_KEEP=1 so area.py sees the JSON).
# nextpnr npnr_a18 (8eb763d9512916cd): every route here was routed by it (x4all_a, u8b_v30, val_build).
# Every spec here names BUILD= / PIN= (research/tools/suite/pin_spec.py): board_rebuild.sh honours them since f3eef7a4bb
# (edn_fir s2 u4 does not rebuild with later code: sdf c7a6d225 at e980ecf1d0; at its BUILD 00e44cfee0 it is e6e2804c).
# Local rebuilds filled the routed-file cache for lfsrfind s1 x4, edn_fir s2 u4 and iterative_sqrt s2 x4.
# NOT TASKED (rows with a reason in the table; kernel_table.py prints the reason in its Complements list):
{nt}
# NEG1 (task {neg1}): lfsrfind s1 x4 with research/data/kwin/cpl/ref/neg/lfsrfind_s1_x4_negtrim.ref (its reference plus one ship
# trim, {NEG_TRIM}): ship's bits must miss rungmd5 ship -> NO-CHECK with no run.  A result other than NO-CHECK on it
# makes the request's checks void.  Not a table row (set neg).
{neg2txt}# time {TLIM}: 3 x the largest wall of the same kind (kw tasks of these kernels/forms: horner x8 kwin_ship_x8 task 5 5660 s,
# task 6 2867 s; iterative_sqrt x4 kwin_ship 80 / 82 2707 / 2478 s; lfsrfind x4 85-87 446-510 s; edn_fir u4 156 / 158 / 211
# 459-529 s) plus, in shipref mode, one ship judge with the vvp shadow (horner s3's build u8b_t11: gls-sim 602 s) = 313 min,
# + 15 min for the controls (none of those tasks ran them) = 328, rounded up.  (A routed-file cache miss on the second rebuild of
# a shipref-mode task adds one rebuild, ~3000 s for horner x8: still under 330 min.)  mem 32G (x8 rebuilds: memory note, the INPLACE sizer OOMs silently at 16G).
# PREDICTION:
# {pred.replace(chr(10), chr(10) + '# ')}
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_cpl.tsv kwin_ship_cpl --out-tsv ...  (the NEG line
# is printed, never a row); research/tools/static/mk_kernel_table.sh reads it (with cpl.patch: 'for q in x8 cmp cpl').
# LOCAL CHECK:
# {lc.replace(chr(10), chr(10) + '# ')}
"""
os.makedirs(D + "/requests_NOT_FILED", exist_ok=True)
open(D + "/requests_NOT_FILED/kwin_ship_cpl.sh", "w").write(
    hdr + body.replace("__NAME__", "kwin_ship_cpl").replace("__TLIM__", str(TLIM)).replace("__ROWS__", ""))
print("kwin_ship_cpl: %d tasks (%d routes + %d NEG), time %d; not tasked: %d lines" % (
    ntask, sum(1 for r in rows if r[1] != "neg"), sum(1 for r in rows if r[1] == "neg"), TLIM, sum(len(c[2].split(",")) for c in notask + BLOCKED)))
