#!/usr/bin/env python3
"""loops.py KERNEL DESIGN_DIR OUT.json [--neg-cycles] -- PROGRAM 13 a (helper h13a): per loop of one staged Dynamatic
design (an on-merges front or a MILP placement: DESIGN_DIR/{export.mlir, vec.hex, est.txt}), from dynamatic_est.py's
own cycle model (with research/data/dynbuf/dynamatic_est_fifo.patch applied, as front_milp.sh ran it):

  per call: cycles (checked against DESIGN_DIR/est.txt call by call: any difference exits 1), and an exact partition
  of the call's cycles over the loops: a cycle belongs to the innermost loop one of whose back-edge intervals
  [previous header firing, back-edge firing) holds it, else to "out" (entry, exit, code outside loops);
  per loop (header bb = its control_merge, as dynamatic_est.loop_ii): header executions, entries, back edges, the
  cycles of its back-edge intervals (inclusive) and of the cycles it owns (exclusive);
  iterations in flight (Little's law): for every completed iteration g (a header execution followed by a back-edge
  firing), its latency = clock edges from the header firing to the last transfer of g on any channel whose producer and
  consumer sit in the loop's every-iteration blocks (blocks that dominate all its latches, its inner loops' blocks
  excluded; a channel counts only if its transfers per call equal the header executions or the back edges);
  F = max(1, mean latency / mean back-edge interval) = the iterations whose tokens sit in registers at a clock edge
  (one at least: the current one); F > 1 = iterations overlap;
  ring registers (static, the design's own buffers): the longest latency of a ring from one of the header's
  merge-like units back to its back-edge input through the every-iteration blocks (dynamatic_est.recurrence_bound's
  walk) counting ONE_SLOT_BREAK_DV / FIFO_BREAK_DV buffers 1, muli 4, div / rem 35, a memory read 1 (the controller's
  registered BRAM data, followed port to port), transparent buffers / TEHBs 0, and at least 1.

The model is the estimator's (not Dynamatic's own simulation; transcribed from its Verilog library). --neg-cycles adds
1 to the first call's est.txt figure before the comparison (negative control: must exit 1)."""
import array
import bisect
import collections
import itertools
import json
import operator
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(REPO, "research", "tools", "suite"))

