#!/usr/bin/env python3
"""p_check.py HIST2 NEW_ROWS ROUTES_DIR -- dynwave PREDICTION P1-P8 / W1-W3 per original part and in total (helper dyncol 12-24).
Old row = dynwave's hist2.tsv (the farm rows the wave replaces; a row run twice takes its LAST request, f20cr), classified by
dynwave's predict_parts.py cls(); new row = the dynrj341b result.txt (rows.py). Prints per-part tables + the row lists."""
import csv, sys, collections, math
H, N, RD = sys.argv[1:4]
PARTS = [("1oma", "om", 1, 35), ("1omb", "om", 36, 275), ("1omc", "om", 276, 385), ("2f20a", "f20", 1, 71),
         ("2f22a+x", "f22", 1, 71), ("3edn22", "edn22", 1, 20), ("3f20b", "f20", 72, 311), ("3f20c", "f20", 312, 551),
         ("3f20d", "f20", 552, 625), ("3f22b", "f22", 72, 311), ("3f22c", "f22", 312, 551), ("3f22d", "f22", 552, 719),
         ("4ompb", "ompb", 1, 84), ("5alta", "alt", 1, 4), ("5altb", "alt", 5, 128)]
def part(rt, n):
    for p, r, a, b in PARTS:
        if r == rt and a <= n <= b: return p
last = {}
for r in csv.DictReader(open(H), delimiter="\t"):
    k = (r["rt"], int(r["task"]))
    if r["status"] == "-" and k in last: continue
    last[k] = r
new = {(r["rt"], int(r["row"])): r for r in csv.DictReader(open(N), delimiter="\t")}
route = {}
for rt in set(p[1] for p in PARTS):
    for l in open("%s/routes_%s.tsv" % (RD, rt)):
        if l.startswith("#") or not l.strip(): continue
        f = l.rstrip("\n").split("\t"); route[(rt, int(f[0]))] = f
def cls(r):
    if r is None: return "none"
    s = r["status"]
    if s == "OK": return "OK" if r["ctl_neg"] not in ("-", "") else "OK-noctl"
    if s in ("-", "no-result"): return "noresult"
    if s == "NO-CHECK": return "NC-" + r["reason"]
    if "passed_at_P/2" in r["ctl_neg"]: return "CF-P/2"
    if "at_P_FAIL" in r["ctl_flip"]: return "CF-atP"
    return "CF-tool"
def fl(x):
    try: return float(x)
    except: return None
