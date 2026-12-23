#!/usr/bin/env python3
"""dring.py -- formal A112 (untrusted): explicit-state check of a ONE-TOKEN RING of Muller stages (bd_link_ctl) and
decoupled stages (bd_link_dctl), with one combinational region, written independently of research's dctl_ring_si.py.

Gate functions are DECODED FROM THE FROZEN CELLS' LUT INITs (cells/rtl/bd_link.v ub / ua / uld / ult, bd_ce.v
bd_c2n_split, bd_latch.v's B8 mux), not from the set / reset equations. LDN = 0 (s = 1). Every gate, wire and data bit
has an arbitrary delay (speed-independent exploration of every interleaving) unless a named timing assumption (--rt)
orders two events; each assumption is one race a routed rule has to measure:
  A     the region's request line rises only after every region output bit has its final value f(Q_sender) and the
        sender's latch has settled (rule A at the region's receiver, rule I at its sender folded in).
  K0    a dctl with no region in front captures (b rises) only once its D is settled back to a closed latch: the
        request delay rule K asks for on a plain link into a dctl (the sender's req_out leads its data).
  L2    a dctl captures (b rises) only after every one of its bits has seen lt's last edge and followed its D: rule L
        measured to b's rise (lt+ -> ld+ -> b+, two arcs) instead of to lt's fall at the bit; it is what a Muller
        stage right behind the dctl needs when that stage can close again within two arcs (D M M).
  CAP   a latch bit CLOSES (its enable wire falls at the bit) only after its Q has followed its present D: rules K and
        L at a bd_link_dctl, rule I at a Muller stage. (Whether that D is the RIGHT token is not assumed: A makes the
        region's data right when the request rises, and the ghost check at the close judges it.)
  HOLD  a latch bit's D does not change while that bit is closing (its enable gate excited to fall, or its enable wire
        still carrying the fall): rule H at every stage (the next value reaches a bit only after the enable's fall
        has; for a dctl the closing starts at b's rise, through ult; includes the LUT's own switch-over).
  ENV   research's blanket form of decoupled_si's assumption: while a dctl's lt is excited, nothing outside that stage
        (its b / a / ld / lt, its enable wires and its latch bits) moves.
  LT    a dctl's lt, once excited, moves before anything withdraws its excitation (lt is one LUT arc from b / a /
        ack_out; what could withdraw it is a return to zero around the ring). The narrow form of ENV.
  LTA   a dctl's lt, excited to fall, falls before its a falls (b+ -> lt- is one arc; b+ -> a+ -> the sender's C- ->
        its request's fall -> a- is four): the part of ENV this ring needs, with LT.
  RBUNDLE research's exact bundle (a dctl's own latch bits fully exempt), for the zero-skew reproduction.
  PW    an enable wire delivers each transition to its bit before its controller moves the enable again (the
        enable's pulse is longer than its fanout skew).
  BUNDLE blanket bundling: while any data gate is excited, only data moves, except that a dctl's own lt and enable
        wires may still race its latch bits (that race is K / L, decided by CAP). Research's form exempts the dctl's
        bits altogether; with zero-skew latches the two are the same.
With --wires (the default) every latch bit has its OWN enable wire (en -> the bit's pin, arbitrary delay, the enable's
fanout skew); --zero-skew gives research's model (each latch reads its controller's enable directly).
Ghost data: token values mod M, the region adds 1; stale contents are X (never equal to a token). A latch bit that
closes on anything but the token due at that stage and visit is a DATA error. Hazard: a control gate or enable wire
excited and then disabled without firing. Liveness: from every reachable state every stage can still close again.

    dring.py RING [--region R] [--holder S] [--bits B] [-M M] [--rt A,CAP,HOLD] [--broad 1] [--zero-skew] [-v]
RING: one letter per stage in ring order (token flows 0 -> 1 -> ... -> N-1 -> 0): M = bd_link_ctl, D = bd_link_dctl.
--region R: the region sits in front of stage R (its request line Z and data R_k feed stage R); none: no region.
--holder S: the stage that holds the one token at the start (Muller: c = 1, a _set reset; dctl: b = 1, captured).
"""
import argparse
import sys
from collections import deque

