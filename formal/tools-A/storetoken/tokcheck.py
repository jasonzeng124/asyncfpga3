#!/usr/bin/env python3
"""tokcheck.py -- schedule-level check of research's FOR-FORMAL 15:20 ask (1): on bdc's own rewritten graph, is every
store completion of a call in the causal past of that call's memEnd? (shard A, 2026-11-29, FOR-RESEARCH A76;
untrusted Python, exhaustive within its bounds)

    tokcheck.py --bdc RESEARCH_TREE [--env K=V ...] [--loops N] [--calls C] FIXTURE.mlir [...]

The graph is the one bdc's emit.generate ends with (env BDC_AUTO=1, BDC_HOST_MEM=1, plus --env), at the token level:
  * fork / join / br / sink / end / cond_br / mux / control_merge / merge: Dynamatic's token semantics;
  * every other operator (addi, cmpi, trunci, ...) consumes one token per operand and offers one per result. Values are
    abstract, except on channels a cond_br condition or a mux select reads. There a constant gives its literal, a
    control_merge index gives the input it took, fork / br / ext / trunc copy, and anything else (a compare) gives
    EITHER value: every choice is explored. That covers every input of the kernel and more;
  * source -> constant trees are always available;
  * memory: a load sends its address to the controller, which answers with the word on its result. A store sends
    address and data; the controller's WRITE event consumes them and offers the store's completion (`<store>_stdone`).
    memEnd fires on ctrlEnd (bdc: join(memStart held, ctrlEnd));
  * one call per function-argument token set; the next call starts when `end` has fired.

The graph is determinate except at merges. So, for given choices, the causal order of the events is the same in every
schedule. A write that is not in memEnd's causal past can be scheduled after it; one that is cannot. Each token carries
the set of writes in its causal past, and the check is: every write of call k is in the past of the k-th memEnd of its
controller. A merge whose two inputs are both offered tokens that do not causally follow each other could take them in
either order: that is reported (MERGE-ORDER) and both orders are explored.

Bounds: --loops N (default 3) firings of any one control_merge per call; --calls (default 2); --runs-max. A run cut by a
bound is counted, not judged.
Prints per fixture: runs explored / judged / cut, violations (with the write that escapes and the run's choices), and
MERGE-ORDER reports. Exit 1 on any violation."""
import argparse, json, os, re, subprocess, sys
sys.setrecursionlimit(100000)

DUMP = r'''
import json, sys
sys.argv = ["emit"]
from bdc import emit
text, func, delays = emit.generate(PATH)
nodes = []
for n in func.nodes:
    v = None
    if n.op == "constant":
        try:
            v = emit._const_value(n)
            v = getattr(v, "value", v)
            v = 1 if v is True else 0 if v is False else int(v)
        except Exception:
            v = None
    nodes.append({"op": n.op, "name": str(n.attrs.get("handshake.name")), "ops": list(n.operands),
                  "res": list(n.results), "value": v})
args = [a.ssa_name for a in func.args]
json.dump({"nodes": nodes, "args": args}, open(OUTJ, "w"))
'''

COPY = {"fork", "br", "extui", "extsi", "trunci"}


