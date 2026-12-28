#!/usr/bin/env python3
"""eval_v34c.py CMP_TSV OLD_TABLE NEW_TABLE NEGDIR -- research/data/v34c/PREDICTION.txt's P1-P7 (written 13:20:30Z
12-24, before any v34c result), evaluated by main 2026-12-24 (the script written ~21:10Z, after 247 / 266 rows had landed;
the prediction's wording is not changed here, only read).
CMP_TSV   = cmp_v34c.sh's output (row, kernel form seed, v34c status/clean, v341b=CLEAN(nextpnr8), FASM_EQ/fasm_diff, ratio, why)
OLD_TABLE = the v34.1b table (research/data/v34/table_v341b/kernel_table.tsv)
NEW_TABLE = mk_kernel_table.sh's kernel_table.tsv at v34.1c (collect_v34.py supersedes v34.1b rows by the declared reruns)
NEGDIR    = a tree holding results/v34c*/<task>/rj/negative_{slow,fast}.tsv and auto/neg_*.txt (git archive of the farm's)
Prints one line per P with the numbers, the prediction's range and HOLDS / MISSED / OPEN (rows still missing)."""
import csv, glob, os, re, statistics as st, sys

cmp_tsv, old_t, new_t, negdir = sys.argv[1:5]
N_ROWS = 266
rows = []
for l in open(cmp_tsv):
    f = l.rstrip("\n").split("\t")
    if len(f) < 6 or not f[0].isdigit():
        continue
    m = re.match(r"v341b=([A-Z-]*)\(([0-9a-f]*)\)", f[3])
    kfs = f[1].split()
    rows.append(dict(row=int(f[0]), kernel=kfs[0], form=kfs[1], seed=kfs[2].lstrip("s"), new=f[2], old=m.group(1) if m else "?",
                     onpr=m.group(2) if m else "?", fasm=f[4], ratio=float(f[5]) if f[5] else 0.0, why=f[6] if len(f) > 6 else ""))
n = len(rows)
complete = n >= N_ROWS
state = lambda ok: ("HOLDS" if ok else "MISSED") if complete else ("holds so far" if ok else "MISSED so far")
print("v34c rows in: %d / %d%s" % (n, N_ROWS, "" if complete else "  (OPEN: the verdicts below are interim)"))

# P1: W rows below 0 at either corner, in the final rejudge (rj/negative_*.tsv) or any sizer round (auto/neg_*.txt)
w_neg, files = [], 0
for p in glob.glob(os.path.join(negdir, "results", "v34c*", "*", "rj", "negative_*.tsv")) + \
        glob.glob(os.path.join(negdir, "results", "v34c*", "*", "auto", "neg_*.txt")):
    files += 1
    for r in csv.DictReader(open(p), delimiter="\t"):
        if (r.get("rule") or "").startswith("W"):
            try:
                if float(r.get("margin") or 0) < 0:
                    w_neg.append((p, r.get("key")))
            except ValueError:
                w_neg.append((p, r.get("key")))
print("P1 W rows < 0: %d (in %d negative-row files)  [pred 0]  %s" % (len(w_neg), files, state(len(w_neg) == 0)))
for p, k in w_neg[:5]:
    print("     %s %s" % (p, k))

# P2 / P3: fasm byte-equal by the v34.1b row's nextpnr
def frac(origin):
    s = [r for r in rows if r["onpr"].startswith(origin)]
    e = sum(1 for r in s if r["fasm"] == "FASM_EQ")
    return e, len(s)
e2, n2 = frac("2dc4edc1")
e3, n3 = frac("e5015ac1")
print("P2 m11-origin fasm equal: %d / %d = %.0f %%  [pred >= 90 %%]  %s" % (e2, n2, 100.0 * e2 / max(n2, 1), state(n2 and e2 >= 0.9 * n2)))
print("P3 a21-origin fasm equal: %d / %d = %.0f %%  [pred 50-90 %%]  %s" % (e3, n3, 100.0 * e3 / max(n3, 1), state(n3 and 0.5 * n3 <= e3 <= 0.9 * n3)))

# tables
def table(p):
    return {r["kernel"]: r for r in csv.DictReader(open(p), delimiter="\t")}
