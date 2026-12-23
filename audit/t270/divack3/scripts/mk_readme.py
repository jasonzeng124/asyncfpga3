#!/usr/bin/env python3
"""mk_readme.py: README.md from scripts/readme_template.txt + the comparison tables (table_scale.py, ceret_cmp.py, REF checks)."""
import subprocess, re, glob, pathlib, datetime
B = pathlib.Path("/tmp/bot/t270/divack3")
sc = subprocess.run(["python3", str(B / "scripts/table_scale.py")], capture_output=True, text=True).stdout
(B / "runs/table_scale.md").write_text(sc)
tab, tot = sc.split("\n\nTOTAL ")
T = dict(re.findall(r"(pairs|lines|band-level moves|merged moves|negative margins differing|fix tags differing) (\d+)", tot))
cpo, cpn = map(float, re.search(r"CPU old (\d+) s new (\d+) s", tot).groups())
rows = [l for l in tab.splitlines()[2:] if l.startswith("| ")]
real = [r for r in rows if not r.startswith("| own ")]
npm = sum(1 for r in real if r.split("|")[5].strip() not in ("0", "n/a"))
def mv(c): c = c.strip(); return [] if c in ("0", "n/a") else [x.strip() for x in c.split(",")]
rmerged = sum(len(mv(r.split("|")[5])) for r in real)
rbandonly = sum(len([x for x in mv(r.split("|")[3]) + mv(r.split("|")[4]) if x.split()[0] not in [y.split()[0] for y in mv(r.split("|")[5])]]) for r in real)
rlines = sum(int(r.split("|")[2]) for r in real)
npa = sum(1 for r in real if any(c.strip() not in ("0", "n/a") for c in r.split("|")[3:6]))
cdirs = sorted(glob.glob(str(B / "runs/ceret/*")))
cc = subprocess.run(["python3", str(B / "scripts/ceret_cmp.py")] + cdirs, capture_output=True, text=True).stdout
(B / "runs/summary_ceret.txt").write_text(cc)
ct = ["| route | unset == today | rows | longer | shorter | arcs cut | gate today -> fix |", "|---|---|---|---|---|---|---|"]
nr = nl = nrt = nex = 0
for l in cc.splitlines():
    m = re.match(r"(\S+)\s+unset==old (\S+)\s+rows\s+(\d+) longer\s+(\d+) shorter (\d+) rows_only_one_side \d+ cut (\S+) \| gate old (.*?) -> set (.*)$", l)
    if not m: continue
    n, idn, r, lo, sh, cut, go, gs = m.groups()
    ct.append("| %s | %s | %s | %s | %s | %s | %s -> %s |" % (n.replace("sr_", "sizer "), idn, r, lo, sh, cut, go.strip(), gs.strip()))
    nrt += 1; nr += int(r); nl += int(lo)
    if n.startswith("sr_") or n in ("usqrt_r1_corpus", "prime_s1_r1_oldhold"): nex += 1
ref = []
for f in sorted(glob.glob(str(B / "runs/corpus/*/cmp.txt"))):
    m = re.search(r"REF-vs-old TOTAL differences (\d+)", open(f).read()); ref.append(int(m.group(1)) if m else None)
ss = (B / "runs/summary_scale.txt").read_text() if (B / "runs/summary_scale.txt").exists() else ""
for m in re.finditer(r"(\S+) REF-vs-old TOTAL differences (\d+)", ss):
    if not m.group(1).startswith("corpus_") or "usqrt" in m.group(1): ref.append(int(m.group(2)))
refline = ("on %d of %d rounds (corpus and sizer) the old tree's proposals, negative rows and verify counts equal the saved "
           "ones; the exceptions differ only by race_pad.py's R rows, which size_step.sh appends after corner_audit (I do "
           "not run race_pad)." % (sum(1 for x in ref if x == 0), len([x for x in ref if x is not None])))
def norm(p): return re.sub(r"/tmp/bot/t270/divack3/trees/(old|new)", "", re.sub(r"(old|newset)/rule_", "X/rule_", p.read_text()))
nrep = nrepd = 0
for d in [pathlib.Path(x) for x in sorted(glob.glob(str(B / "runs/usqrt_r?")) + glob.glob(str(B / "runs/corpus/*")) + glob.glob(str(B / "runs/sr/*")))
          if not x.endswith(".claim")] + [B / "runs" / n for n in ("dv3", "dv3_m50", "dv3_m154")]:
    for band in ("0.20", "0.31"):
        a1, b1 = d / "old" / ("rule_" + band) / "report.txt", d / "newset" / ("rule_" + band) / "report.txt"
        if a1.exists() and b1.exists() and (d / "newset" / ("time_" + band + ".txt")).exists():
            nrep += 1; nrepd += norm(a1) != norm(b1)
s = (B / "scripts/readme_template.txt").read_text()
rep = {"NOW": datetime.datetime.now(datetime.timezone.utc).strftime("%H:%M"), "REFLINE": refline, "NPAIRS": len(real), "NALL": T["pairs"], "NLINES": rlines,
       "NMERGED": rmerged, "NBAND": rbandonly, "NTAG": T["fix tags differing"],
       "CPU": "user %.0f s today vs %.0f s with the fix (%+.1f %%, on a shared node)" % (cpo, cpn, 100 * (cpn - cpo) / cpo),
       "NCERET": nrt, "CROWS": nr, "CLONGER": nl, "NCERETEX": nex, "SCALE_TABLE": tab.strip(), "SCALE_TOTAL": "TOTAL " + tot.strip(),
       "CERET_TABLE": "\n".join(ct), "NPMERGED": npm, "NREP": nrep, "NREPD": nrepd, "NPANY": npa}
for k, v in rep.items(): s = s.replace("{%s}" % k, str(v))
left = re.findall(r"\{[A-Z_]+\}", s)
(B / "README.md").write_text(s)
print("written; unfilled:", left, "| pairs", T["pairs"], "merged", T["merged moves"], "band", T["band-level moves"], "ceret routes", nrt, "ref", ref)
