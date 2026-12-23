#!/usr/bin/env python3
"""mycmp.py B_OUT SZ_ROOT [--land TREE] -- auditor helper B2 (T273), independent of test_b_equal.py.
B_OUT: signoff_verdict.sh's OUT; SZ_ROOT: dir with rule_slow/ and rule_fast/ (signoff_size.py --no-size outputs).
Per corner:
  R1 every row (not only status=gate): key sets of B <c>.tsv vs the sizer's signoff_rows.tsv; for common keys the rule
     letter, (a), (b) (B None <-> sizer -1) and the credit text ("how") must agree
  R2 gate rows as a MULTISET (Counter of (rule, key, margin)): B <c>_gate.tsv vs the sizer's negative_sized.tsv
  R3 B's summary "B gate rows N" == lines of <c>_gate.tsv; summary per-rule counts == gate.tsv's
  R4 gaps: B's twin result.json gaps, mapped by MY reading of corner_audit's rule (prefix filter; MEASURED -> Ix GATE if
     margin < 0 else COVERED Ix; GATE -> G; else COVERED G) vs the sizer's verdict.tsv GATE/COVERED G/Ix rows
  R5 audit exit codes: B's twin [t, s, a] vs the sizer's report.txt "audits exit"
Cross-corner (the stop rule as size_step.sh / rule() apply it, minus race / ceret):
  S1 merge_rules.py of the two sizer dirs + signoff_size.py --dip-gate on copies -> the sizer's row count n
  S2 B's token: both corners CLEAN <-> n == 0 (and the per-corner g vs the sizer's per-corner rows + dip rows)
  S3 B's joindip.tsv vs the sizer's dip-gate joindip.tsv, column for column
Exit 0 iff no difference."""
import collections, csv, json, os, pathlib, re, shutil, subprocess, sys, tempfile

PFX = "bridge_i.udut."


def tsv(p):
    return list(csv.DictReader(open(p), delimiter="\t"))