CALL = re.compile(r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$", re.M)   # judge38.py's regex


class Recorder:
    """A do-nothing sequential unit appended for one run: its tick() (called once per cycle after the nets settled,
    before any register clocks; ticks change no net) records every channel transfer (valid and ready) of the cycle."""
    kind = "rec"
    op = "rec"
    seq = True
    bb = None

    def __init__(self, sim):
        self.sim, self.ins, self.outs, self.name = sim, [], [], "h13a_recorder"
        n = len(sim.V)
        self.n = n
        self.x = [array.array("i") for _ in range(n)]
        self.cyc = 0

    def reset(self):
        self.cyc = 0

    def comb(self):
        return False

    def tick(self):
        V, R, x, c = self.sim.V, self.sim.R, self.x, self.cyc
        for i in itertools.compress(range(self.n), map(operator.and_, V, R)):
            x[i].append(c)
        self.cyc += 1


BUF = ("oehb", "tehb", "tfifo", "efifo")


def real_prod(by_out, c):
    """The producer of channel c, walking up through buffers (whatever their bb) and bb-less pass-throughs."""
    p = by_out.get(c)
    n = 0
    while p is not None and (p.kind in BUF or p.bb is None) and p.kind != "mem_controller" and p.ins and n < 64:
        p, n = by_out.get(p.ins[0]), n + 1
    return p


def block_loops(sim):
    """dynamatic_est.block_loops with one change: a channel's producer is found through the buffers on it (a MILP
    placement puts buffers on back edges, which hid one-block loops from the estimator's own walk: its est.txt prints
    'loops: {}' for those picks). Sets sim.dom, sim.latches as the original does."""
    by_out, _ = maps(sim)
    succ = collections.defaultdict(set)
    blocks = set()
    for u in sim.units:
        if u.bb is None or u.kind in BUF:
            continue
        blocks.add(u.bb)
        for i in u.ins:
            p = real_prod(by_out, i)
            if p is None or p.bb is None:
                continue
            if p.bb != u.bb or (p.kind == "cond_br" or p.op == "br") and u.kind in ("mux", "merge", "control_merge"):
                succ[p.bb].add(u.bb)
    if not blocks:
        return {}
    entry = min(blocks)
    pred = collections.defaultdict(set)
    for b, ss in succ.items():
        for s_ in ss:
            pred[s_].add(b)
    dom = {b: set(blocks) for b in blocks}
    dom[entry] = {entry}
    changed = True
    while changed:
        changed = False
        for b in sorted(blocks):
            if b == entry:
                continue
            ps = [dom[q] for q in pred[b] if q in dom]
            nd = ({b} | set.intersection(*ps)) if ps else {b}
            if nd != dom[b]:
                dom[b] = nd
                changed = True
    loops = collections.defaultdict(set)
    sim.dom, sim.latches = dom, collections.defaultdict(set)
    for b, ss in succ.items():
        for h in ss:
            if h in dom[b]:
                sim.latches[h].add(b)
                body = {h, b}
                stack = [b] if b != h else []
                while stack:
                    x = stack.pop()
                    for q in pred[x]:
                        if q not in body:
                            body.add(q)
                            stack.append(q)
                loops[h] |= body
    return dict(loops)


PORTED = ("mem_controller", "load", "store")


def port_outs(u, via):
    """The outputs a token entering unit u on channel via can reach: a load / store is two independent wires (address
    in -> address out, data in -> data out), the memory controller returns a load port's data for its address (stores
    and control channels reach no output of a loop); any other unit: all outputs. via None (a walk's start): all."""
    if via is None:
        return u.outs
    if u.kind == "mem_controller":
        return [u.ld_data[u.ld_addr.index(via)]] if via in u.ld_addr else []
    if u.kind in ("load", "store"):
        return [u.outs[u.ins.index(via)]] if via in u.ins else []
    return u.outs


def maps(sim):
    by_out, cons = {}, collections.defaultdict(list)
    for u in sim.units:
        for o in u.outs:
            by_out[o] = u
        for i in u.ins:
            cons[i].append(u)
    return by_out, cons


def design_info(de, sim):
    """Loops, nesting, every-iteration blocks, channel sets, back inputs, ring registers. Static, once per design."""
    loops = block_loops(sim)             # sets sim.dom, sim.latches
    by_out, cons = maps(sim)
    hs = sorted(loops)
    depth = {h: sum(1 for g in hs if g != h and h in loops[g]) for h in hs}
    inner = {h: set().union(*([loops[g] for g in hs if g != h and g in loops[h]] or [set()])) for h in hs}
    info = {}
    for h in hs:
        cms = [u for u in sim.bb_units.get(h, []) if u.kind == "control_merge"]
        if not cms:
            continue
        cm = cms[0]
        back = set()
        for k, c in enumerate(cm.ins):          # loop_ii's rule, through buffers
            p = real_prod(by_out, c)
            if p is not None and p.bb in loops[h]:
                back.add(k)
        lat_bbs = sim.latches.get(h, set())
        every = {b for b in loops[h] if all(b in sim.dom.get(l, ()) for l in lat_bbs)}
        own = (every - inner[h]) | {h}
        info[h] = dict(cm=cm, back=back, body=sorted(loops[h]), every=sorted(every), own=sorted(own), nest=depth[h])
    # channel -> (producer bb, consumer bb), walking through bb-less buffers; the memory controller ends a walk
    def bb_up(u):
        seen = 0
        while u is not None and u.bb is None and u.kind != "mem_controller" and u.ins and seen < 64:
            u, seen = by_out.get(u.ins[0]), seen + 1
        return None if u is None or u.kind == "mem_controller" else u.bb

    def bb_down(u):
        seen = 0
        while u is not None and u.bb is None and u.kind != "mem_controller" and u.outs and seen < 64:
            cs = cons.get(u.outs[0], [])
            u, seen = (cs[0] if cs else None), seen + 1
        return None if u is None or u.kind == "mem_controller" else u.bb

    I_every = {}
    chan_bb = {}
    for c in set(by_out) | set(cons):
        p = by_out.get(c)
        cs = cons.get(c, [])
        if p is None or len(cs) != 1:
            continue
        chan_bb[c] = (bb_up(p), bb_down(cs[0]))
    for h, I in info.items():
        own = set(I["own"])
        I["chans"] = sorted(c for c, (a, b) in chan_bb.items() if a in own and b in own)
        I["ring_regs"] = ring_regs(sim, loops, h, by_out, cons)
        I["ring_regs_all"] = ring_regs(sim, loops, h, by_out, cons, every=False)   # if-arms too (the worst arm)
        I["depth"] = iter_depth(sim, loops, h, own, by_out, cons)
        # the design's buffer slots on the loop's own channels, by kind (oehb / tehb 1 slot, FIFOs NUM_SLOTS)
        slots = collections.Counter()
        for u in sim.units:
            if u.kind in BUF and u.ins and chan_bb.get(u.ins[0], (None, None))[0] in own and \
                    chan_bb.get(u.ins[0], (None, None))[1] in own:
                slots[u.kind] += getattr(u, "n", 1)
        I["slots"] = dict(slots)
        # loops with if-arms (blocks of the loop that do not run every iteration): the ring registers of the blocks an
        # iteration actually ran, per iteration (memoised per block set); the arm's channels' producers tell which ran
        cond = sorted(set(I["body"]) - set(I["every"]))
        I["cond"] = cond
        if cond:
            memo = {}

            def rr_for(bs, h=h, memo=memo):
                if bs not in memo:
                    memo[bs] = ring_regs(sim, loops, h, by_out, cons, blocks=set(I_every[h]) | set(bs))["regs"]
                return memo[bs]
            I["rr_for"] = rr_for
            I["cond_chans"] = {b: sorted(c for c, (x, y) in chan_bb.items() if x == b) for b in cond}
    for h, I in info.items():
        I_every[h] = I["every"]
    return loops, info


def ring_regs(sim, loops, h, by_out, cons, every=True, blocks=None):
    """dynamatic_est.recurrence_bound's walk for header h, with the design's buffers counted (see the docstring)."""
    merge_like = ("mux", "merge", "control_merge")
    back_in = set()
    for g, body in loops.items():
        for u in sim.bb_units.get(g, []):
            if u.kind in merge_like:
                for c in (u.ins[1:] if u.kind == "mux" else u.ins):
                    p = real_prod(by_out, c)
                    if p is not None and p.bb in body:
                        back_in.add(c)

    def lat(u):
        k = u.kind
        if k == "pipelined":
            return u.lat
        if k in ("oehb", "efifo", "mem_controller"):
            return 1
        return 0

    lat_bbs = sim.latches.get(h, set())
    body = {b for b in loops[h] if all(b in sim.dom.get(l, ()) for l in lat_bbs)} if every else set(loops[h])
    if blocks is not None:
        body = set(blocks)
    best, best_unit = 1, None
    for hu in sim.bb_units.get(h, []):
        if hu.kind not in merge_like:
            continue
        targets = {c for c in (hu.ins[1:] if hu.kind == "mux" else hu.ins) if c in back_in}
        if not targets:
            continue
        memo = {}

        outs_of = port_outs

        def longest(u, via):
            key = (id(u), via if u.kind in PORTED else None)
            if key in memo:
                return memo[key]
            memo[key] = None
            bv = None
            for o in outs_of(u, via):
                if o in targets:
                    bv = 0 if bv is None else max(bv, 0)
                    continue
                if o in back_in:
                    continue
                for v in cons.get(o, []):
                    if v is hu or (v.bb is not None and v.bb not in body):
                        continue
                    r = longest(v, o)
                    if r is not None:
                        r += lat(v)
                        bv = r if bv is None else max(bv, r)
            memo[key] = bv
            return bv

        r = longest(hu, None)
        if r is not None and r + lat(hu) > best:
            best, best_unit = r + lat(hu), hu.name
        elif r is not None and best_unit is None:
            best_unit = hu.name
    return dict(regs=best, unit=best_unit)


def iter_depth(sim, loops, h, own, by_out, cons):
    """Static latency of one iteration: the longest path, in the same register weights as ring_regs, from the header's
    merge-like units to any unit of the loop's own blocks (bb-less buffers / the memory controller followed, port to
    port), not crossing any loop's back-edge inputs. A stall-free iteration's measured latency equals it."""
    merge_like = ("mux", "merge", "control_merge")
    back_in = set()
    for g, body in loops.items():
        for u in sim.bb_units.get(g, []):
            if u.kind in merge_like:
                for c in (u.ins[1:] if u.kind == "mux" else u.ins):
                    p = real_prod(by_out, c)
                    if p is not None and p.bb in body:
                        back_in.add(c)

    def lat(u):
        return u.lat if u.kind == "pipelined" else 1 if u.kind in ("oehb", "efifo", "mem_controller") else 0

    outs_of = port_outs

    memo = {}

    def longest(u, via):
        key = (id(u), via if u.kind in PORTED else None)
        if key in memo:
            return memo[key] or 0
        memo[key] = None
        bv = 0
        for o in outs_of(u, via):
            if o in back_in:
                continue
            for v in cons.get(o, []):
                if v.bb is not None and v.bb not in own:
                    continue
                if v.kind in merge_like and v.bb == h:
                    continue
                bv = max(bv, lat(v) + longest(v, o))
        memo[key] = bv
        return bv

    return max([lat(hu) + longest(hu, None) for hu in sim.bb_units.get(h, []) if hu.kind in merge_like] or [0])


def analyse_call(sim, res, rec, info, cycles):
    owner = array.array("h", [-1]) * cycles
    hs = sorted(info, key=lambda h: info[h]["nest"])
    out = {}
    for h in hs:
        I = info[h]
        fs = res["fires"].get(I["cm"].name, [])
        isback = [f[1] in I["back"] for f in fs]
        iv = [(fs[j - 1][0], fs[j][0]) for j in range(1, len(fs)) if isback[j]]
        for a, b in iv:
            for t in range(a, min(b, cycles)):
                owner[t] = h
        # completed iterations: header executions followed by a back-edge firing
        done = [j for j in range(len(fs) - 1) if isback[j + 1]]
        nh, nb = len(fs), len(done)
        ends = [fs[j][0] for j in done]       # start times; ends filled below
        endt = list(ends)
        used = dropped = 0
        for c in I["chans"]:
            xs = rec.x[c]
            if len(xs) == nh:
                for g, j in enumerate(done):
                    if xs[j] > endt[g]:
                        endt[g] = xs[j]
                used += 1
            elif len(xs) == nb:
                for g in range(nb):
                    if xs[g] > endt[g]:
                        endt[g] = xs[g]
                used += 1
            elif len(xs):
                dropped += 1
        lat = [e - s for s, e in zip(ends, endt)]   # clock edges the iteration straddles (0: done in its first cycle)
        rr_sum = I["ring_regs"]["regs"] * len(done)
        if I.get("cond"):
            tb = {b: sorted(t for c in I["cond_chans"][b] for t in rec.x[c]) for b in I["cond"]}
            rr_sum = 0
            for j in done:
                a, b_ = fs[j][0], fs[j + 1][0]
                ran = tuple(b for b in I["cond"] if tb[b] and bisect.bisect_left(tb[b], a) < len(tb[b])
                            and tb[b][bisect.bisect_left(tb[b], a)] < b_)
                rr_sum += I["rr_for"](ran)
        out[h] = dict(execs=nh, entries=nh - sum(isback), backs=sum(isback), incl=sum(b - a for a, b in iv),
                      lat_sum=sum(lat), lat_n=len(lat), chans_used=used, chans_dropped=dropped, rr_sum=rr_sum,
                      iv_max=max((b - a for a, b in iv), default=0), iv_min=min((b - a for a, b in iv), default=0))
    cnt = collections.Counter(owner)
    for h in out:
        out[h]["excl"] = cnt.get(h, 0)
    # out-of-loop cycles before the first loop cycle (call entry), after the last (exit), and between
    inl = [t for t in (0, cycles - 1) if cycles]
    first = next((t for t in range(cycles) if owner[t] >= 0), None)
    last = next((t for t in range(cycles - 1, -1, -1) if owner[t] >= 0), None)
    pre = first if first is not None else cycles
    post = (cycles - 1 - last) if last is not None else 0
    return out, dict(out=cnt.get(-1, 0), pre=pre, post=post)


def main():
    a = sys.argv[1:]
    neg = "--neg-cycles" in a
    a = [x for x in a if x != "--neg-cycles"]
    k, ddir, outp = a
    os.environ["DYNEST_EXPORT"] = os.path.join(ddir, "export.mlir")
    import dynamatic_est as de
    if not hasattr(de, "Tfifo"):
        sys.exit("dynamatic_est.py lacks the FIFO models: apply research/data/dynbuf/dynamatic_est_fifo.patch")
    est = [int(x) for x in CALL.findall(open(os.path.join(ddir, "est.txt")).read())]
    state = dict(info=None, calls=[])
    orig_run = de.Sim.run

    def run(self, scalars, memories, max_cycles):
        if state["info"] is None or state["sim"] is not self:
            state["sim"] = self
            state["loops"], state["info"] = design_info(de, self)
        rec = Recorder(self)
        self.units.append(rec)
        try:
            res = orig_run(self, scalars, memories, max_cycles)
        finally:
            self.units.remove(rec)
        if res.get("done"):
            per, oc = analyse_call(self, res, rec, state["info"], res["cycles"])
            state["calls"].append(dict(cycles=res["cycles"], loops=per, out=oc["out"], out_pre=oc["pre"],
                                       out_post=oc["post"]))
        else:
            state["calls"].append(dict(cycles=None))
        return res

    de.Sim.run = run
    r = de.analyse(k, os.path.join(ddir, "vec.hex"), dirs=[os.path.join(REPO, "cloud", "fixtures", "frontend")])
    if r.get("status") != "ok":
        sys.exit("%s %s: estimator status %s" % (k, ddir, r.get("status")))
    cyc = [c["cycles"] for c in state["calls"]]
    if neg and est:
        est[0] += 1
    ok = cyc == est
    info = state["info"]
    res = dict(kernel=k, design=ddir, cycles=cyc, est_cycles=est, est_equal=ok, calls=state["calls"],
               loops={h: dict(body=I["body"], every=I["every"], own=I["own"], depth=I["nest"], iter_depth=I["depth"],
                              n_chans=len(I["chans"]), ring_regs=I["ring_regs"]["regs"],
                              ring_unit=I["ring_regs"]["unit"], ring_regs_all=I["ring_regs_all"]["regs"],
                              cm=I["cm"].name, back=sorted(I["back"]), slots=I["slots"])
                      for h, I in info.items()},
               ii_bound=r.get("ii_bound"), per_loop_est=r.get("per_loop"))
    # the partition is exact by construction; checked anyway
    for c in state["calls"]:
        if c["cycles"] is not None and sum(v["excl"] for v in c["loops"].values()) + c["out"] != c["cycles"]:
            ok = False
            res["partition_error"] = True
    json.dump(res, open(outp, "w"), indent=1, default=str)
    print("%s %s: %d calls, sum %d cycles, est.txt sum %d: %s" % (k, os.path.basename(ddir.rstrip("/")), len(cyc),
                                                                 sum(x or 0 for x in cyc), sum(est),
                                                                 "EQUAL" if ok else "DIFFER"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
