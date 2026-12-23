#!/usr/bin/env python3
"""mkfreq.py K FIXROOT OUT.csv [VECFILE] -- the basic-block transition counts Dynamatic's MILP buffer placement reads
(frequencies=CSV: srcBlock,dstBlock,numTransitions,is_backedge, the format of Dynamatic's StdProfiler::writeCSV), counted
on the calls the suite times (VECFILE, research/tools/suite/dynamatic_est.py's call construction and C check; no VECFILE:
the C main's own call, which is what Dynamatic's compile.sh profiles).

Why not Dynamatic's exp-frequency-profiler: it interprets the cf-level IR, and the x4 / p8 fixtures
(cloud/fixtures/frontend_u4, frontend_p8) carry only handshake_transformed.mlir. Instead the counts come from the
handshake circuit itself, simulated cycle by cycle (dynamatic_est.py's Sim on the on-merges circuit of the SAME fixture,
every call's result and arrays checked against the C):
  * the block graph: an edge p -> b wherever a channel of the fixture's (unbuffered) circuit goes from an op of block p to
    an op of block b, or from a branch of p to a merge-like op of p (Dynamatic's getBBPredecessorArcs / isBackedge);
  * a block with a control_merge: each firing of its control_merge names the operand the token came in on; that
    operand's producer (through buffers) is in the predecessor block -> one transition pred -> b;
  * a block without one has a single predecessor: transitions = the block's executions (the Sim's bbfire);
  * is_backedge = the destination dominates the source (StdProfiler's rule); entry = the lowest block.
A transition count is a property of the program on its inputs, so any exact count equals the profiler's on the same
calls; checked against exp-frequency-profiler on C-main calls where a cf fixture exists (keep/freq_check.txt).
"""
import collections
import os
import re
import sys
import tempfile

R = os.environ.get("R") or os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
sys.path.insert(0, os.path.join(R, "research", "tools", "suite"))
import dynamatic_est as de  # noqa: E402


def block_graph(sim):
    by_out = {o: u for u in sim.units for o in u.outs}
    succ, blocks = collections.defaultdict(set), set()
    for u in sim.units:
        if u.bb is None:
            continue
        blocks.add(u.bb)
        for i in u.ins:
            p = by_out.get(i)
            if p is None or p.bb is None:
                continue
            if p.bb != u.bb or (p.kind == "cond_br" or p.op == "br") and u.kind in ("mux", "merge", "control_merge"):
                succ[p.bb].add(u.bb)
    return blocks, succ


def dominators(blocks, succ):
    entry = min(blocks)
    pred = collections.defaultdict(set)
    for b, ss in succ.items():
        for s in ss:
            pred[s].add(b)
    dom = {b: set(blocks) for b in blocks}
    dom[entry] = {entry}
    changed = True
    while changed:
        changed = False
        for b in sorted(blocks):
            if b == entry:
                continue
            ps = [dom[p] for p in pred[b] if p in dom]
            nd = ({b} | set.intersection(*ps)) if ps else {b}
            if nd != dom[b]:
                dom[b], changed = nd, True
    return dom, pred