# ---- the frozen cells' LUT INITs (index = sum(I_n << n)) ----
INIT_UB = 0x0000F3200000F320   # b : I0 req_in, I1 ack_out, I2 ld, I3 b, I4 rst
INIT_UA = 0x0000FA800000FA80   # a : I0 req_in, I1 b, I2 ld, I3 a, I4 rst
INIT_ULD = 0x00000F0800000F08  # ld: I0 lt, I1 s, I2 a, I3 ld, I4 rst
INIT_ULT = 0x0101010101010101  # lt: I0 b, I1 a, I2 gate (ack_out if BROAD else 0)
INIT_C2N = 0x00B200B200B200B2  # c : I0 req_in, I1 c_next, I2 h (own state), I3 rst, I4 0, I5 1 (O6)
INIT_LAT = 0xB8B8B8B8B8B8B8B8  # latch bit: I0 d, I1 en, I2 q


def lut(init, *ins):
    return (init >> sum(v << i for i, v in enumerate(ins))) & 1


def latch(d, en, q):
    """bd_latch's B8 mux on token values: decoded bitwise from INIT_LAT on (d == 1, en, q == 1) for two-valued data,
    i.e. q' = en ? d : q."""
    assert lut(INIT_LAT, 1, 1, 0) == 1 and lut(INIT_LAT, 0, 1, 1) == 0 and lut(INIT_LAT, 1, 0, 0) == 0 \
        and lut(INIT_LAT, 0, 0, 1) == 1
    return d if en else q


