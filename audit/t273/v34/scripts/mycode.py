#!/usr/bin/env python3
"""mycode.py REPO [--collate C|en_US.UTF-8] [--rule-corners-line on|off] -- my own recomputation of rule_code.sh's
rule_code: sha1(first 12) over "<path> <blob sha1>" lines (RULE_PATHS read from REPO's rule_code.sh: dirs -> git ls-files
(tracked + untracked non-ignored, minus __pycache__/.pyc), files as is), sorted unique under the given collation, then
"rule()+race_check() <md5 16>" of auto_size.sh's RULE_CORNERS= line(s) + rule() + race_check() bodies (file order).
Blob ids computed here (sha1 of 'blob N\\0' + bytes), not by git hash-object."""
import hashlib, locale, os, re, subprocess, sys, functools
R = sys.argv[1]
col = sys.argv[sys.argv.index("--collate") + 1] if "--collate" in sys.argv else "C"
rcl = (sys.argv[sys.argv.index("--rule-corners-line") + 1] if "--rule-corners-line" in sys.argv else "on") == "on"
src = open(os.path.join(R, "research/tools/static/rule_code.sh")).read()
m = re.search(r'RULE_PATHS="([^"]*)"', src); paths = m.group(1).split()
def git(*a):
    return subprocess.run(["git", "-C", R] + list(a), capture_output=True, text=True, check=True).stdout.splitlines()
lines = []
for p in paths:
    fp = os.path.join(R, p)
    if os.path.isdir(fp):
        fl = git("ls-files", "--", p) + git("ls-files", "--others", "--exclude-standard", "--", p)
        fl = [f for f in fl if "__pycache__" not in f and not f.endswith(".pyc")]
        lines += fl
    elif os.path.isfile(fp):
        lines.append(p)
    else:
        lines.append(p + " MISSING")
if col == "C":
    uniq = sorted(set(lines), key=lambda s: s.encode())
else:
    locale.setlocale(locale.LC_COLLATE, col)
    # sort -u: order by strcoll, drop lines that collate EQUAL to the previous one
    srt = sorted(lines, key=functools.cmp_to_key(locale.strcoll))
    uniq = []
    for s in srt:
        if not uniq or locale.strcoll(uniq[-1], s) != 0:
            uniq.append(s)
out = []
for l in uniq:
    f, _, x = l.partition(" ")
    if x:
        out.append(f + " MISSING"); continue
    b = open(os.path.join(R, f), "rb").read()
    out.append("%s %s" % (f, hashlib.sha1(b"blob %d\0" % len(b) + b).hexdigest()))
L = "\n".join(out)
a = open(os.path.join(R, "research/tools/auto/auto_size.sh")).read().split("\n")
sel, inr = [], None
for ln in a:
    if inr:
        sel.append(ln)
        if re.match(r"^}", ln): inr = None
        continue
    if rcl and re.match(r"^RULE_CORNERS=", ln): sel.append(ln)
    if re.match(r"^rule\(\) \{", ln) or re.match(r"^race_check\(\) \{", ln):
        sel.append(ln); inr = True
FN = hashlib.md5(("\n".join(sel) + "\n").encode()).hexdigest()[:16]
ID = hashlib.sha1((L + "\n" + "rule()+race_check() " + FN + "\n").encode()).hexdigest()[:12]
print("my_rule_code=%s collate=%s rule_corners_line=%s files=%d fn=%s" % (ID, col, rcl, len(out), FN))
