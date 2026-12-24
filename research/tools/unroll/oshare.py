"""oshare.py FIXTURE CYC -- the x4 criterion's O share of a route's timed critical cycle (flow v25's choice of x4).

FIXTURE: the handshake MLIR the route was built from; CYC: the route's cyc_<I>.txt (research/tools/eventgraph's critical
cycle listing, as auto_size.sh writes it for the shipped iteration I).  Prints the cycle's units with their class, then
one line "oshare=<O/total> P=.. total=.. O=.. D=.. unknown=<n>".  The rule is research/data/unroll4/u4pred/classify.py's,
copied unchanged but for taking the fixture as a path (that file is the record of the analysis that fitted it on seeds
1-4 and of the replication on seeds 5-8, research/data/unroll4/README.md); its docstring follows.
"""
"""classify.py: split a timed-event-graph critical cycle (cyc_<I>.txt) into O (per-trip) and D (per-iteration) ps.

Rule (stated before comparing with any x4 outcome; see REPORT.md):
  Units are bdc pipeline stages named after their output op (u<op>, with _j/_f/_rlink/_olink/_fo pieces of the same op)
  or storage links (ulink_<channel>).  The class of a unit is decided on the fixture the route was built from
  (x2: cloud/fixtures/frontend/K/comp/handshake_transformed.mlir; x4: research/data/unroll4/fixtures/K.mlir).

  O (exists once per trip whatever the unroll count):
    - mux, control_merge, merge, fork, source, constant, br, buffer units (the loop's header and its handshake);
    - the LATCH exit test: the cmpi whose result (through forks) is the condition of the cond_br that steers the
      control token (a control_merge result) back to its control_merge -- and a constant-step addi feeding it
      (the counter update; fe_unroll's indvars folds the copies' counters into one);
    - cond_br steers whose condition comes from the latch exit test.
  D (one copy per source iteration):
    - every other datapath op (arith, logic, shifts, select, mul, cmpi that is not the latch test, e.g. lfsrfind's
      per-copy `x == k` exit tests, which fe_unroll keeps "in every copy" because that exit's trip count is unknown);
    - cond_br steers whose condition comes from a per-copy (D) exit test, and merges / control_merges fed by them
      (the per-copy exit blocks of lfsrfind).
  Links and fork units: the class of the channel's producer, traced back through forks, casts (extui/extsi/trunci) and
    single-input merges to the first real producer.
  Variants (reported, not used for the main numbers): "A" = every link is O (steers still split per-trip / per-copy);
    "L" = fully literal: every link, fork, mux, steer, merge and join is O, datapath ops D except latch test / counter.
Every ps of a unit line (chain + inter-wire + other) goes to that unit's class.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mlir

HANDSHAKE = {"mux", "control_merge", "merge", "fork", "lazy_fork", "source", "constant", "br", "buffer", "sink", "end"}
CASTS = {"extui", "extsi", "trunci"}




class Graph:
    def __init__(self, path):
        self.ops, self.prod, self.cons = mlir.parse(path)
        self._latch()

    def base(self, ref):
        """first real producer of value ref, through forks / casts / single-input merges."""
        seen = 0
        while ref in self.prod and seen < 50:
            seen += 1
            o = self.ops[self.prod[ref]]
            if o["kind"] in ("fork", "lazy_fork") or o["kind"] in CASTS or (o["kind"] == "merge" and len(o["operands"]) == 1):
                ref = o["operands"][0]
                continue
            return o["name"]
        return self.prod.get(ref)

    def cond_src(self, cb):
        """the op producing a cond_br's condition (through forks / casts)."""
        return self.base(self.ops[cb]["operands"][0])

    def token_header(self, ref):
        """follow a control token backward (forks, cond_br data operand, single-input (control_)merges, br) to the
        first control_merge with >= 2 inputs: the loop header the token belongs to."""
        for _ in range(100):
            p = self.prod.get(ref)
            if p is None:
                return None
            o = self.ops[p]
            k = o["kind"]
            if k == "control_merge" and len(o["operands"]) >= 2:
                return p
            if k in ("fork", "lazy_fork", "br") or (k in ("control_merge", "merge") and len(o["operands"]) == 1):
                ref = o["operands"][0]
            elif k == "cond_br":
                ref = o["operands"][1]
            else:
                return None
        return None

    def _latch(self):
        """latch steer: a cond_br steering a control token whose result feeds back into the header control_merge
        that token came from (the loop's back-edge).  Its condition's cmpi is the latch exit test."""
        self.latch_tests, self.counter_upd = set(), set()
        for o in self.ops.values():
            if o["kind"] != "cond_br" or len(o["operands"]) < 2:
                continue
            h = self.token_header(o["operands"][1])
            if h is None:
                continue
            back = any(c == h for r in o["results"] for c in self.cons.get(r, []))
            if not back:
                continue
            t = self.cond_src(o["name"])
            if t and self.ops[t]["kind"] == "cmpi":
                self.latch_tests.add(t)
        # counter update: an addi with a constant operand whose value reaches a latch test
        for t in self.latch_tests:
            for a in self.ops[t]["operands"]:
                p = self.base(a)
                if p and self.ops[p]["kind"] == "addi":
                    if any(self.base(x) and self.ops[self.base(x)]["kind"] == "constant" for x in self.ops[p]["operands"]):
                        self.counter_upd.add(p)

    def op_class(self, name):
        o = self.ops.get(name)
        if o is None:
            return None
        k = o["kind"]
        if k == "cond_br":
            s = self.cond_src(name)
            if s and self.ops[s]["kind"] == "cmpi" and s not in self.latch_tests:
                return "D"   # per-copy exit steer
            return "O"
        if k in ("merge", "control_merge"):
            # a block merge fed by a per-copy steer is part of that copy
            for a in o["operands"]:
                p = self.prod.get(a)
                if p and self.ops[p]["kind"] == "cond_br" and self.op_class(p) == "D" and k == "merge":
                    return "D"
                if p and self.ops[p]["kind"] == "cond_br" and self.op_class(p) == "D" and len(o["operands"]) == 1:
                    return "D"
            return "O"
        if k in HANDSHAKE:
            return "O"
        if name in self.latch_tests or name in self.counter_upd:
            return "O"
        return "D"

    def unit_class(self, unit, variant="B"):
        if variant == "L":
            # fully literal reading: every link, fork, mux, steer, merge, join is O; datapath ops D except the
            # latch exit test and counter update
            if unit.startswith("ulink_"):
                return "O", "link"
            name = re.sub(r'_(j|f|rlink|olink|fo)$', '', unit[1:])
            o = self.ops.get(name)
            if o is None:
                return "?", "unknown op %s" % name
            if o["kind"] in HANDSHAKE or o["kind"] == "cond_br" or name in self.latch_tests or name in self.counter_upd:
                return "O", name
            return "D", name
        if unit.startswith("ulink_"):
            if variant == "A":
                return "O", "link"
            ref = mlir.channel_ref(unit)
            p = self.base(ref)
            m = re.match(r"(.+)_fd\d+$", ref) if p is None else None
            if m:   # BDC_FORK_DEDUP (bdc/emit.py fork_dedup_rewrite): <F's base>_fd<j> is one more output of fork F, which
                p = self.base(m.group(1) + "#0")   # the fixture has as <base>#0..: the same producer
            if p is None:
                return "?", "link:no-producer(%s)" % ref
            return self.op_class(p), "link<-%s" % p
        name = re.sub(r'_(j|f|rlink|olink|fo)$', '', unit[1:])
        o = self.ops.get(name)
        if o is not None and o["kind"] in ("fork", "lazy_fork") and variant != "A":
            # a fork is the output side of its producer, like a link: class of the traced producer
            p = self.base(o["operands"][0])
            return self.op_class(p), "fork<-%s" % p
        c = self.op_class(name)
        if c is None:
            return "?", "unknown op %s" % name
        return c, name