class Net:
    def __init__(self, g):
        self.nodes = g["nodes"]; self.args = g["args"]
        self.prod, self.cons = {}, {}
        for i, n in enumerate(self.nodes):
            for r in n["res"]:
                self.prod[r] = i
            for o in n["ops"]:
                self.cons.setdefault(o, []).append(i)
        # memory: controllers, their load ports (address channel -> result channel), store ports, ctrlEnd, memEnd
        self.mcs = []
        self.writes = {}        # store node index -> (mc index, addr channel, data channel, done channel)
        self.loadport = {}      # load address channel -> mc data result channel
        for i, n in enumerate(self.nodes):
            if n["op"] != "mem_controller":
                continue
            loads = [o for o in n["ops"][2:-1] if o in self.prod and self.nodes[self.prod[o]]["op"] == "load"]
            for k, a in enumerate(loads):
                self.loadport[a] = n["res"][k]
            stores = []
            for o in n["ops"][2:-1]:
                p = self.prod.get(o)
                if p is not None and self.nodes[p]["op"] == "store" and p not in stores:
                    stores.append(p)
            for s in stores:
                sn = self.nodes[s]
                done = [r for r in sn["res"] if r.endswith("_stdone")]
                self.writes[s] = (i, sn["res"][0], sn["res"][1], done[0] if done else None)
            self.mcs.append({"i": i, "name": n["name"], "ctrlEnd": n["ops"][-1], "memStart": n["ops"][1],
                             "memEnd": n["res"][-1], "stores": stores})
        self.memrefs = {n["ops"][0] for n in self.nodes if n["op"] == "mem_controller"}
        # value-relevant channels: read as a cond_br condition or a mux select, closed backwards through copies
        rel, todo = set(), []
        for n in self.nodes:
            if n["op"] in ("cond_br", "mux"):
                todo.append(n["ops"][0])
        while todo:
            v = todo.pop()
            if v in rel:
                continue
            rel.add(v)
            p = self.prod.get(v)
            if p is not None and self.nodes[p]["op"] in COPY:
                todo.append(self.nodes[p]["ops"][0])
        self.rel = rel
        # always-available channels: source outputs, and anything computed only from them
        inf = set()
        changed = True
        while changed:
            changed = False
            for n in self.nodes:
                if all(r in inf for r in n["res"]) or not n["res"]:
                    continue
                if n["op"] == "source" or (n["ops"] and all(o in inf for o in n["ops"]) and n["op"] not in
                                           ("mem_controller", "load", "store", "end", "sink", "control_merge", "merge")):
                    for r in n["res"]:
                        if r not in inf:
                            inf.add(r); changed = True
        self.inf = inf
        self.infval = {}
        for n in self.nodes:
            if n["op"] == "constant" and n["res"][0] in inf:
                self.infval[n["res"][0]] = n["value"]
        # copies of infinite constants keep their value
        changed = True
        while changed:
            changed = False
            for n in self.nodes:
                if n["op"] in COPY and n["ops"][0] in self.infval:
                    for r in n["res"]:
                        if r in inf and r not in self.infval:
                            self.infval[r] = self.infval[n["ops"][0]]; changed = True


class St:
    """one run's state: channel queues of tokens (value, writes-in-past bitset, events-in-past bitset), event counter,
    the call number, the writes so far [(call, mc index, store name)], the memEnd firings [(mc index, call, writes)],
    per-merge last firing event, per-control_merge firing count in this call, the choices made"""
    __slots__ = ("q", "nev", "call", "writes", "mends", "mlast", "cmc", "choices")

    def copy(self):
        t = St()
        t.q = {k: list(v) for k, v in self.q.items()}
        t.nev, t.call = self.nev, self.call
        t.writes, t.mends = list(self.writes), list(self.mends)
        t.mlast, t.cmc, t.choices = dict(self.mlast), dict(self.cmc), list(self.choices)
        return t


