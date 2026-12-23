#!/usr/bin/env python3
"""tally.py RESULTS_DIR -- every pc_slowmax.txt / pc_meas.txt in every farm record whose task.txt says flow v28 / v29 / v30.
Per file: BENCHRES count, HANG count, mism bit0 (2 runs differ), ill sticky ([7] illegal FSM transition, [3] RTZ pair),
and the answers against the form dir's exp.txt where the call count matches and the kernel returns a value.
Route sdf from the form's own result line (top level: result_x2.txt if it exists, else result.txt; u4/ p8/: their result.txt).
shipped = the task's status=PASS and its form= (x2 when absent) is this form."""
import glob, os, re, sys, collections
os.chdir(sys.argv[1])
FL = set(sys.argv[2].split(",")) if len(sys.argv) > 2 else {"v28", "v29", "v30"}
def h(s):
    try: return int(s, 16)
    except ValueError: return None
rows = []
for tt in sorted(glob.glob("*/*/task.txt")):
    rec = os.path.dirname(tt)
    m = re.search(r"flow (v\d+)", open(tt, errors="replace").read())
    if not m or ("all" not in FL and m.group(1) not in FL): continue
    fl = m.group(1)
    top = open(rec + "/result.txt").read() if os.path.exists(rec + "/result.txt") else ""
    st = re.search(r"status=(\S+)", top); st = st.group(1) if st else "NONE"
    form = re.search(r"form=(\S+)", top); form = form.group(1) if form else "x2"
    kseed = " ".join(top.split()[:2]) if top else "?"
    for sub, fname in (("", "x2"), ("u4", "x4"), ("p8", "p8")):
        fd = rec + ("/" + sub if sub else "")
        for cor in ("slowmax", "meas"):
            f = fd + "/pc_%s.txt" % cor
            if not os.path.exists(f):
                if os.path.isdir(fd) and (sub or True):
                    rows.append((fl, rec, kseed, fname, cor, "NOFILE", "", "", ""))
                continue
            if sub: rl = fd + "/result.txt"
            else: rl = rec + "/result_x2.txt" if os.path.exists(rec + "/result_x2.txt") else rec + "/result.txt"
            r = open(rl).read() if os.path.exists(rl) else ""
            sdf = re.search(r"sdf=(\w+)", r); sdf = sdf.group(1) if sdf else "?"
            fst = re.search(r"status=(\S+)", r); fst = fst.group(1) if fst else "?"
            shipped = "SHIP" if (st == "PASS" and form == fname) else "-"
            L = [l for l in open(f, errors="replace") if l.startswith("BENCHRES")]
            nh = sum(1 for l in L if l.rstrip().endswith("HANG"))
            nm = 0; ni = 0
            for l in L:
                mm = re.search(r"mism_st=(\w+)", l); ii = re.search(r"ill=(\w+)", l)
                if mm and h(mm.group(1)) is not None and h(mm.group(1)) & 1: nm += 1
                if ii and h(ii.group(1)) is not None and h(ii.group(1)) & 0x88: ni += 1
            got = [re.search(r"odata=(\S+)", l).group(1) for l in L if "odata=" in l]
            try: exp = [l.split()[0] for l in open(fd + "/exp.txt") if l.strip()]
            except OSError: exp = None
            if not L: ans = "NO-BENCHRES"
            elif exp is None: ans = "no-exp"
            elif any(e == "void" for e in exp): ans = "void"
            elif len(got) != len(exp): ans = "vec!=gate(%d/%d)" % (len(got), len(exp))
            else:
                bad = sum(1 for g, e in zip(got, exp) if h(g) is None or h(g) != h(e))
                ans = "right" if bad == 0 else "WRONG %d/%d" % (bad, len(exp))
            rows.append((fl, rec, kseed, fname, cor, "%s sdf=%s fstat=%s" % (shipped, sdf, fst),
                         "n=%d hang=%d mism=%d ill=%d" % (len(L), nh, nm, ni), ans, ""))
for r in rows: print("\t".join(r[:8]))
