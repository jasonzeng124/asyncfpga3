#!/usr/bin/env python3
# vcdclass.py DUMP.VCD NETLIST -- value changes (after the initial dump) per model construct: the cell type of the
# instance a signal lives in (ICBUF / SLICE_LUTX / CARRY4 / SELMUX2_1 / SLICE_FFX ...) and the signal's role there;
# a signal aliased to several scopes counts once, at its deepest (innermost) name
import sys, collections, re
ctype = {}
for l in open(sys.argv[2]):
    m = re.match(r"\s+(\w+)\s+(?:#\(.*\)\s+)?(\w+)\s*\(", l)
    if m: ctype[m.group(2)] = m.group(1)
f = open(sys.argv[1], errors="replace")
scope, names = [], collections.defaultdict(list)
for l in f:
    if l.startswith("$scope"): scope.append(l.split()[2])
    elif l.startswith("$upscope"): scope.pop()
    elif l.startswith("$var"):
        p = l.split()
        if p[1] in ("parameter",): continue
        names[p[3]].append(scope[:] + [p[4]])
    elif l.startswith("$enddefinitions"): break
def cls(path):
    if len(path) < 3: return "bench " + ".".join(path)
    if len(path) == 3: return "net (top-level wire)" if path[1] == "dut" else "bench " + path[1]
    inst = path[2]; t = ctype.get(inst, "?")
    inner = path[3:-1]; sig = path[-1]
    if t == "SLICE_LUTX":
        sub = [x for x in inner if x not in ("g_lut", "u")]
        return "LUT " + (sub[0] if sub else "") + "." + sig if sub else "LUT ." + sig
    if inner: return "%s %s.%s" % (t, inner[0][:3], sig)
    return "%s .%s" % (t, sig)
cnt = collections.Counter(); t = 0; indump = False
lab = {k: cls(max(v, key=len)) for k, v in names.items()}
for l in f:
    c = l[0]
    if c == "#": continue
    if c == "$":
        indump = l.startswith("$dumpvars") or (indump and not l.startswith("$end")); continue
    if indump: continue
    if c in "01xz": k = l[1:].strip()
    elif c in "bBrR": k = l.split()[1]
    else: continue
    if k in lab: cnt[lab[k]] += 1
tot = sum(cnt.values()); print("changes %d" % tot)
for k, v in cnt.most_common(40): print("%9d %5.1f%%  %s" % (v, 100.0 * v / tot, k))
