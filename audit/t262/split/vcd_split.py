#!/usr/bin/env python3
"""T262: in a memtb VCD, every bd_c2n_split instance (scope with a, b, rst, h, q): final (a, b, h, q), the times q and h
disagree for longer than D ps, and q pulses shorter than P ps.  usage: vcd_split.py VCD [D] [P]"""
import sys
from collections import defaultdict
vcd = sys.argv[1]; D = int(sys.argv[2]) if len(sys.argv) > 2 else 300; P = int(sys.argv[3]) if len(sys.argv) > 3 else 400
scope = []; ids = defaultdict(list); sig_of = {}
f = open(vcd)
for line in f:
    t = line.split()
    if not t: continue
    if t[0] == "$scope": scope.append(t[2])
    elif t[0] == "$upscope": scope.pop()
    elif t[0] == "$var":
        name = t[4]; ids[t[3]].append((".".join(scope), name))
    elif t[0] == "$enddefinitions": break
scopes = defaultdict(dict)
for i, lst in ids.items():
    for sc, n in lst:
        scopes[sc][n] = i
inst = {sc: d for sc, d in scopes.items() if all(k in d for k in ("a", "b", "rst", "h", "q")) and sc + ".u" in scopes}
watch = defaultdict(list)
for sc, d in inst.items():
    for k in ("a", "b", "h", "q"): watch[d[k]].append((sc, k))
val = {}; now = 0
hist = defaultdict(list)   # (sc, k) -> [(t, v)]
for line in f:
    line = line.strip()
    if not line: continue
    if line[0] == "#": now = int(line[1:]); continue
    if line[0] in "01xz" and len(line) > 1:
        v, i = line[0], line[1:]
    elif line[0] == "b":
        v, i = line.split()[0][1:], line.split()[1]
    else: continue
    for sc, k in watch.get(i, ()):
        hist[(sc, k)].append((now, v))
print("instances", len(inst), "end", now)
for sc in sorted(inst):
    fin = {k: (hist[(sc, k)][-1][1] if hist[(sc, k)] else "?") for k in ("a", "b", "h", "q")}
    # disagreement intervals of q and h
    ev = sorted([(t, "h", v) for t, v in hist[(sc, "h")]] + [(t, "q", v) for t, v in hist[(sc, "q")]])
    cur = {"h": "x", "q": "x"}; since = None; dis = []
    for t, k, v in ev:
        cur[k] = v
        if cur["h"] != cur["q"]:
            if since is None: since = t
        else:
            if since is not None and t - since > D: dis.append((since, t))
            since = None
    if since is not None and now - since > D: dis.append((since, now))
    qh = hist[(sc, "q")]; pulses = [(qh[j][0], qh[j + 1][0] - qh[j][0], qh[j][1]) for j in range(len(qh) - 1)
                                    if qh[j + 1][0] - qh[j][0] < P and qh[j][0] > 0]
    if dis or pulses or fin["h"] != fin["q"]:
        print(sc, "final", fin, "disagree", dis[:4], "short-q", pulses[:4], "nq", len(qh))
