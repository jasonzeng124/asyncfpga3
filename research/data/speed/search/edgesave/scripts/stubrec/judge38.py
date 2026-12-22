#!/usr/bin/env python3
"""record stub of judge38.py (edgesave): the JUDGE line of the recorded row of the log's (period, META_SEED); --flip J:
the line a working judge prints on a passing run (FAIL, right = calls - 1, call J listed)."""
import os, re, sys
a = sys.argv[1:]
log = a[0]
m = re.match(r"stub log (\d+) (\d+)", open(log).read())
p, ms = m.group(1), m.group(2)
row = None
for l in open(os.environ["STUB_REC"]):
    f = l.rstrip("\n").split("\t")
    if f[0] == p and f[1] == ms:
        row = f; break
if row is None:
    row = [p, ms, "FAIL", "1", "0", "0", "0", "0", "0", "0", "0", "1", "0"]
n = int(row[3])
if "--flip" in a:
    fj = a[a.index("--flip") + 1]
    print("JUDGE fclk_ps=%s calls=%d right=%d wrong_result=1 wrong_cycles=0 hang=0 echo_bad=0 collision=0 wrong_array=0 ran=%d aborted=0 VERDICT FAIL (--flip %s)" % (p, n, n - 1, n, fj))
    print("  call %s args=-: stub" % fj)
else:
    print("JUDGE fclk_ps=%s calls=%s right=%s wrong_result=%s wrong_cycles=%s hang=%s echo_bad=%s collision=%s wrong_array=%s ran=%s aborted=0 VERDICT %s" % (
        p, row[3], row[4], row[5], row[6], row[7], row[8], row[9], row[10], row[11], row[2]))