O, Nw = table(old_t), table(new_t)
def fig(r):
    try:
        return float(r["ours_smax_ns"])
    except (KeyError, ValueError, TypeError):
        return None
def ratio(k):
    o, w = O.get(k), Nw.get(k)
    if not o or not w or fig(o) is None or fig(w) is None:
        return None, (o or {}).get("ours_form"), (w or {}).get("ours_form")
    return fig(w) / fig(o), o["ours_form"], w["ours_form"]

# P4
for k, lo, hi in (("test_memory_10", 0.84, 0.94), ("test_memory_18", 0.80, 0.88)):
    r, fo, fw = ratio(k)
    print("P4 %s kernel figure v34c / v34.1b: %s (forms %s -> %s)  [pred %.2f-%.2f]  %s" % (
        k, "%.3f" % r if r else "NA", fo, fw, lo, hi, state(r is not None and lo <= r <= hi)))

# P5: crcu8 controls under part 2 on >= 2 of 3 forms; crcu8 gets a pick; modul64 s2 likewise
cr = [r for r in rows if r["kernel"] == "crcu8"]
ok_forms = sorted({r["form"] for r in cr if not r["new"].startswith("CONTROL-FAILED")})
# the pick is v34_picks.tsv's (beside NEW_TABLE: mk_kernel_table.sh writes both); the table row stays WAITING until the
# pick's seeds 2-5 are routed (wave 2 had no crcu8 rows: at v34.1b it had no pick)
crc_pick = "NA"
pk = os.path.join(os.path.dirname(new_t), "v34_picks.tsv")
if os.path.exists(pk):
    for l in open(pk):
        f = l.rstrip("\n").split("\t")
        if f[0] == "crcu8" and len(f) > 3:
            crc_pick = f[3]
mod2 = [r["new"] for r in rows if r["kernel"] == "modul64" and r["seed"] == "2"]
print("P5 crcu8 forms whose control passes: %s (rows %s); crcu8 pick (v34_picks.tsv) %s; modul64 s2 %s  [pred >= 2 of 3, a pick, modul64 s2 ok]  %s" % (
    ",".join(ok_forms) or "-", " ".join("%s/s%s:%s" % (r["form"], r["seed"], r["new"]) for r in cr), crc_pick, mod2 or "NA",
    state(len(ok_forms) >= 2 and crc_pick not in ("NA", "-", "") and mod2 and not mod2[0].startswith("CONTROL-FAILED"))))

# P6: CLEAN rows >= v34.1b's on the same lines minus 2
both = [r for r in rows if r["old"] in ("CLEAN", "NOT-CLEAN")]
cn = sum(1 for r in both if r["new"].endswith("/CLEAN"))
co = sum(1 for r in both if r["old"] == "CLEAN")
reg = [r for r in both if r["old"] == "CLEAN" and not r["new"].endswith("/CLEAN")]
print("P6 CLEAN v34c %d vs v34.1b %d on the same %d lines; CLEAN -> not: %d  [pred >= v34.1b - 2]  %s" % (
    cn, co, len(both), len(reg), state(cn >= co - 2)))
for r in reg[:8]:
    print("     regression row %d %s %s s%s %s" % (r["row"], r["kernel"], r["form"], r["seed"], r["new"]))

# P7: every other kernel's table figure within +-3 % of v34.1b's, median |change| < 1 %
oth = []
for k in sorted(set(O) & set(Nw)):
    if k in ("test_memory_10", "test_memory_18", "crcu8", "modul64"):
        continue
    r, fo, fw = ratio(k)
    if r is None:
        continue
    oth.append((k, r, fo, fw))
out = [(k, r, fo, fw) for k, r, fo, fw in oth if abs(r - 1) > 0.03]
med = st.median(abs(r - 1) for _, r, _, _ in oth) if oth else float("nan")
print("P7 other kernels with a figure on both sides: %d; outside +-3 %%: %d; median |change| %.2f %%  [pred 0 outside, median < 1 %%]  %s" % (
    len(oth), len(out), 100 * med, state(not out and med < 0.01)))
for k, r, fo, fw in sorted(out, key=lambda x: -abs(x[1] - 1)):
    print("     %s %.3f (form %s -> %s)" % (k, r, fo, fw))