class Ring:
    def __init__(self, kinds, region, holder, bits, M, rts, broad=1, wires=True):
        self.K, self.N, self.R, self.s0, self.B, self.M = kinds, len(kinds), region, holder, bits, M
        self.rts, self.broad, self.wires = set(rts), broad, wires
        self.X = M                                   # stale contents: never a token value
        ctrl = []
        for j, k in enumerate(kinds):
            ctrl += ["c%d" % j] if k == "M" else ["b%d" % j, "a%d" % j, "ld%d" % j, "lt%d" % j]
        if region is not None:
            ctrl.append("Z")
        self.ewires = ["e%d_%d" % (j, i) for j in range(self.N) for i in range(bits)] if wires else []
        self.ctrl = ctrl + self.ewires
        self.data = ["Q%d_%d" % (j, i) for j in range(self.N) for i in range(bits)]
        if region is not None:
            self.data += ["R_%d" % i for i in range(bits)]
        self.gates = self.ctrl + self.data
        self.cnt = ["n%d_%d" % (j, i) for j in range(self.N) for i in range(bits)]
        # umux1: a Muller holder got the token from the loop's entry; its D is that entry value (0) until it has
        # closed once at that bit, then the ring's own data (the mux turned to the loop side)
        self.mux = ["m%d" % i for i in range(bits)] if kinds[holder] == "M" else []
        self.cnt += self.mux
        self.order = self.gates + self.cnt
        self.stage_of = {}
        for j, k in enumerate(kinds):
            for g in (["c"] if k == "M" else ["b", "a", "ld", "lt"]):
                self.stage_of["%s%d" % (g, j)] = j
            for i in range(bits):
                self.stage_of["Q%d_%d" % (j, i)] = j
                if wires:
                    self.stage_of["e%d_%d" % (j, i)] = j

    # ---- wiring ----
    def f(self, v):
        return v if v == self.X else (v + 1) % self.M

    def req_out(self, s, j):
        return s["c%d" % j] if self.K[j] == "M" else s["b%d" % j]

    def ack_in(self, s, j):
        return s["c%d" % j] if self.K[j] == "M" else s["a%d" % j]

    def en(self, s, j):
        return s["c%d" % j] if self.K[j] == "M" else s["lt%d" % j]

    def r_in(self, s, j):
        return s["Z"] if j == self.R else self.req_out(s, (j - 1) % self.N)

    def ack_out(self, s, j):
        return self.ack_in(s, (j + 1) % self.N)     # the region's ack is its receiver's ack (steer / join: wires)

    def d_src(self, j, i):
        return "R_%d" % i if j == self.R else "Q%d_%d" % ((j - 1) % self.N, i)

    def d_val(self, s, j, i):
        if self.mux and j == self.s0 and s["m%d" % i] == 0:
            return 0
        return s[self.d_src(j, i)]

    def ebit(self, s, j, i):
        return s["e%d_%d" % (j, i)] if self.wires else self.en(s, j)

    def target(self, s, g):
        if g[0] == "e":
            j = int(g[1:].split("_")[0])
            return self.en(s, j)
        if g[0] == "Q":
            j, i = map(int, g[1:].split("_"))
            return latch(self.d_val(s, j, i), self.ebit(s, j, i), s[g])
        if g[0] == "R":
            i = int(g[2:])
            return self.f(s["Q%d_%d" % ((self.R - 1) % self.N, i)])
        if g == "Z":
            return self.req_out(s, (self.R - 1) % self.N)
        if g[0] == "c":
            j = int(g[1:])
            return lut(INIT_C2N, self.r_in(s, j), self.ack_out(s, j), s[g], 0, 0, 1)
        j = int(g[2:]) if g.startswith(("ld", "lt")) else int(g[1:])
        if g[0] == "b":
            return lut(INIT_UB, self.r_in(s, j), self.ack_out(s, j), s["ld%d" % j], s[g], 0)
        if g[0] == "a":
            return lut(INIT_UA, self.r_in(s, j), s["b%d" % j], s["ld%d" % j], s[g], 0)
        if g.startswith("ld"):
            return lut(INIT_ULD, s["lt%d" % j], 1, s["a%d" % j], s[g], 0)
        if g.startswith("lt"):
            return lut(INIT_ULT, s["b%d" % j], s["a%d" % j], self.ack_out(s, j) if self.broad else 0)
        raise KeyError(g)

    # ---- the start: one token in the holder, every other stage empty and out of reset (rst low) ----
    def init(self):
        s = {}
        for j, k in enumerate(self.K):
            full = j == self.s0
            if k == "M":
                s["c%d" % j] = int(full)
            else:
                s.update({"b%d" % j: int(full), "a%d" % j: 0, "ld%d" % j: 0, "lt%d" % j: 0})
            for i in range(self.B):
                s["Q%d_%d" % (j, i)] = 0 if full else self.X
                s["n%d_%d" % (j, i)] = 1 if (full and k == "D") else 0
        for g in self.mux:
            s[g] = 0
        if self.R is not None:
            s["Z"] = 0
            for i in range(self.B):
                s["R_%d" % i] = self.X
        for j, k in enumerate(self.K):                 # lt has no reset pin: it starts at its own value
            if k == "D":
                s["lt%d" % j] = self.target(s, "lt%d" % j)
        for g in self.ewires:
            s[g] = self.en(s, int(g[1:].split("_")[0]))
        return s

    def key(self, s):
        return tuple(s[k] for k in self.order)

    def expected(self, j, n):
        if self.R is None:
            return 0                                  # no region: the token never changes value
        if j == self.s0:
            off = 0
        else:
            dR, dj = (self.R - self.s0) % self.N, (j - self.s0) % self.N
            off = 1 if 1 <= dR <= dj else 0
        return (n + off) % self.M

    # ---- settledness, for A and CAP ----
    def q_settled(self, s, j, i, depth):
        q = "Q%d_%d" % (j, i)
        if self.target(s, q) != s[q]:
            return False
        if self.wires and s["e%d_%d" % (j, i)] != self.en(s, j):
            return False                              # the bit's enable is still on its way: not settled
        eg = "c%d" % j if self.K[j] == "M" else "lt%d" % j
        if s[eg] == 0 and self.target(s, eg) == 1:
            return False                              # the stage is about to open
        return (not self.ebit(s, j, i)) or self.d_settled(s, j, i, depth - 1)

    def d_settled(self, s, j, i, depth):
        if depth <= 0:
            return False                              # transparent all the way round: racing
        if self.mux and j == self.s0 and s["m%d" % i] == 0:
            return True                               # the entry value, held by the environment
        if j == self.R:
            src = (self.R - 1) % self.N
            return s["R_%d" % i] == self.f(s["Q%d_%d" % (src, i)]) and self.q_settled(s, src, i, depth)
        return self.q_settled(s, (j - 1) % self.N, i, depth)

    def excited(self, s):
        return [g for g in self.gates if self.target(s, g) != s[g]]

    def enabled(self, s):
        g = self.excited(s)
        rt = self.rts
        if "A" in rt and "Z" in g and s["Z"] == 0:
            src = (self.R - 1) % self.N
            if not all(s["R_%d" % i] == self.f(s["Q%d_%d" % (src, i)]) and self.q_settled(s, src, i, self.N + 1)
                       for i in range(self.B)):
                g.remove("Z")
        if "K0" in rt:                                 # a dctl with no region in front: its request is bundled with
            for j, k in enumerate(self.K):            # the sender's data (a matched DELAY on the sender's req_out)
                b = "b%d" % j
                if k == "D" and j != self.R and b in g and s[b] == 0 and \
                        not all(self.d_settled(s, j, i, self.N + 1) for i in range(self.B)):
                    g.remove(b)
        if "L2" in rt:                                 # a dctl captures (b rises) only once every bit has reopened
            for j, k in enumerate(self.K):            # and followed its D: rule L, measured to b's rise
                b = "b%d" % j
                if k == "D" and b in g and s[b] == 0 and not all(
                        self.ebit(s, j, i) == s["lt%d" % j] and s["Q%d_%d" % (j, i)] == self.d_val(s, j, i)
                        for i in range(self.B)):
                    g.remove(b)
        if "CAP" in rt:
            for j in range(self.N):
                for i in range(self.B):
                    e = "e%d_%d" % (j, i) if self.wires else ("c%d" % j if self.K[j] == "M" else "lt%d" % j)
                    if e in g and s[e] == 1:
                        q = "Q%d_%d" % (j, i)
                        if s[q] != self.d_val(s, j, i):
                            g.remove(e)
        if "HOLD" in rt:
            for j in range(self.N):
                for i in range(self.B):
                    # the bit is closing: its enable gate is excited to fall, or its wire still carries the fall
                    eg = "c%d" % j if self.K[j] == "M" else "lt%d" % j
                    pend = (s[eg] == 1 and self.target(s, eg) == 0) or \
                        (self.wires and s["e%d_%d" % (j, i)] == 1 and self.en(s, j) == 0)
                    if pend and self.d_src(j, i) in g and not (self.mux and j == self.s0 and s["m%d" % i] == 0):
                        g.remove(self.d_src(j, i))
        if "PW" in rt and self.wires:
            for j in range(self.N):
                if any(s["e%d_%d" % (j, i)] != self.en(s, j) for i in range(self.B)):
                    eg = "c%d" % j if self.K[j] == "M" else "lt%d" % j
                    if eg in g:
                        g.remove(eg)
        if "ENV" in rt:                                # on lt's EXCITATION (research applies it before capture); with
            J = {j for j, k in enumerate(self.K)       # several dctls, every one whose lt is excited may move
                 if k == "D" and self.target(s, "lt%d" % j) != s["lt%d" % j]}
            if J:
                g = [x for x in g if self.stage_of.get(x) in J]
        if "LT" in rt:                                 # lt (one LUT arc) is not overtaken: nothing returns its inputs
            for j, k in enumerate(self.K):            # before it has moved
                lt = "lt%d" % j
                if k == "D" and self.target(s, lt) != s[lt]:
                    g = [x for x in g if x == lt or self.target(self.fire(s, x)[0], lt) != s[lt]]
        if "LTA" in rt:                                # lt falls before a falls again (the cell's race in this ring)
            for j, k in enumerate(self.K):
                lt, a = "lt%d" % j, "a%d" % j
                if k == "D" and s[lt] == 1 and self.target(s, lt) == 0 and a in g and s[a] == 1:
                    g.remove(a)
        if "RBUNDLE" in rt:                            # research's exact form: a dctl's own bits are exempt
            fast = [x for x in g if x in self.data and not (x[0] == "Q" and self.K[self.stage_of[x]] == "D")]
            if fast:
                return fast
        if "BUNDLE" in rt:                             # a priority among what the other assumptions leave
            fast = [x for x in g if x in self.data]
            if fast:                                   # a dctl's own bits still race its lt and enable wires (K / L)
                return fast + [x for x in g if x not in self.data and self.K[self.stage_of.get(x, 0)] == "D"
                               and (x.startswith("lt") or x[0] == "e")]
        return g

    def fire(self, s, g):
        t = dict(s)
        t[g] = self.target(s, g)
        err = None
        closes = []
        if self.wires and g[0] == "e" and s[g] == 1:
            closes = [tuple(map(int, g[1:].split("_")))]
        elif not self.wires and s[g] == 1 and g in ["c%d" % j for j in range(self.N)] + \
                ["lt%d" % j for j in range(self.N)]:
            j = int(g[2:]) if g.startswith("lt") else int(g[1:])
            closes = [(j, i) for i in range(self.B)]
        for j, i in closes:
            n = s["n%d_%d" % (j, i)]
            want = self.expected(j, n)
            if s["Q%d_%d" % (j, i)] != want:
                err = "stage %d bit %d closed on %s, expected %d (visit %d)" % (
                    j, i, "X" if s["Q%d_%d" % (j, i)] == self.X else s["Q%d_%d" % (j, i)], want, n)
            t["n%d_%d" % (j, i)] = (n + 1) % self.M
            if self.mux and j == self.s0:
                t["m%d" % i] = 1
        return t, err

    def explore(self, limit=3_000_000, first=False):
        s0 = self.init()
        k0 = self.key(s0)
        seen, pred, succ = {k0: s0}, {k0: None}, {}
        st = deque([s0])
        res = dict(hazards={}, data=[], deadlocks=[])
        while st:
            s = st.popleft()
            ks = self.key(s)
            en = self.enabled(s)
            if not en:
                res["deadlocks"].append(s)
            if first and (res["data"] or res["deadlocks"] or res["hazards"]):
                break
            x1 = set(x for x in self.excited(s) if x in self.ctrl)
            for g in en:
                t, err = self.fire(s, g)
                kt = self.key(t)
                if err and len(res["data"]) < 50:
                    res["data"].append((err, ks, g))
                elif err:
                    res["data"].append((err, None, g))
                x2 = set(x for x in self.excited(t) if x in self.ctrl)
                for o in x1 - x2 - {g}:
                    res["hazards"].setdefault((g, o), ks)
                succ.setdefault(ks, set()).add(kt)
                if err:
                    continue                          # do not explore past a data error
                if kt not in seen:
                    if len(seen) >= limit:
                        raise RuntimeError("state limit")
                    seen[kt] = t
                    pred[kt] = (ks, g)
                    st.append(t)
        # liveness: from every reachable state, every stage can close bit 0 again
        rev = {}
        for a, bs in succ.items():
            for b in bs:
                rev.setdefault(b, set()).add(a)
        stuck = set()
        for j in range(self.N):
            e = "e%d_0" % j if self.wires else ("c%d" % j if self.K[j] == "M" else "lt%d" % j)
            home = {k for k, x in seen.items() if x[e] == 1 and e in self.enabled(x)}
            back, dq = set(home), deque(home)
            while dq:
                x = dq.popleft()
                for y in rev.get(x, ()):
                    if y not in back:
                        back.add(y)
                        dq.append(y)
            stuck |= set(seen) - back
        res["unlive"] = stuck
        res["states"] = len(seen)
        res["pred"] = pred
        return res

    def path(self, pred, k):
        out = []
        while pred.get(k):
            a, g = pred[k]
            v = dict(zip(self.order, k))[g]
            out.append("%s%s" % (g, ("=%s" % ("X" if v == self.X else v)) if g in self.data else ("+" if v else "-")))
            k = a
        return " ".join(reversed(out))


