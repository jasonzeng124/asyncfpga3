#!/usr/bin/env python3
"""replay.py PMARK AUTODIR [WORK] -- every P comparison an AUTO_CKPT=1 auto_size.sh run made (its log.txt), replayed with
the fixed comparison (research/tools/auto/pmark.py) on the stack memos the run left in AUTODIR (stk_KEY_g_check.txt.txt,
stk_KEY_g_nodes.tsv.txt, stk_KEY_bench.txt, stk_KEY_line.txt: the graph files and BENCHRES lines each stack left).
Per comparison: the two P's (from the log), the old decision (the log's next line), the fixed one, SAME / CHANGED.
Read-only on AUTODIR; graph dirs rebuilt under WORK (default /tmp/bot/tmp/pmarker/replay/<basename>)."""
import os, re, subprocess, sys
PM, A = sys.argv[1], sys.argv[2]
W = sys.argv[3] if len(sys.argv) > 3 else "/tmp/bot/tmp/pmarker/replay/" + os.path.basename(A.rstrip("/"))
os.makedirs(W, exist_ok=True)
log = [l.rstrip("\n") for l in open(os.path.join(A, "log.txt"))]
cur = {}      # it -> the memo key of its last stack
recs = {}     # tag -> record file

def record(tag, key):
    g = os.path.join(W, "g_" + key); os.makedirs(g, exist_ok=True)
    for src, dst in (("g_check.txt.txt", "check.txt"), ("g_nodes.tsv.txt", "nodes.tsv")):
        s = os.path.join(A, "stk_%s_%s" % (key, src))
        if os.path.exists(s):
            open(os.path.join(g, dst), "w").write(open(s).read())
    b = os.path.join(A, "stk_%s_bench.txt" % key)
    if os.path.exists(b):
        open(os.path.join(g, "benchres.txt"), "w").write("".join(re.sub(r"sig=[0-9a-f]* ", "", l) for l in open(b)))
    lf = os.path.join(A, "stk_%s_line.txt" % key)
    r = subprocess.run([sys.executable, PM, "rec", g, lf], capture_output=True, text=True).stdout
    f = os.path.join(W, "pm_%s.txt" % tag); open(f, "w").write(r)
    recs[tag] = f
    return r.strip()

def cmpr(new, base, pn, pb, what):
    p = subprocess.run([sys.executable, PM, "cmp", recs.get(new, "/nonexistent"), recs.get(base, "/nonexistent"), pn, pb, what],
                       capture_output=True, text=True)
    return {10: "lower", 11: "not lower"}.get(p.returncode, "FAILED rc %d" % p.returncode), p.stdout.strip()

ptag = {}
n = same = 0
for k, l in enumerate(log):
    nxt = log[k + 1] if k + 1 < len(log) else ""
    m = re.match(r"ckpt: it (\S+) stack (?:memo (\w+) written|from memo (\w+))", l)
    if m:
        cur[m.group(1)] = m.group(2) or m.group(3); continue
    m = re.match(r"final it (\S+) untrimmed ", l)
    if m and m.group(1) in cur:
        i = m.group(1); print("rec %s_untrimmed: %s" % (i, record(i + "_untrimmed", cur[i]))); ptag[i] = i + "_untrimmed"; continue
    m = re.match(r"final it (\S+) after the trim-back ", l)
    if m and m.group(1) in cur:
        i = m.group(1); print("rec %s_tb: %s" % (i, record(i + "_tb", cur[i]))); ptag[i] = i + "_tb"; continue
    m = re.match(r"trim: it (\S+) round (\d+): P=(\d+) \(before the round: (\d+)\)", l)
    if m:
        i, r, pn, pb = m.groups(); t = "%s_r%s" % (i, r)
        print("rec %s: %s" % (t, record(t, cur[i])))
        old = "not lower" if re.match(r"trim: it %s round \d+ bought nothing" % i, nxt) else "lower"
        new, line = cmpr(t, ptag.get(i, ""), pn, pb, "trim: it %s round %s:" % (i, r))
        n += 1; same += old == new
        print("CMP trim it %s round %s: P %s vs %s: old %s, fixed %s: %s\n    %s" % (i, r, pn, pb, old, new, "SAME" if old == new else "CHANGED", line))
        if new == "lower": ptag[i] = t
        continue
    m = re.match(r"final it (\S+) \S+ \S+ P=", l)
    if m and m.group(1) in cur:
        i = m.group(1); print("rec %s: %s" % (i, record(i, cur[i]))); continue
    m = re.match(r"search: \S+_(\d+) \(.*\) P=(\d+) vs \S+_(\d+) P=(\d+)$", l)
    if m:
        j, pn, x, pb = m.groups()
        old = "not lower" if re.match(r"search: ships \S+ \(P not lower\)", nxt) else "lower"
        new, line = cmpr(j, x, pn, pb, "search:")
        n += 1; same += old == new
        print("CMP search it %s vs it %s: P %s vs %s: old %s, fixed %s: %s\n    %s" % (j, x, pn, pb, old, new, "SAME" if old == new else "CHANGED", line))
print("SUMMARY %s: %d comparison(s), %d SAME, %d CHANGED" % (A, n, same, n - same))