def read_cycle(path):
    """[(unit, chain, el, wire, other)], P, total"""
    rows, P, total = [], None, None
    for l in open(path):
        m = re.match(r'^== \S+ P=(\d+)', l)
        if m:
            P = int(m.group(1))
            continue
        m = re.match(r'^\s+(u\S+)\s+chain\s+(\d+)\s+\(\s*(\d+) el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)', l)
        if m:
            rows.append((m.group(1), int(m.group(2)), int(m.group(3)), int(m.group(4)), int(m.group(5))))
            continue
        m = re.match(r'^\s+TOTAL .*= (\d+)', l)
        if m:
            total = int(m.group(1))
    return rows, P, total


def decompose(fixture_path, cycpath, variant="B", verbose=False):
    g = Graph(fixture_path)
    rows, P, total = read_cycle(cycpath)
    if not rows:
        return None
    O = D = 0
    nO = nD = 0
    unk = []
    out = []
    for (u, ch, el, w, ot) in rows:
        c, why = g.unit_class(u, variant)
        ps = ch + w + ot
        if c == "D":
            D += ps; nD += 1
        else:
            O += ps; nO += 1
            if c == "?":
                unk.append(u)
        out.append((u, c, why, ps))
    assert O + D == total, (cycpath, O, D, total)
    if verbose:
        for (u, c, why, ps) in out:
            print("   %-26s %s %6d  %s" % (u, c, ps, why))
    return dict(P=P, total=total, O=O, D=D, nO=nO, nD=nD, unknown=unk, rows=out,
                latch=sorted(g.latch_tests), ctr=sorted(g.counter_upd))


if __name__ == "__main__":
    fx, cyc = sys.argv[1:3]
    r = decompose(fx, cyc, "B", verbose=True)
    if not r:
        print("oshare=NA (no cycle in %s)" % cyc)
    else:
        print("oshare=%.3f P=%d total=%d O=%d D=%d unknown=%d latch=%s ctr=%s" % (
            r["O"] / r["total"], r["P"], r["total"], r["O"], r["D"], len(r["unknown"]),
            ",".join(r["latch"]), ",".join(r["ctr"])))
