#!/usr/bin/env python3
"""table_scale.py: one row per complete old/newset pair (corpus rounds, sizer rounds, own routes): lines sized, per band and
merged the lines whose proposal moved (+n longer / -n shorter), negative_sized.tsv rows that differ (margin or fix tag),
verify iterations old/new, CPU user s old/new.  -> stdout (markdown)."""
import re, pathlib, glob
B = pathlib.Path("/tmp/bot/t270/divack3")
def sizes(p):
    return {m.group(1): int(m.group(2)) for m in re.finditer(r"`define\s+(\S+)\s+(\d+)", p.read_text())} if p.exists() else None
def neg(p):
    return {tuple(r[:3]): r[3:] for r in (l.split("\t") for l in p.read_text().splitlines()[1:] if l.strip())} if p.exists() else None
def negm(p):
    return {r[2]: int(r[1]) for r in (l.split("\t") for l in p.read_text().splitlines()[1:] if l.strip())} if p.exists() else None
def it(p):
    m = re.search(r"iterations (\d+)", p.read_text()) if p.exists() else None
    return m.group(1) if m else "-"
def cpu(d):
    t = 0.0
    for f in glob.glob(str(d / "time_*.txt")):
        m = re.search(r"user ([\d.]+)", open(f).read()); t += float(m.group(1)) if m else 0
    return t
pairs = [("corpus usqrt_s1_x2_" + p.parent.parent.name.split("_")[-1], p.parent.parent) for p in sorted(B.glob("runs/usqrt_r?/newset/merge.txt"))]
pairs += [("corpus " + p.parent.parent.name, p.parent.parent) for p in sorted(B.glob("runs/corpus/*/newset/merge.txt"))]
pairs += [("sizer " + p.parent.parent.name, p.parent.parent) for p in sorted(B.glob("runs/sr/*/newset/merge.txt")) if ".claim" not in str(p)]
pairs += [("own " + n, B / "runs" / n) for n in ("dv3", "dv3_m50", "dv3_m154") if (B / "runs" / n / "newset").exists()]
print("| pair | lines | 0.20 moved | 0.31 moved | merged moved | neg margins differ | fix tags differ | verify it 0.20 / 0.31 (old -> new) | CPU user s old / new |")
print("|---|---|---|---|---|---|---|---|---|")
T = dict(pairs=0, lines=0, band=0, merged=0, negm=0, tag=0, cpo=0.0, cpn=0.0)
for lab, d in pairs:
    o, n = d / "old", d / "newset"
    cells = []; nl = 0
    for sub in ("rule_0.20", "rule_0.31", "rule"):
        a, b = sizes(o / sub / "sizes.vh"), sizes(n / sub / "sizes.vh")
        if a is None or b is None: cells.append("n/a"); continue
        nl = max(nl, len(a))
        mv = ["%s %d->%d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), a[k], b[k]) for k in sorted(a) if k in b and a[k] != b[k]]
        cells.append(", ".join(mv) if mv else "0")
        if mv: T["merged" if sub == "rule" else "band"] += len(mv)
    nm = nt = 0
    for sub in ("rule_0.20", "rule_0.31"):
        ma, mb = negm(o / sub / "negative_sized.tsv"), negm(n / sub / "negative_sized.tsv")
        if ma is not None and mb is not None: nm += sum(1 for k in set(ma) | set(mb) if ma.get(k) != mb.get(k))
        ta, tb = neg(o / sub / "negative_sized.tsv"), neg(n / sub / "negative_sized.tsv")
        if ta is not None and tb is not None: nt += sum(1 for k in set(ta) | set(tb) if ta.get(k) != tb.get(k))
    its = "%s->%s / %s->%s" % (it(o / "rule_0.20" / "verify.txt"), it(n / "rule_0.20" / "verify.txt"), it(o / "rule_0.31" / "verify.txt"), it(n / "rule_0.31" / "verify.txt"))
    co, cn = cpu(o), cpu(n)
    T["pairs"] += 1; T["lines"] += nl; T["negm"] += nm; T["tag"] += nt; T["cpo"] += co; T["cpn"] += cn
    print("| %s | %d | %s | %s | %s | %d | %d | %s | %.0f / %.0f |" % (lab, nl, cells[0], cells[1], cells[2], nm, nt, its, co, cn))
print("\nTOTAL pairs %(pairs)d, lines %(lines)d, band-level moves %(band)d, merged moves %(merged)d, negative margins differing %(negm)d, fix tags differing %(tag)d, CPU old %(cpo).0f s new %(cpn).0f s" % T)
