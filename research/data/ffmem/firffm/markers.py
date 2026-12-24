#!/usr/bin/env python3
"""markers.py WORK [NET...] -- what eventgraph.py's auto marker (research/tools/eventgraph/eventgraph.py build(), marker
"auto") sees in one full-stack run (WORK: netlist_baked.v, nets.map, dump.vcd): for every kernel request net
(bridge_i.udut.*_req, not a memory port's, host mem_busy windows excluded, >= 20 rises) the longest run of identical rise
intervals and the mode interval; the auto marker is the net with the longest run, ties to the smaller mode. Prints the top
nets, then for each NET given (or the top inner / outer candidates) its rise intervals grouped by runs, so a reader sees
whether the inner loop's trips are equal and where they are not. Read-only; imports trace.py from the repo given by
$REPO (default the arm worktree)."""
import sys, os, bisect, collections
REPO = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")
sys.path.insert(0, os.path.join(REPO, "research/tools/itercost"))
from trace import Net, load_vcd  # noqa: E402

W = sys.argv[1]
N = Net(W, os.path.join(REPO, "cells/gls/prims.v"))
ev = load_vcd(W + "/dump.vcd")
busy = []
mb = N.inv.get("bridge_i.mem_busy")
if mb in ev:
    t1 = None
    for t, c in ev[mb]:
        if c != "0" and t1 is None: t1 = t
        elif c == "0" and t1 is not None: busy.append((t1, t)); t1 = None
    if t1 is not None: busy.append((t1, float("inf")))
bstart = [b[0] for b in busy]


def kernel_rises(e):
    out = []
    for t, c in e:
        if c != "1": continue
        i = bisect.bisect_right(bstart, t) - 1
        if i < 0 or t >= busy[i][1]: out.append(t)
    return out


rows = []
for n, e in ev.items():
    nm = N.name.get(n, n)
    if not (nm.startswith("bridge_i.udut.") and nm.endswith("_req")): continue
    if "_uport." in nm or ".uport." in nm: continue
    r = kernel_rises(e)
    if len(r) < 20: continue
    d = [b - a for a, b in zip(r, r[1:])]
    run = cur = 1
    for x, y in zip(d, d[1:]):
        cur = cur + 1 if x == y else 1; run = max(run, cur)
    mode, mc = collections.Counter(d).most_common(1)[0]
    rows.append(((run, -mode), nm, len(r), run, mode, mc, d))
rows.sort(reverse=True)
print("host mem_busy windows: %d" % len(busy))
print("%-60s %6s %5s %9s %6s" % ("net (auto-marker order: longest run, then smaller mode)", "rises", "run", "mode_ps", "n_mode"))
for k, nm, nr, run, mode, mc, d in rows[:25]:
    print("%-60s %6d %5d %9d %6d" % (nm[len("bridge_i.udut."):], nr, run, mode, mc))
print("auto marker would be: %s" % rows[0][1])
want = sys.argv[2:] or [rows[0][1]] + [r[1] for r in rows if r[4] < rows[0][4] / 5][:1]
for w in want:
    r = next((x for x in rows if x[1] == w or x[1].endswith("." + w)), None)
    if not r: print("no row for", w); continue
    d = r[6]
    # run-length encode the interval sequence, first 400 intervals
    rl = []
    for x in d[:400]:
        if rl and rl[-1][0] == x: rl[-1][1] += 1
        else: rl.append([x, 1])
    print("\n%s: %d rises; intervals (ps x count), first 400:" % (r[1], r[2]))
    print("  " + "  ".join("%dx%d" % (a, b) for a, b in rl[:120]))
    c = collections.Counter(d)
    print("  most common: " + ", ".join("%d ps x%d" % kv for kv in c.most_common(8)))
