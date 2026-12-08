#!/usr/bin/env python3
"""T259: MIRS -- "merge inputs reached from one fork, without storage": the class of the 12-07 kmp deadlock, as a static
check on bdc's emitted graph (the audit's own code; bdc is imported only to build the graph it emits).

A four-phase merge (control_merge, merge, or a mux's data inputs) takes one input per firing, and input k's request
must return to zero before the next firing. If one fork F sends a token to input a of M along a path with no storage,
and another of F's outputs reaches input b != a of M with no storage either, then:
  - M.a's request falls only after F's input falls, which needs every output of F taken;
  - F's output toward M.b is taken only when M takes M.b, i.e. at M's NEXT firing, which needs M.a back at zero.
A deadlock whenever both paths carry the token in one round. "Taken": a channel with storage (a link, rule M's merge
links, a fork-output link) takes a token at once; any other node takes an input only when its outputs are taken
(fork: all outputs; join / station / unit: its output(s); mux / merge / control_merge: its outputs; cond_br: either).
Paths are walked forward over unlinked channels and never through M itself (a path through M is a ring: ring_depths'
business). Absorbed memory channels (inside a station) are skipped; a station's operands lead to its results.

usage: BDC=<bdc dir> mirs.py AUTO.mlir   (emission env from the environment; prints one line per hit, then a summary)
"""
import collections
import io
import os
import sys
import contextlib

sys.path.insert(0, os.environ["BDC"])
import emit  # noqa: E402

cap = []
_orig = emit.Emitter.__init__


def _init(self, *a, **k):
    cap.append(self)
    _orig(self, *a, **k)


emit.Emitter.__init__ = _init
if os.environ.get("MIRS_NOHANDOFF") == "1":
    # the 12-07 state between bdc's two fixes: no link on the token's way into a station (to show the check finds kmp)
    _rw = emit.mem_xblock_rewrite

    def _rw2(func):
        plan = _rw(func)
        func._bdc_xblock_handoff = set()
        return plan
    emit.mem_xblock_rewrite = _rw2
emit.HOST_MEM = True
path = sys.argv[1]
name = os.path.basename(os.path.dirname(path)) or path
try:
    with contextlib.redirect_stderr(io.StringIO()):
        emit.generate(path, top=False)
except Exception as e:  # a refused emission: nothing to check
    print(f"MIRS {name}: emission refused ({type(e).__name__}: {str(e)[:120]})")
    sys.exit(0)
E = cap[-1]
func = E.func
nodes = func.nodes
absorbed = set(E.mem_absorbed)
linked = set(E.linked)
dead = set(E.fusion.dead_values) if getattr(E, "fusion", None) is not None else set()
# storage that ring_depths counts besides link sites (BDC_RING_COUNT_OLINKS: rule M's links), and fork-output links
store = set(v for v in linked if E.depth.get(v, 1) > 0)
for i, n in enumerate(nodes):
    nm = emit.instname(n, i)
    if n.op == "control_merge" and len(n.results) == 2:
        if nm in getattr(emit, "MERGE_OUT_LINK", ()):
            store.update(n.results)
        if nm in getattr(emit, "MERGE_RES_LINK", ()):
            store.add(n.results[0])
    if n.op in ("fork", "lazy_fork"):
        for r in n.results:
            if emit.vname(r) in getattr(emit, "FORK_OUT_LINK", ()):
                store.add(r)
prod = {}
for i, n in enumerate(nodes):
    for r in n.results:
        prod[r] = i
cons = collections.defaultdict(list)          # value -> [(node, operand index)]
for i, n in enumerate(nodes):
    for k, v in enumerate(n.operands):
        cons[v].append((i, k))
MERGE = {i for i, n in enumerate(nodes) if (n.op in ("control_merge", "merge") and len(n.operands) >= 2)
         or (n.op == "mux" and len(n.operands) >= 3)}


def live_results(i):
    return [r for r in nodes[i].results if r not in absorbed and r not in dead]


def root(v):
    """the value a condition is a copy of (through forks / buffers / one-input merges): one decision per token"""
    for _ in range(64):
        i = prod.get(v)
        if i is None:
            return v
        n = nodes[i]
        if n.op in ("fork", "lazy_fork", "buffer") or (n.op == "merge" and len(n.operands) == 1):
            v = n.operands[0]
        else:
            return v
    return v


CAP = 20000


def reach(start_val, M):
    """{input k of M: [(decisions, path)]} over unlinked channels, never through M. A path that passes a cond_br takes
    one of its outputs, which records (root of its condition, polarity); a path needing both polarities of one root
    is impossible (one decision per token) and pruned."""
    hits = collections.defaultdict(list)
    start = (start_val, frozenset())
    seen, todo, par = {start}, [start], {start: None}
    while todo and len(seen) < CAP:
        st = todo.pop()
        v, C = st
        if v in absorbed or v in dead or (v in store and v != start_val) or v in store:
            continue                              # storage takes it
        for (c, k) in cons.get(v, []):
            n = nodes[c]
            if c == M:
                if not (n.op == "mux" and k == 0) and len(hits[k]) < 64:
                    p, chain = st, []
                    while p is not None:
                        chain.append(p[0])
                        p = par.get(p)
                    hits[k].append((C, [emit.instname(nodes[prod[x]], prod[x]) + ("[" + emit.vname(x) + "]" if os.environ.get("MIRS_VALS") else "") for x in reversed(chain) if x in prod]))
                continue
            outs = live_results(c)
            if n.op == "cond_br":
                r = root(n.operands[0])
                nxt = [(o, C | {(r, oi)}) for oi, o in enumerate(n.results) if o in outs and (r, 1 - oi) not in C]
            else:
                nxt = [(o, C) for o in outs]
            for s2 in nxt:
                if s2 not in seen:
                    seen.add(s2)
                    par[s2] = st
                    todo.append(s2)
    return hits


def compatible(Ca, Cb):
    return not any((r, 1 - p) in Cb for (r, p) in Ca)


hitlist = []
forks = [i for i, n in enumerate(nodes) if len(live_results(i)) >= 2 and n.op != "cond_br"]
for F in forks:
    outs = live_results(F)
    for M in MERGE:
        if M == F:
            continue
        per = [(o, reach(o, M)) for o in outs]
        for a in range(len(per)):
            for b in range(len(per)):
                if a == b:
                    continue
                found = None
                for ka, la in per[a][1].items():
                    for kb, lb in per[b][1].items():
                        if ka == kb or found:
                            continue
                        for Ca, pa in la:
                            for Cb, pb in lb:
                                if compatible(Ca, Cb):
                                    found = ((ka, kb), pa, pb)
                                    break
                            if found:
                                break
                if found:
                    hitlist.append((emit.instname(nodes[F], F), per[a][0], per[b][0], emit.instname(nodes[M], M),
                                    nodes[M].op, found[0], found[1], found[2]))
seen = set()
for h in hitlist:
    key = (h[0], h[3], frozenset((h[1], h[2])))
    if key in seen:
        continue
    seen.add(key)
    print(f"MIRS {name}: HIT fork {h[0]} outputs {h[1]} / {h[2]} reach inputs {h[5][0]} / {h[5][1]} of {h[4]} {h[3]} "
          f"with no storage on either path")
    if os.environ.get("MIRS_PATHS") == "1":
        print("      path a: " + " -> ".join(h[6]))
        print("      path b: " + " -> ".join(h[7]))
xb = bool(getattr(E, "xblock_plan", None))
print(f"MIRS {name}: {len(forks)} forks x {len(MERGE)} merges checked, {len(seen)} hit(s); xblock={'yes' if xb else 'no'}")
