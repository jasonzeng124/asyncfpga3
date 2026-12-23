#!/usr/bin/env python3
"""recount.py RAW_ALL.tsv KT_DIR STALE_LIST -- auditor's recount from the raw farm results.
1. route-level counts (last row per (kernel, seed, form) in the order a, ar, x8; only rule_code 6ad3ba5224b9).
2. for every kernel row of research's table (KT_DIR/kernel_table.tsv) with a pick: the pick's seeds (OK rows of the
   ours tables, KT_DIR/ours_*.tsv, last file wins as research's --ours order) and the raw verdict of each; the
   status the rejudge part implies (my rule: all seeds CLEAN with bits spec/ref -> clean; any judged non-CLEAN -> bad;
   any missing -> none), compared with the table's status; and whether any CLEAN seed rests on a stale xray entry."""
import csv, sys, collections, os

RAW, KT, STALE = sys.argv[1:4]
CODE = "6ad3ba5224b9"
raw = list(csv.DictReader(open(RAW), delimiter="\t"))
order = {"rj_ship_a": 0, "rj_ship_ar": 1, "rj_ship_x8": 2}
raw.sort(key=lambda r: (order[r["req"]], int(r["task"])))
last = {}
for r in raw:
    if r["status"] == "NO-RESULT-DIR":
        continue
    last[(r["kernel_rt"], r["seed_rt"], r["form_rt"])] = r
stale = set(l.split("\t")[0] + "/" + l.split("\t")[1] for l in open(STALE) if l.strip() and not l.startswith("#"))
print("# 1. routes: %d distinct (kernel, seed, form); last-row status counts:" % len(last))
c = collections.Counter((r["status"], r["rule_code"] == CODE) for r in last.values())
for k, v in sorted(c.items()):
    print("#   %s rule_code_ok=%s: %d" % (k[0], k[1], v))
c2 = collections.Counter((r["set_rt"], r["status"]) for r in last.values())
print("#   by set: " + ", ".join("%s %s %d" % (k[0], k[1], v) for k, v in sorted(c2.items())))
cs = collections.Counter(r["status"] for r in last.values() if "%s/%s" % (r["req"], r["task"]) in stale)
print("#   of them judged on a stale (BUILD-code, no FAST_MAX) xray.sdf: %s" % dict(cs))

ours = {}
for f in ("ours_kw_ship.tsv", "ours_x8.tsv", "ours_cmp.tsv", "ours_cpl.tsv"):
    p = os.path.join(KT, f)
    if os.path.exists(p):
        for r in csv.DictReader(open(p), delimiter="\t"):
            if r["status"] == "OK" or (r["kernel"], r["seed"], r["form"]) not in ours:   # a later non-OK row does not hide an OK one
                ours[(r["kernel"], r["seed"], r["form"])] = r
print("\t".join(["kernel", "set", "table_status", "table_rejudge", "pick", "seeds", "my_clean", "my_bad", "my_none",
                 "my_rejudge_part", "consistent", "clean_seeds_on_stale_sdf", "seed_detail"]))
for t in csv.DictReader(open(os.path.join(KT, "kernel_table.tsv")), delimiter="\t"):
    f = t["ours_form"]
    if f in ("", "NA", "-") or t["status"] in ("NO-ROUTE", "REFUSED", "NO-REQUEST"):
        continue
    K = t["kernel"]
    seeds = sorted([(k, s) for (k, s, ff), r in ours.items() if ff == f and r["status"] == "OK" and
                    (k == K or (K == "digitdiv" and k == "digitsum"))], key=lambda x: (x[0], int(x[1])))
    det, nc, nb, nn, st = [], 0, 0, 0, []
    for k, s in seeds:
        r = last.get((k, s, f))
        if r is None:
            nn += 1; det.append("%s/s%s:none" % (k, s)); continue
        ok = r["rule_code"] == CODE
        if ok and r["status"] == "CLEAN" and r["bits"] in ("spec", "ref"):
            nc += 1
            if "%s/%s" % (r["req"], r["task"]) in stale:
                st.append("%s/s%s(%s/%s)" % (k, s, r["req"], r["task"]))
        elif ok:
            nb += 1
        else:
            nn += 1
        det.append("%s/s%s:%s/%s:%s" % (k, s, r["req"], r["task"], r["status"]))
    part = "bad" if nb else ("none" if nn else "clean")
    ts = t["status"]
    cons = ("yes" if (part == "bad" and ts == "NOT-CLEAN") or (part == "clean" and ts in ("CLEAN", "PROVISIONAL")) or
            (part == "none" and ts in ("NOT-CLEAN", "PROVISIONAL")) else "CHECK")
    if ts == "CLEAN" and part != "clean":
        cons = "NO: table CLEAN but rejudge part %s" % part
    print("\t".join([K, t["set"], ts, t["rejudge"], f, str(len(seeds)), str(nc), str(nb), str(nn), part, cons,
                     ",".join(st) or "-", " ".join(det)]))