def main():
    bo, sz = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
    land = pathlib.Path(sys.argv[sys.argv.index("--land") + 1]) if "--land" in sys.argv else pathlib.Path("/tmp/bot/t273/b2/trees/land")
    diffs, info = [], []
    tok = (bo.parent / "B.txt").read_text().strip().splitlines()[-1] if (bo.parent / "B.txt").exists() else ""
    for c in ("slow", "fast"):
        sd = sz / ("rule_" + c)
        brow = {r["key"]: r for r in tsv(bo / c / ("%s.tsv" % c))}
        srow = {r["key"]: r for r in tsv(sd / "signoff_rows.tsv")}
        ob, os_ = set(brow) - set(srow), set(srow) - set(brow)
        for k in sorted(ob)[:10]:
            diffs.append("%s R1 row only in B: %s" % (c, k[:90]))
        for k in sorted(os_)[:10]:
            diffs.append("%s R1 row only in sizer: %s" % (c, k[:90]))
        nd = 0
        for k in sorted(set(brow) & set(srow)):
            b, s = brow[k], srow[k]
            bb = -1 if b["b_crpr"] in ("None", "") else int(b["b_crpr"])
            ba = None if b["a_nocrpr"] in ("None", "") else int(b["a_nocrpr"])
            sa = None if s["a_nocrpr"] in ("None", "") else int(s["a_nocrpr"])
            why = []
            if b["rule"] != s["rule"]:
                why.append("rule %s/%s" % (b["rule"], s["rule"]))
            if bb != int(s["b_crpr"]):
                why.append("b %s/%s" % (bb, s["b_crpr"]))
            if ba != sa:
                why.append("a %s/%s" % (ba, sa))
            if b["crpr_how"] != s["how"] and not s["how"].startswith("J: not resolved"):
                why.append("how")
            if why:
                nd += 1
                if nd <= 15:
                    diffs.append("%s R1 %s: %s" % (c, k[:80], ", ".join(why)))
        info.append("%s R1 rows B %d sizer %d common %d differing %d (status=gate in B: %d)" % (
            c, len(brow), len(srow), len(set(brow) & set(srow)), nd, sum(1 for r in brow.values() if r["status"] == "gate")))
        bg = collections.Counter((r["rule"], r["key"], int(r["margin"])) for r in tsv(bo / c / ("%s_gate.tsv" % c)))
        sg = collections.Counter((r["rule"], r["key"], int(r["margin"])) for r in tsv(sd / "negative_sized.tsv"))
        for x in sorted((bg - sg).elements()):
            diffs.append("%s R2 gate row only in B: %s" % (c, x))
        for x in sorted((sg - bg).elements()):
            diffs.append("%s R2 gate row only in sizer: %s" % (c, x))
        info.append("%s R2 gate multiset B %d sizer %d (%s)" % (c, sum(bg.values()), sum(sg.values()),
                    ",".join("%s:%d" % kv for kv in sorted(collections.Counter(x[0] for x in sg.elements()).items())) or "-"))
        summ = (bo / c / "summary.txt").read_text()
        m = re.search(r"; B gate rows (\d+) \(([^)]*)\)", summ)
        byr = collections.Counter(x[0] for x in bg.elements())
        if not m or int(m.group(1)) != sum(bg.values()):
            diffs.append("%s R3 summary B gate rows %s vs gate.tsv %d" % (c, m.group(1) if m else None, sum(bg.values())))
        elif m.group(2) != (", ".join("%s %d" % kv for kv in sorted(byr.items())) or "-"):
            diffs.append("%s R3 summary per-rule '%s' vs gate.tsv %s" % (c, m.group(2), dict(byr)))
        tw = json.load(open(bo / c / c / "twin" / "result.json"))["r"]
        mine = set()
        for g in tw.get("gaps") or []:
            if g["label"] != "skew" and not g["label"].startswith(PFX):
                continue
            if g["disp"] == "MEASURED":
                mine.add(("GATE", "Ix", str(g["margin"]), "Ix " + g["label"]) if g["margin"] < 0 else
                         ("COVERED", "Ix", str(g["margin"]), "G %s %s" % (g["kind"], g["label"])))
            elif g["disp"] == "GATE":
                mine.add(("GATE", "G", "-1", "G %s %s" % (g["kind"], g["label"])))
            else:
                mine.add(("COVERED", "G", "-", "G %s %s" % (g["kind"], g["label"])))
        theirs = set()
        for ln in open(sd / "verdict.tsv"):
            f = ln.rstrip("\n").split("\t")
            if len(f) >= 4 and f[0] in ("GATE", "COVERED") and f[1] in ("G", "Ix"):
                theirs.add((f[0], f[1], f[2], f[3]))
        for x in sorted(mine - theirs)[:10]:
            diffs.append("%s R4 gap only in B (my mapping): %s" % (c, x))
        for x in sorted(theirs - mine)[:10]:
            diffs.append("%s R4 gap only in sizer verdict.tsv: %s" % (c, x))
        info.append("%s R4 gaps B(mapped) %d sizer %d; gaps is None in B twin: %s" % (c, len(mine), len(theirs), tw.get("gaps") is None))
        rep = (sd / "report.txt").read_text()
        me = re.search(r"audits exit: tighten (\S+), skew (\S+), arb_fork (\S+)", rep)
        if not me or [str(x) for x in tw["rc"]] != list(me.groups()):
            diffs.append("%s R5 exits B twin %s vs sizer %s" % (c, tw["rc"], me.groups() if me else None))
        info.append("%s R5 exits B twin %s min/max per summary: %s" % (c, tw["rc"], re.search(r"audit exits (min \[[^]]*\] max \[[^]]*\])", summ).group(1)))
    # the stop rule, cross-corner, on copies
    td = pathlib.Path(tempfile.mkdtemp(prefix="mycmp_", dir="/tmp/bot/t273/b2/tmp"))
    for c in ("slow", "fast"):
        shutil.copytree(sz / ("rule_" + c), td / ("rule_" + c), symlinks=True)
    subprocess.run([sys.executable, str(land / "research/tools/auto/merge_rules.py"), str(td / "rule"), str(td / "rule_slow"),
                    str(td / "rule_fast")], check=True, stdout=subprocess.DEVNULL)
    nmerge = sum(1 for _ in open(td / "rule" / "negative_sized.tsv")) - 1
    r = subprocess.run([sys.executable, str(land / "research/tools/signoff_size.py"), "--dip-gate", str(td),
                        str(td / "rule" / "negative_sized.tsv"), str(td / "rule" / "dip.tsv")], stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT, text=True)
    if r.returncode != 0:
        with open(td / "rule" / "negative_sized.tsv", "a") as f:
            f.write("J!\t-1\tJ! the join dip gate did not run\tunfixable\n")
    n = sum(1 for ln in open(td / "rule" / "negative_sized.tsv") if ln.strip()) - 1
    info.append("S1 sizer stop rule: merged rows %d, after dip gate %d (dip gate rc %d: %s)" % (nmerge, n, r.returncode, r.stdout.strip().splitlines()[-1][:120] if r.stdout.strip() else ""))
    bclean = bool(re.search(r"so_slow=CLEAN\(.*so_fast=CLEAN\(", tok))
    info.append("S2 B token: %s -> B %s; sizer %s" % (tok, "CLEAN" if bclean else "not CLEAN", "clean 0" if n == 0 else "short %d" % n))
    if bclean != (n == 0):
        diffs.append("S2 DECISION DIFFERS: B %s, sizer n=%d" % (tok, n))
    gs = [int(x) for x in re.findall(r",g(\d+),", tok)]
    if len(gs) == 2 and sum(gs) != n:
        info.append("S2 note: B g_slow + g_fast = %d vs sizer rows %d (a dip row counts at one corner in B, once in the sizer)" % (sum(gs), n))
    bj, sj = bo / "joindip.tsv", td / "jd" / "joindip.tsv"
    if bj.exists() and sj.exists():
        a, b = bj.read_text().splitlines(), sj.read_text().splitlines()
        if a != b:
            diffs.append("S3 joindip tables differ (B %d lines, sizer %d)" % (len(a), len(b)))
        info.append("S3 joindip B %d rows, sizer %d rows, identical %s" % (len(a) - 1, len(b) - 1, a == b))
    else:
        diffs.append("S3 joindip missing: B %s sizer %s" % (bj.exists(), sj.exists()))
    shutil.rmtree(td, ignore_errors=True)
    for x in info:
        print("  " + x)
    for x in diffs[:60]:
        print("  DIFF " + x)
    print("mycmp %s vs %s: %s (%d difference(s))" % (bo, sz, "SAME" if not diffs else "DIFFERENT", len(diffs)))
    return 0 if not diffs else 1


if __name__ == "__main__":
    sys.exit(main())
