#!/usr/bin/env python3
"""routed_scan.py SDF [ROUTED_JSON] -- the (M)-site scan of corner_audit.ack_cut() (divack.patch) on a ROUTE's own
rule graph (tighten.routed_graph: SDF arcs, false arcs cut, storage = LUT feedback), for every link / pipe-stage C node,
with NO restriction on the entered cell kind: arcs from L's own pins (reached from c without crossing storage) into a
pin outside L that reaches one of L's latch D pins without crossing storage.  Prints one line per C node with a site,
then a summary.  The tighten / corner_audit modules are imported read-only from the helper's worktree."""
import os, re, sys, pathlib, collections
W = "/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/wt"
sdf = pathlib.Path(sys.argv[1])
sys.argv = ["tighten.py", str(sdf)]
sys.path.insert(0, W + "/cells/verify")
import tighten as T
edges, back, stops = T.routed_graph(sdf)
RE_CNODE = re.compile(r"^(?P<l>.+)\.ctl\.(?:u\.u|ub)/O6$")
n = hit = 0
for c in sorted(s for s in stops if RE_CNODE.match(s)):
    link = RE_CNODE.match(c).group("l")
    n += 1
    own = lambda p: T.pin_split(p)[0] == link or T.pin_split(p)[0].startswith(link + ".")
    enables = T.latch_enables(edges, c)
    if not enables:
        continue
    en_pins = {p for p, _ in enables}
    insts = {T.pin_split(p)[0] for p in en_pins}
    dpins = set(T.latch_data_pins(back, insts, en_pins))
    cone, stack = set(), list(dpins)
    while stack:
        x = stack.pop()
        for u in back.get(x, ()):
            if u not in cone:
                cone.add(u)
                if u not in stops:
                    stack.append(u)
    reach, stack, entries = {c}, [c], []
    while stack:
        u = stack.pop()
        for d, _ in edges.get(u, ()):
            if own(d):
                if d not in reach and d not in stops:
                    reach.add(d)
                    stack.append(d)
            elif d in cone or d in dpins:
                entries.append((u, d))
    if entries:
        hit += 1
        print("SITE %s: %s" % (link, sorted({(u, d) for u, d in entries})[:6]))
print("SUMMARY %s: %d link C nodes, %d with an (M) site" % (sdf, n, hit))
