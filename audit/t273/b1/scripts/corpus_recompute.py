#!/usr/bin/env python3
"""corpus_recompute.py DATA -- auditor helper b1 (T273 B1-5): recompute research's v2_corpus_table.txt (ixrow_v2/data)
from the per-arm verdict TSVs it cites (rj/rjN_{head,v2}_verdict_B.tsv, verdicts/<name>_{head|s4,hv2|s4v2}_B.tsv), then
diff every table row (HEAD margin, v2 margin, v2 status, check passed / fell back) against the recomputed one.
My own parse: the verdict header line and the Ix rows (status, rule, margin, key, why) of each TSV."""
import os, re, sys
D = sys.argv[1]

def load(p):
    rows, head = {}, None
    for l in open(p):
        l = l.rstrip("\n")
        if l.startswith("# verdict"):
            head = l
            continue
        f = l.split("\t")
        if len(f) >= 5 and f[1] == "Ix":
            key = f[3].split()[-1].replace("bridge_i.udut.", "")
            rows[key] = (f[0], int(f[2]) if f[2].lstrip("-").isdigit() else None, f[4])
    return head, rows

def short(why):
    if "chains wait at every step" in why:
        return "check passed"
    if "FELL BACK" in why:
        at = re.findall(r"(rise|fall) leg enters bridge_i\.udut\.([^/]*)/", why)
        nw = re.findall(r"(rise|fall) leg: no walk", why)
        return "fell back: " + ", ".join("%s at %s" % (e, c.split(".")[-1].split("$")[0]) for e, c in at) + \
            (" " + ",".join(e + " no-walk" for e in nw) if nw else "")
    return why[:40]

PAIRS = [("rj_ship_a 136", "rj/rj136_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 97", "rj/rj97_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 179", "rj/rj179_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 155", "rj/rj155_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 210", "rj/rj210_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 211", "rj/rj211_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 212", "rj/rj212_%s_verdict_%s.tsv", "head", "v2"),
         ("rj_ship_a 213", "rj/rj213_%s_verdict_%s.tsv", "head", "v2"),
         ("v33b 9", "verdicts/q4_prime_v33b_%s_%s.tsv", "head", "hv2"),
         ("fofall_a1 106", "verdicts/q4_sqrtsub_%s_%s.tsv", "s4", "s4v2"),
         ("fofall_a1 178", "verdicts/q4_usqrt_%s_%s.tsv", "s4", "s4v2"),
         ("fofall_a1 66", "verdicts/q4_ipow_%s_%s.tsv", "s4", "s4v2"),
         ("fofall_a1 42", "verdicts/q4_digitsum_%s_%s.tsv", "s4", "s4v2"),
         ("fofall_a2 170", "verdicts/fof170_prime_%s_%s.tsv", "head", "hv2"),
         ("rulefast R1-built if_loop_3", "verdicts/q4_il3_R1_%s_%s.tsv", "head", "hv2")]

# the table: '## <section>' then 'band B: ...' then rows '  key  hm GATE -> vm STATUS note'
table = {}
sec = band = None
for l in open(os.path.join(D, "v2_corpus_table.txt")):
    if l.startswith("## "):
        sec = l[3:].strip(); continue
    m = re.match(r"band (\S+): HEAD (NOT CLEAN|CLEAN) -> v2 (NOT CLEAN|CLEAN)", l)
    if m:
        band = m.group(1); table[(sec, band, "_verdict")] = (m.group(2), m.group(3)); continue
    m = re.match(r"\s+(\S+)\s+(-?\d+) (\S+)\s+->\s+(-?\d+) (\S+)\s+(.*)$", l)
    if m and sec:
        table[(sec, band, m.group(1))] = (int(m.group(2)), int(m.group(4)), m.group(5), m.group(6).strip())

bad = n = 0
for name, pat, a, b in PAIRS:
    secs = [s for s in {k[0] for k in table} if s.startswith(name)]
    if not secs:
        print("%s: no table section" % name); continue
    sec = secs[0]
    for band in ("0.20", "0.31"):
        pa, pb = os.path.join(D, pat % (a, band)), os.path.join(D, pat % (b, band))
        if not (os.path.exists(pa) and os.path.exists(pb)):
            print("%s %s: missing %s" % (name, band, pa if not os.path.exists(pa) else pb)); continue
        ha, ra = load(pa); hb, rb = load(pb)
        va = "NOT CLEAN" if "NOT CLEAN" in ha else "CLEAN"; vb = "NOT CLEAN" if "NOT CLEAN" in hb else "CLEAN"
        tv = table.get((sec, band, "_verdict"))
        ok = tv == (va, vb); bad += not ok; n += 1
        print("%-30s %s verdict %s -> %s   table %s   %s" % (name, band, va, vb, tv, "OK" if ok else "DIFF"))
        neg = sorted(k for k, v in ra.items() if v[1] is not None and v[1] < 0)
        tk = sorted(k[2] for k in table if k[0] == sec and k[1] == band and k[2] != "_verdict")
        for k in sorted(set(neg) | set(tk)):
            hm = ra.get(k, (None, None, ""))[1]; vs, vm, vw = rb.get(k, ("-", None, ""))
            t = table.get((sec, band, k))
            mine = (hm, vm, vs, short(vw))
            ok = t is not None and t[0] == hm and t[1] == vm and t[2] == vs and t[3].split(":")[0] == short(vw).split(":")[0]
            bad += not ok; n += 1
            print("   %-46s mine HEAD %7s -> v2 %7s %-8s %-40s | table %s %s" % (k, hm, vm, vs, short(vw)[:40],
                  t[:3] if t else None, "OK" if ok else "DIFF"))
print("compared %d items, %d differ" % (n, bad))
