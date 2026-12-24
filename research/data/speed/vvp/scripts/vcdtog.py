#!/usr/bin/env python3
# vcdtog.py DUMP.VCD [TOP] -- value changes per signal (after the initial $dumpvars), top signals and per-scope-prefix sums
import sys, collections
f = open(sys.argv[1], errors="replace")
scope, names = [], collections.defaultdict(list)
for l in f:
    if l.startswith("$scope"):
        scope.append(l.split()[2])
    elif l.startswith("$upscope"):
        scope.pop()
    elif l.startswith("$var"):
        p = l.split(); names[p[3]].append(".".join(scope + [p[4]]))
    elif l.startswith("$enddefinitions"):
        break
cnt = collections.Counter(); t = None; ntimes = 0; indump = False; tcount = collections.Counter()
for l in f:
    c = l[0]
    if c == "#":
        t = int(l[1:]); ntimes += 1; continue
    if c == "$":
        indump = l.startswith("$dumpvars") or (indump and not l.startswith("$end"))
        continue
    if indump: continue
    if c in "01xzXZ":
        cnt[l[1:].strip()] += 1; tcount[t] += 1
    elif c in "bBrR":
        cnt[l.split()[1]] += 1; tcount[t] += 1
tot = sum(cnt.values())
print("changes %d on %d ids, %d time points" % (tot, len(cnt), ntimes))
top = int(sys.argv[2]) if len(sys.argv) > 2 else 40
for k, v in cnt.most_common(top):
    print("%8d  %s" % (v, names[k][0] + ("  (+%d aliases)" % (len(names[k]) - 1) if len(names[k]) > 1 else "")))
# by module-instance leaf type: last two path components stripped
agg = collections.Counter()
for k, v in cnt.items():
    n = names[k][0].split(".")
    agg[n[-1]] += v
print("-- by signal leaf name")
for k, v in agg.most_common(25): print("%8d  %s" % (v, k))