def run(kinds, region, holder, bits, M, rts, broad, wires, verbose=False, quiet=False, first=False):
    r = Ring(kinds, region, holder, bits, M, rts, broad, wires)
    res = r.explore(first=first)
    ok = not (res["data"] or res["deadlocks"] or res["unlive"] or res["hazards"])
    line = ("[first failure] " if first else "") + "%s region=%s holder=%d bits=%d M=%d rt=%s broad=%d %s: %d states  hazards %d  data %d  deadlocks %d  " \
           "unlive %d  %s" % (kinds, region, holder, bits, M, ",".join(sorted(rts)) or "none", broad,
                              "wires" if wires else "zero-skew", res["states"], len(res["hazards"]), len(res["data"]),
                              len(res["deadlocks"]), len(res["unlive"]), "PASS" if ok else "FAIL")
    if not quiet:
        print(line)
        if res["data"]:
            err, ks, g = res["data"][0]
            print("  first data error: %s (firing %s)\n    path: %s %s" % (err, g, r.path(res["pred"], ks), g))
        if res["deadlocks"]:
            d = res["deadlocks"][0]
            print("  first deadlock: %s\n    path: %s" % ({k: d[k] for k in r.ctrl if not k.startswith("e")},
                                                        r.path(res["pred"], r.key(d))))
        if res["hazards"]:
            for (g, o), ks in list(res["hazards"].items())[: (20 if verbose else 3)]:
                print("  hazard: %s disables %s after %s" % (g, o, r.path(res["pred"], ks)))
    return ok, res, line


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("ring")
    ap.add_argument("--region", default="none")
    ap.add_argument("--holder", type=int, default=0)
    ap.add_argument("--bits", type=int, default=2)
    ap.add_argument("-M", type=int, default=4)
    ap.add_argument("--rt", default="A,CAP,HOLD")
    ap.add_argument("--broad", type=int, default=1)
    ap.add_argument("--zero-skew", action="store_true")
    ap.add_argument("-v", action="store_true")
    ap.add_argument("--first", action="store_true", help="stop at the first failure (a FAIL witness; counts partial)")
    a = ap.parse_args(argv)
    region = None if a.region == "none" else int(a.region)
    rts = [x for x in a.rt.split(",") if x and x != "none"]
    ok, _, _ = run(a.ring, region, a.holder, a.bits, a.M, rts, a.broad, not a.zero_skew, a.v, first=a.first)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