def run(net, loops, calls, runs_max):
    stats = {"runs": 0, "judged": 0, "cut": 0, "quiet": 0, "noval": 0}
    viols, mrep = [], set()
    nodes = net.nodes

    def has(st, ch):
        return ch in net.inf or bool(st.q.get(ch))

    def pop(st, ch):
        if ch in net.inf:
            return (net.infval.get(ch), 0, 0)
        return st.q[ch].pop(0)

    def push(st, ch, tok):
        if ch not in net.inf:
            st.q.setdefault(ch, []).append(tok)

    def event(st):
        st.nev += 1
        return 1 << (st.nev - 1)

    def finish(st):
        stats["runs"] += 1
        if st.call < calls:
            stats["quiet"] += 1
            return
        stats["judged"] += 1
        for (mi, call, w) in st.mends:
            for wid, (cl, wmi, sname) in enumerate(st.writes):
                if cl == call and wmi == mi and not (w >> wid) & 1:
                    viols.append((nodes[mi]["name"], call, sname, list(st.choices)))

    def fire_merge(st, i, k):
        n = nodes[i]
        tok = pop(st, n["ops"][k])
        last = st.mlast.get(i)
        # a token on ANOTHER input that does not causally follow the previous firing could have come first
        # (one input: its FIFO fixes the order)
        if last is not None and len(n["ops"]) > 1 and last[1] != k and not (tok[2] >> last[0]) & 1:
            mrep.add(n["name"] + " (a token on another input not causally after its previous firing)")
        st.cmc[i] = st.cmc.get(i, 0) + 1
        if n["op"] == "control_merge" and st.cmc[i] > loops:
            stats["cut"] += 1; stats["runs"] += 1
            return False
        e = tok[2] | event(st); st.mlast[i] = (st.nev - 1, k)
        push(st, n["res"][0], (None, tok[1], e))
        if n["op"] == "control_merge" and len(n["res"]) > 1:
            push(st, n["res"][1], (k, tok[1], e))
        return True

    def explore(st):
        if stats["runs"] >= runs_max:
            return
        while True:
            fired = False
            for i, n in enumerate(nodes):
                op = n["op"]
                if op == "source" or (n["res"] and all(r in net.inf for r in n["res"])):
                    continue
                if op in ("control_merge", "merge"):
                    avail = [k for k, o in enumerate(n["ops"]) if st.q.get(o)]
                    if not avail:
                        continue
                    if len(avail) > 1:
                        mrep.add(n["name"] + " (two inputs offered at once)")
                        for k in avail:
                            t = st.copy(); t.choices.append((n["name"], "input", k))
                            if fire_merge(t, i, k):
                                explore(t)
                        return
                    if not fire_merge(st, i, avail[0]):
                        return
                    fired = True; continue
                if op == "mux":
                    sel = n["ops"][0]
                    if not has(st, sel):
                        continue
                    sv = st.q[sel][0][0] if sel not in net.inf else net.infval.get(sel)
                    if sv is None:
                        stats["noval"] += 1; sv = 0
                    if 1 + sv >= len(n["ops"]) or not has(st, n["ops"][1 + sv]):
                        continue
                    t1 = pop(st, sel); t2 = pop(st, n["ops"][1 + sv])
                    push(st, n["res"][0], (None, t1[1] | t2[1], t1[2] | t2[2] | event(st)))
                    fired = True; continue
                if op == "cond_br":
                    c, d = n["ops"]
                    if not has(st, c) or not has(st, d) or (c in net.inf and d in net.inf):
                        continue
                    t1 = pop(st, c); t2 = pop(st, d)
                    cv = t1[0]
                    if cv is None:
                        stats["noval"] += 1; cv = 0
                    push(st, n["res"][0] if cv else n["res"][1], (t2[0], t1[1] | t2[1], t1[2] | t2[2] | event(st)))
                    fired = True; continue
                if op == "load":
                    a, dch = n["ops"]
                    if st.q.get(a):
                        t = pop(st, a); push(st, n["res"][0], (None, t[1], t[2] | event(st))); fired = True
                    if st.q.get(dch):
                        t = pop(st, dch); push(st, n["res"][1], (None, t[1], t[2] | event(st))); fired = True
                    continue
                if op == "store":
                    a, dch = n["ops"]
                    if not has(st, a) or not has(st, dch) or (a in net.inf and dch in net.inf):
                        continue
                    t1 = pop(st, a); t2 = pop(st, dch)
                    e = t1[2] | t2[2] | event(st)
                    push(st, n["res"][0], (None, t1[1] | t2[1], e)); push(st, n["res"][1], (None, t1[1] | t2[1], e))
                    fired = True; continue
                if op == "mem_controller":
                    did = False
                    for a, r in net.loadport.items():
                        if a in n["ops"] and st.q.get(a):
                            t = pop(st, a); push(st, r, (None, t[1], t[2] | event(st))); did = True
                    for sidx, (mi, ac, dc, done) in net.writes.items():
                        if mi != i or not st.q.get(ac) or not st.q.get(dc):
                            continue
                        t1 = pop(st, ac); t2 = pop(st, dc)
                        wid = len(st.writes); st.writes.append((st.call, i, nodes[sidx]["name"]))
                        tok = (None, t1[1] | t2[1] | (1 << wid), t1[2] | t2[2] | event(st))
                        if done:
                            push(st, done, tok)
                        did = True
                    for o in n["ops"][2:-1]:
                        p = net.prod.get(o)
                        if o not in net.inf and p is not None and nodes[p]["op"] == "constant" and st.q.get(o):
                            pop(st, o); did = True
                    ce, ms = n["ops"][-1], n["ops"][1]
                    if st.q.get(ce) and has(st, ms):
                        t1 = pop(st, ce); t2 = pop(st, ms)
                        w = t1[1] | t2[1]
                        st.mends.append((i, st.call, w))
                        push(st, n["res"][-1], (None, w, t1[2] | t2[2] | event(st)))
                        did = True
                    if did:
                        fired = True
                    continue
                if op == "end":
                    if all(has(st, o) for o in n["ops"]) and not all(o in net.inf for o in n["ops"]):
                        e = 0
                        for o in n["ops"]:
                            e |= pop(st, o)[2]
                        e |= event(st)
                        st.call += 1; st.cmc = {}
                        if st.call < calls:
                            for a in net.args:
                                if a not in net.memrefs:
                                    push(st, a, (None, 0, e))
                        fired = True
                    continue
                if not n["ops"] or all(o in net.inf for o in n["ops"]):
                    continue
                if not all(has(st, o) for o in n["ops"]):
                    continue
                ts = [pop(st, o) for o in n["ops"]]
                w = 0; e = event(st)
                for t in ts:
                    w |= t[1]; e |= t[2]
                if op == "sink":
                    fired = True; continue
                choice = [r for r in n["res"] if r in net.rel and op not in COPY and op != "constant"]
                if choice:
                    for v in (0, 1):
                        t = st.copy(); t.choices.append((n["name"], v))
                        for r in n["res"]:
                            push(t, r, ((v if r in choice else None), w, e))
                        explore(t)
                    return
                for r in n["res"]:
                    val = ts[0][0] if op in COPY else n["value"] if op == "constant" else None
                    push(st, r, (val, w, e))
                fired = True
            if not fired:
                break
        finish(st)

    st = St(); st.q = {}; st.nev = 0; st.call = 0; st.writes = []; st.mends = []; st.mlast = {}; st.cmc = {}; st.choices = []
    for a in net.args:
        if a not in net.memrefs:
            push(st, a, (None, 0, 0))
    explore(st)
    return stats, viols, mrep


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bdc", required=True)
    ap.add_argument("--env", action="append", default=[])
    ap.add_argument("--loops", type=int, default=3)
    ap.add_argument("--calls", type=int, default=2)
    ap.add_argument("--runs-max", type=int, default=200000)
    ap.add_argument("--tmp", default="/tmp/tokcheck")
    ap.add_argument("fixtures", nargs="+")
    a = ap.parse_args()
    env = dict(os.environ); env.update({"BDC_AUTO": "1", "BDC_HOST_MEM": "1"})
    for kv in a.env:
        k, v = kv.split("=", 1); env[k] = v
    os.makedirs(a.tmp, exist_ok=True)
    bad = 0
    for f in a.fixtures:
        k = f.split("/frontend/")[-1].split("/")[0] if "/frontend/" in f else f
        outj = os.path.join(a.tmp, "g.json")
        code = DUMP.replace("PATH", repr(os.path.abspath(f))).replace("OUTJ", repr(outj))
        p = subprocess.run([sys.executable, "-c", code], cwd=a.bdc, env=env, capture_output=True, text=True, timeout=1200)
        if p.returncode != 0:
            print(f"{k}: EMIT-FAILED {p.stderr.strip().splitlines()[-1][:160] if p.stderr.strip() else ''}"); bad += 1; continue
        net = Net(json.load(open(outj)))
        if not net.writes:
            print(f"{k}: no store"); continue
        stats, viols, mrep = run(net, a.loops, a.calls, a.runs_max)
        vs = sorted({(m, s) for m, c, s, ch in viols})
        print(f"{k}: runs {stats['runs']} (judged {stats['judged']}, cut by --loops {stats['cut']}, quiescent before the "
              f"last call ended {stats['quiet']}, untracked values {stats['noval']}); violations {len(viols)}"
              + (" " + "; ".join(f"{m}: {s} escapes memEnd" for m, s in vs[:6]) if vs else "")
              + (f"; MERGE-ORDER: {sorted(mrep)}" if mrep else ""))
        bad += 1 if viols else 0
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
