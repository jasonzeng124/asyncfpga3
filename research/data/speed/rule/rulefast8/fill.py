"""fill.py REPORT RUNSDIR -- put the current tables into REPORT.md's placeholders (run again to refresh: it rewrites the
sections between the markers it leaves)."""
import sys, subprocess, re, os
p, R = sys.argv[1], sys.argv[2]
s = open(p).read()
rows = [f"{R}/rows_c{t}.tsv" for t in (1, 2, 3, 5) if os.path.exists(f"{R}/rows_c{t}.tsv")]
cpu = subprocess.run([sys.executable, "/tmp/bot/rule_c/scr/cputab2.py"] + rows, capture_output=True, text=True).stdout.strip()
ke = []
if os.path.exists(f"{R}/rows_ke.tsv"):
    for l in open(f"{R}/rows_ke.tsv"):
        c = l.rstrip("\n").split("\t")
        ke.append(f"| {c[0]} | {c[1]} | {c[2]} -> {c[3]} | {c[6] if len(c) > 6 else ''} |")
ket = "| input | v3 vs v3 + c | CPU v3 -> v3 + c (s) | ke_rule's last line (v3 + c) |\n|---|---|---|---|\n" + "\n".join(ke)
rep = []
for f in rows[2:]:
    for l in open(f):
        c = l.rstrip("\n").split("\t")
        rep.append(f"{c[0]} {c[1]} ({c[8]}): {c[2].split('(')[0]} vs v3, {c[3].split('(')[0]} vs old")
def put(s, tag, txt):
    a, b = f"<!--{tag}-->", f"<!--/{tag}-->"
    if a in s:
        return re.sub(re.escape(a) + ".*?" + re.escape(b), lambda m: a + txt + b, s, flags=re.S)
    return s.replace(tag, a + txt + b, 1)
s = put(s, "CPU_TABLE", "\n" + cpu + "\n")
s = put(s, "KE_ROWS", "\n" + ket + "\n")
s = put(s, "HORNER_REPEAT", "; ".join(rep) if rep else "none")
s = put(s, "KE_N", str(len(ke)) + " of the 5")
open(p, "w").write(s)
print(cpu); print(ket); print(rep)