def P(x): return None if fl(x) is None else math.ceil(fl(x) / 10) * 10
T = collections.defaultdict(collections.Counter); L = collections.defaultdict(list)
for k in sorted(route):
    rt, n = k; p = part(rt, n); o = last.get(k); w = new[k]; pb = "WRAP38_PORTB=1" in route[k][6]
    oc, nc = cls(o), cls(w); T[p]["rows"] += 1; T[p]["portb"] += pb
    tag = "%s %s row %d %s %s %s %s%s" % (p, rt, n, w["kernel"], w["form"], w["front"], route[k][6], " PORTB" if pb else "")
    if nc == "noresult": T[p]["new-noresult"] += 1; L["noresult"].append(tag); continue
    # P1: old OK (with ctl) rows stay OK
    if oc == "OK":
        T[p]["P1.n"] += 1
        if w["status"] == "OK": T[p]["P1.ok"] += 1
        else:
            T[p]["P1.miss"] += 1
            lower = P(w["sta_meas"]) is not None and P(o["sta_meas"]) is not None and P(w["sta_meas"]) < P(o["sta_meas"])
            L["P1"].append("%s: OK -> %s %s ctl_neg=%s ctl_flip=%s P %s -> %s%s" % (tag, w["status"], w["reason"], w["ctl_neg"], w["ctl_flip"],
                           P(o["sta_meas"]), P(w["sta_meas"]), " (LOWER P)" if lower else ""))
    if oc == "CF-P/2":
        T[p]["P2.n"] += 1; T[p]["P2.stayCF"] += w["status"] == "CONTROL-FAILED"
        if w["status"] != "CONTROL-FAILED": L["P2"].append("%s: CF-P/2 -> %s ctl_neg=%s ctl_flip=%s" % (tag, w["status"], w["ctl_neg"], w["ctl_flip"]))
    if oc == "CF-atP":
        T[p]["P3.n"] += 1; T[p]["P3.ok"] += w["status"] == "OK"
        L["P3"].append("%s: CF-atP -> %s ctl_neg=%s ctl_flip=%s" % (tag, w["status"], w["ctl_neg"], w["ctl_flip"]))
    if oc.startswith("NC-"):
        T[p]["P4.n." + oc] += 1
        L["P4"].append("%s: %s -> %s %s" % (tag, oc, w["status"], w["reason"]))
    if oc == "CF-tool":
        L["P4tool"].append("%s: CF-tool (old ctl_neg=%s ctl_flip=%s) -> %s %s ctl_neg=%s ctl_flip=%s" % (tag, o["ctl_neg"], o["ctl_flip"], w["status"], w["reason"], w["ctl_neg"], w["ctl_flip"]))
    if rt == "om":
        T[p]["P5.n"] += 1
        if w["status"] == "CONTROL-FAILED":
            T[p]["P5.CF"] += 1; T[p]["P5.CF.P/2"] += "passed_at_P/2" in w["ctl_neg"]
            L["P5"].append("%s: %s -> %s ctl_neg=%s ctl_flip=%s" % (tag, oc, w["status"], w["ctl_neg"], w["ctl_flip"]))
        elif w["status"] != "OK": L["P5other"].append("%s: %s -> %s %s" % (tag, oc, w["status"], w["reason"]))
    # P6 fasm
    of, nf = (o or {}).get("fasm_md5", "-"), w["fasm"]
    if of not in ("-", "", None) and nf not in ("-", ""):
        if pb: T[p]["P6.pb.n"] += 1; T[p]["P6.pb.diff"] += of != nf
        else:
            T[p]["P6.npb.n"] += 1; T[p]["P6.npb.same"] += of == nf
            if of != nf: L["P6"].append("%s: fasm %s -> %s" % (tag, of, nf))
        if pb and of == nf: L["P6pbsame"].append("%s: port-B fasm unchanged %s" % (tag, nf))
    else: T[p]["P6.na"] += 1
    # W1 / P8: sta_meas, GLS-check P
    om_, nm = fl((o or {}).get("sta_meas")), fl(w["sta_meas"])
    if om_ is not None and nm is not None:
        T[p]["W1.n"] += 1; d = P(w["sta_meas"]) - P(o["sta_meas"])
        T[p]["W1.move"] += d != 0; T[p]["W1.fall"] += d < 0; T[p]["W1.rise"] += d > 0
        if nm - om_ < -47.05: T[p]["P8.miss"] += 1; L["P8"].append("%s: sta_meas %.1f -> %.1f (%.1f)" % (tag, om_, nm, nm - om_))
        T[p]["P8.min"] = min(T[p].get("P8.min", 0), round(nm - om_, 1))
    # W2 / P7: sign-off P
    for col, key in (("sta_so_slow", "W2s"), ("sta_so_crpr_u", "W2c")):
        a_, b_ = fl((o or {}).get(col)), fl(w[col])
        if a_ is None or b_ is None: continue
        T[p][key + ".n"] += 1; dd = b_ - a_
        if abs(dd) > 0.05:
            T[p][key + ".move"] += 1; T[p][key + (".up" if dd > 0 else ".down")] += 1
            if key == "W2s": L["W2s"].append("%s\t%.1f\t%.1f\t%+.1f\t%s" % (tag, a_, b_, dd, "PB" if pb else ""))
    # W3: carrydi fail-closed
    if w["status"] == "NO-CHECK" and w["reason"] == "GLS-FAILED": L["W3cand"].append(tag)
tot = collections.Counter()
for p, *_ in PARTS: tot.update(T[p])
keys = ["rows", "portb", "new-noresult", "P1.n", "P1.ok", "P1.miss", "P2.n", "P2.stayCF", "P3.n", "P3.ok", "P5.n", "P5.CF", "P5.CF.P/2",
        "P6.npb.n", "P6.npb.same", "P6.pb.n", "P6.pb.diff", "P6.na", "W1.n", "W1.move", "W1.fall", "W1.rise", "P8.miss",
        "W2s.n", "W2s.move", "W2s.up", "W2s.down", "W2c.n", "W2c.move", "W2c.up", "W2c.down"]
print("part\t" + "\t".join(keys) + "\tP8.min")
for p, *_ in PARTS: print(p + "\t" + "\t".join(str(T[p][k]) for k in keys) + "\t%s" % T[p].get("P8.min", 0))
print("ALL\t" + "\t".join(str(tot[k]) for k in keys) + "\t%s" % min(T[p].get("P8.min", 0) for p, *_ in PARTS))
nc = collections.Counter(k for p in T for k in T[p] if k.startswith("P4.n."))
print("P4 old NO-CHECK classes:", {k: sum(T[p][k] for p in T) for k in nc})
for k in ("noresult", "P1", "P2", "P3", "P4", "P4tool", "P5", "P5other", "P6", "P6pbsame", "P8", "W3cand", "W2s"):
    print("== %s (%d)" % (k, len(L[k])))
    for l in L[k]: print("  " + l)
