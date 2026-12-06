"""gain.py SIZERDIR...: for every line that grew between round r and r+1 of an in-place sizer run, the delay it gained
to each of its sinks (slow-corner minimum, xray_delay's arcs.tsv) against its own elements' cost before the edit
(IO + the IC into it, median over g[1..]): the exit hop's change is what the placement of the new element gives back."""
import collections, glob, os, re, statistics, sys
RX = re.compile(r"^(.*)\.chain\.g\[(\d+)\]\.u/(A\d|O6)$")
def load(p):
    lines = collections.defaultdict(lambda: {"io": {}, "ic": {}, "exit": {}, "entry": None})
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if f[0] not in ("IC", "IO"): continue
        s, d, v = f[1], f[2], int(f[6])
        ms, md = RX.match(s), RX.match(d)
        if f[0] == "IO" and ms:
            lines[ms.group(1)]["io"][int(ms.group(2))] = v
        elif f[0] == "IC":
            if ms and md and ms.group(1) == md.group(1):
                lines[md.group(1)]["ic"][int(md.group(2))] = v
            elif ms and not md:
                lines[ms.group(1)]["exit"].setdefault(int(ms.group(2)), {})[d] = v
            elif md and not ms and md.group(2) == "0":
                lines[md.group(1)]["entry"] = v
    return lines
def delay(L):
    n = max(L["io"]) + 1 if L["io"] else 0
    if n == 0 or (n - 1) not in L["exit"] or L["entry"] is None: return None, None, None
    body = L["entry"] + sum(L["io"].values()) + sum(L["ic"].get(k, 0) for k in range(1, n))
    ex = L["exit"][n - 1]
    el = [L["io"][k] + L["ic"][k] for k in range(1, n) if k in L["ic"] and k in L["io"]]
    return n, {s: body + v for s, v in ex.items()}, (statistics.median(el) if el else None)