def main():
    k, fixroot, out = sys.argv[1:4]
    vec = sys.argv[4] if len(sys.argv) > 4 else None
    fx = os.path.join(fixroot, k, "comp", "handshake_transformed.mlir")
    raw = de.Sim(de.Circuit(fx))                     # the unbuffered circuit: its block graph
    m = re.search(r"^\s*end\s*\{handshake\.bb = (\d+)", open(fx).read(), re.M)
    endbb = int(m.group(1)) if m else None           # the block that holds the function's `end`
    blocks, succ = block_graph(raw)
    dom, pred = dominators(blocks, succ)
    acc = []
    orig = de.Sim.run

    def run(self, *a, **kw):
        r = orig(self, *a, **kw)
        acc.append((self, r))
        return r
    de.Sim.run = run
    os.environ.pop("DYNEST_EXPORT", None)            # on-merges, as the headline's estimator
    cwd = os.getcwd()
    os.chdir(R)
    res = de.analyse(k, vec, dirs=[os.path.abspath(os.path.join(cwd, fixroot))], work=tempfile.mkdtemp(prefix="mkfreq_"))
    os.chdir(cwd)
    if res.get("status") != "ok":
        sys.exit("mkfreq: %s: estimator status %s" % (k, res.get("status")))
    cnt = collections.Counter()
    raw_out = {o: u for u in raw.units for o in u.outs}
    for sim, r in acc:
        if not r.get("done"):
            sys.exit("mkfreq: %s: a call did not finish" % k)
        by_out = {o: u for u in sim.units for o in u.outs}
        for b in sorted(blocks):
            cms = [u for u in sim.bb_units.get(b, []) if u.kind == "control_merge"]
            if not cms:
                # canonicalization turns a control_merge whose index nobody reads into a merge, under a new name
                # (test_memory_10 bb2: control_merge1 -> merge0): the merge of this block whose operands come from the
                # same producers (by name, through buffers), in the same order, as the fixture's control_merge's; a
                # merge's firing names its first valid input, as the control_merge's index does
                def prods(u, outs):
                    ps = []
                    for c in u.ins:
                        p = outs.get(c)
                        while p is not None and p.kind in ("oehb", "tehb", "tfifo", "efifo"):
                            p = outs.get(p.ins[0])
                        ps.append(None if p is None else p.name)
                    return ps
                rc = [prods(u, raw_out) for u in raw.units if u.bb == b and u.kind == "control_merge"]
                cms = [u for u in sim.bb_units.get(b, []) if u.kind == "merge" and prods(u, by_out) in rc]
            if len(cms) > 1:
                sys.exit("mkfreq: %s: bb%d has %d control_merges" % (k, b, len(cms)))
            if cms:
                cm = cms[0]
                # the operand -> predecessor block map is read on the fixture's own (unbuffered, uncanonicalized)
                # circuit, where the control_merge of the same name has the same operands in the same order
                # (canonicalization may fold a block's trivial branch away, e.g. gcd bb6, so the buffered circuit's
                # producer can sit in an earlier block)
                rcm = [u for u in raw.units if u.name == cm.name and u.kind == "control_merge"]
                if not rcm and cm.kind == "merge":
                    rcm = [u for u in raw.units if u.bb == b and u.kind == "control_merge" and prods(u, raw_out) == prods(cm, by_out)]
                src_bb = []
                for c in (rcm[0].ins if rcm else cm.ins):
                    p = (raw_out if rcm else by_out).get(c)
                    while p is not None and p.kind in ("oehb", "tehb", "tfifo", "efifo"):
                        p = (raw_out if rcm else by_out).get(p.ins[0])
                    src_bb.append(None if p is None else p.bb)
                if len(src_bb) != len(cm.ins):
                    sys.exit("mkfreq: %s: control_merge %s has %d operands in the fixture, %d buffered"
                             % (k, cm.name, len(src_bb), len(cm.ins)))
                for _, idx in r["fires"][cm.name]:
                    p = src_bb[idx]
                    if p is None or p not in pred[b] and not (p == b and b in succ[b]):
                        sys.exit("mkfreq: %s: bb%d control_merge input %d from bb%s, not a CFG predecessor %s"
                                 % (k, b, idx, p, sorted(pred[b])))
                    cnt[(p, b)] += 1
            elif b != min(blocks):
                ps = sorted(pred[b])
                if len(ps) != 1:
                    sys.exit("mkfreq: %s: bb%d has no control_merge and predecessors %s" % (k, b, ps))
                if any(u.kind not in ("source", "constant", "sink") and u.outs for u in sim.bb_units.get(b, [])):
                    cnt[(ps[0], b)] += r["bbfire"].get(b, 0)
                elif b == endbb:
                    # canonicalization folded the exit block's one-input control_merge away (image_resize bb4): no unit
                    # of the buffered circuit fires per execution of it; the block holding `end` runs once per call
                    cnt[(ps[0], b)] += 1
                else:
                    sys.exit("mkfreq: %s: bb%d has no unit that fires once per execution" % (k, b))
    with open(out, "w") as fo:
        fo.write("srcBlock,dstBlock,numTransitions,is_backedge\n")
        for p in sorted(succ):
            for b in sorted(succ[p]):
                fo.write("%d,%d,%d,%d\n" % (p, b, cnt.get((p, b), 0), 1 if b in dom[p] else 0))
    extra = [e for e in cnt if e[1] not in succ.get(e[0], ())]
    if extra:
        sys.exit("mkfreq: %s: counted transitions on no CFG edge: %s" % (k, extra))
    print("%s: %d calls, %d blocks, %d edges, %d transitions (vectors %s)" % (
        k, len(acc), len(blocks), sum(len(s) for s in succ.values()), sum(cnt.values()), vec or "main()"))


if __name__ == "__main__":
    main()
