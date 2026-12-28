#!/usr/bin/env python3
"""dctl_ring_si.py -- state-space check of bd_link_dctl (cells/rtl/bd_link.v; cells/verify/decoupled_si.py's equations)
in the place helper dctl puts it: the capture of a fused loop body on its one-token ring (varshift x4: uxori15 ->
ucond_br16 -> ulink_n_trueResult_24 -> umux1 -> ulink_n57 -> uxori15).

The ring, every gate with arbitrary delay unless an --rt assumption below says otherwise:
    N   ulink_n57, Muller:      cN = C(rN, ~aR)      latch NQ follows its D while cN = 1
    R   the fused region:       Rd := f(NQ)          (the datapath, a ghost token number mod M)
                                Z  := cN, rising only once Rd == f(NQ)   (the matched line: bundling ASSUMED, as the
                                                       sizer's rule makes it; Z falls with cN, the FASTFALL line)
                                aR = the region's ack = B0's ack (steer and join acks are wires here)
    B0  the capture stage:      bd_link_dctl (b, a, ld, lt; LDN=0 so s = 1) or Muller (--b0 muller)
    B1  (pipe stage 1) Muller:  c1 = C(b0_out, ~cN)  latch B1Q follows B0Q while c1 = 1   (--stages 1: no B1)
    umux1 and ucond_br16 are wires (the loop arm is always selected inside the loop).
Latches: a transparent latch's Q follows its D as its own gate (arbitrary delay). Ghost data: token numbers mod M; the
region adds 1. A latch that closes holding anything but the token its stage was offered is a DATA error; so is the
region's request rising on stale data (excluded by construction: Z waits for Rd).

Assumptions (each one a relative-timing constraint the routed audit / GLS must measure; --rt picks them):
    bundle   bundled data: every latch's Q and the region's data settle before any control gate moves (the matched
             delays; the flow's rules A / I / L) -- except B0's own D -> Q under the dctl, which is `capture`
    env      decoupled_si.py's: while B0's lt is excited, gates outside B0 hold still (lt is one LUT arc from b / a)
    capture  rule K, the capture condition: while lt is excited to FALL, B0's Q update (D -> Q + its feedback wire) wins
             over it, i.e. Q has followed D before the enable closes
Checks: hazards (a control gate disabled before it fired), data errors at every latch close, deadlocks, states from which
the initial state cannot be reached. Exit 0 only when data / deadlocks / unreturned are empty and, with --rt env, no
control hazard either.

    dctl_ring_si.py [--b0 dctl|muller] [--broad 0|1] [--stages 2|1] [--rt bundle,env,capture (default) | ...] [-M 3]
"""
import argparse
import sys
from collections import deque

CTRL_B0 = ["b", "a", "ld", "lt"]


class Ring:
    def __init__(self, b0="dctl", broad=1, stages=2, rt=("bundle", "env", "capture"), M=3):
        self.b0, self.broad, self.stages, self.rt, self.M = b0, broad, stages, set(rt), M
        if b0 == "dctl":
            self.ctrl = ["b", "a", "ld", "lt", "cN", "Z"] + (["c1"] if stages == 2 else [])
        else:
            self.ctrl = ["c0", "cN", "Z"] + (["c1"] if stages == 2 else [])
        self.data = ["Rd", "B0Q", "NQ"] + (["B1Q"] if stages == 2 else [])
        self.order = sorted(self.ctrl + self.data) + ["exp0", "exp1", "expN"]

    # -- the initial state: N holds token 0 (cN = 1), B0 and B1 empty, the region's data stale -------------------------
    def init(self):
        s = dict(cN=1, Z=0, Rd=0, B0Q=0, NQ=0, exp0=1, exp1=1, expN=1)
        if self.b0 == "dctl":
            s.update(b=0, a=0, ld=1, lt=1)
            if self.stages == 1 and self.broad:          # lt = ~b.~a.~ack_out with N full: closed at start
                s["lt"] = 0
        else:
            s.update(c0=0)
        if self.stages == 2:
            s.update(c1=0, B1Q=0)
        return s

    def key(self, s):
        return tuple(s[k] for k in self.order)

    # wires
    def b0_req(self, s):  # B0's request out
        return s["b"] if self.b0 == "dctl" else s["c0"]

    def b0_ack(self, s):  # B0's ack to the region
        return s["a"] if self.b0 == "dctl" else s["c0"]

    def b0_en(self, s):   # B0's latch enable
        return s["lt"] if self.b0 == "dctl" else s["c0"]

    def b0_aout(self, s):  # the ack B0 sees from downstream
        return s["c1"] if self.stages == 2 else s["cN"]

    def n_req_in(self, s):
        return s["c1"] if self.stages == 2 else self.b0_req(s)

    def n_d(self, s):
        return s["B1Q"] if self.stages == 2 else s["B0Q"]

    def nxt(self, s):
        n = {}
        f = (s["NQ"] + 1) % self.M
        Zin, aout = s["Z"], self.b0_aout(s)
        if self.b0 == "dctl":
            B, A, Ld = s["b"], s["a"], s["ld"]
            n["b"] = (1 - (aout & (1 - Ld))) if B else (Zin & Ld & (1 - aout))
            n["a"] = (Zin | Ld) if A else (Zin & B & Ld)
            n["ld"] = (1 - A) if Ld else (s["lt"] & 1 & (1 - A))          # LDN = 0: s = 1
            gate = aout if self.broad else 0
            n["lt"] = (1 - B) & (1 - A) & (1 - gate)
        else:
            c0 = s["c0"]
            n["c0"] = (Zin | (1 - aout)) if c0 else (Zin & (1 - aout))    # C(req_in, ~c_next)
        if self.stages == 2:
            r, c1 = self.b0_req(s), s["c1"]
            n["c1"] = (r | (1 - s["cN"])) if c1 else (r & (1 - s["cN"]))
        r, aR, cN = self.n_req_in(s), self.b0_ack(s), s["cN"]
        n["cN"] = (r | (1 - aR)) if cN else (r & (1 - aR))
        # the matched line rises only once N's latch shows the token N was given (NQ == its D) and the region has
        # computed from it (Rd == f(NQ)): bundling, ASSUMED (the sizer's rule A makes it); it falls with cN (FASTFALL)
        valid = s["NQ"] == self.n_d(s) and s["Rd"] == f
        n["Z"] = 0 if not cN else (1 if (s["Z"] or valid) else 0)
        n["Rd"] = f
        n["B0Q"] = s["Rd"] if self.b0_en(s) else s["B0Q"]
        if self.stages == 2:
            n["B1Q"] = s["B0Q"] if s["c1"] else s["B1Q"]
        n["NQ"] = self.n_d(s) if cN else s["NQ"]
        return n

    def excited(self, s):
        n = self.nxt(s)
        return [k for k in self.ctrl + self.data if n[k] != s[k]]

    def enabled(self, s):
        n = self.nxt(s)
        g = [k for k in self.ctrl + self.data if n[k] != s[k]]
        # bundling (rules A / I / L, the matched delays): data settles before any control gate moves -- EXCEPT B0's
        # own latch under the dctl, whose D -> Q race against lt is the capture condition modelled by --rt capture
        fast = [k for k in g if k in self.data and not (k == "B0Q" and self.b0 == "dctl")]
        if fast and "bundle" in self.rt:
            return fast
        if self.b0 == "dctl" and "lt" in g:
            if "env" in self.rt:                         # lt is stale: everything outside B0 holds still
                g = [k for k in g if k in CTRL_B0 or k == "B0Q"]
            if "capture" in self.rt and s["lt"] == 1 and s["B0Q"] != s["Rd"]:
                g = [k for k in g if k != "lt"]          # rule K: Q follows D before the enable closes
        return g

    def fire(self, s, k):
        """returns (state, data error or None)"""
        t = dict(s)
        t[k] = 1 - s[k] if k in self.ctrl else self.nxt(s)[k]
        err = None
        # latch closes: what it holds must be the token its stage was offered
        if k == self.b0en_name() and s[k] == 1:          # B0 closes (lt falls / c0 falls)
            if self.b0 == "dctl":                         # dctl: closes on capture -> holds the NEW token
                if s["B0Q"] != s["exp0"]:
                    err = "B0 captured %d, expected %d" % (s["B0Q"], s["exp0"])
                t["exp0"] = (s["exp0"] + 1) % self.M
            else:                                         # Muller: closes after the token was taken downstream
                if s["B0Q"] != s["exp0"]:
                    err = "B0 closed on %d, expected %d" % (s["B0Q"], s["exp0"])
                t["exp0"] = (s["exp0"] + 1) % self.M
        if self.stages == 2 and k == "c1" and s["c1"] == 1:
            if s["B1Q"] != s["exp1"]:
                err = "B1 closed on %d, expected %d" % (s["B1Q"], s["exp1"])
            t["exp1"] = (s["exp1"] + 1) % self.M
        if k == "cN" and s["cN"] == 1:                    # N closes after the region took its token
            want = (s["expN"] - 1) % self.M               # token 0 is the initial one
            if s["NQ"] != want:
                err = "N closed on %d, expected %d" % (s["NQ"], want)
            t["expN"] = (s["expN"] + 1) % self.M
        return t, err

    def b0en_name(self):
        return "lt" if self.b0 == "dctl" else "c0"

    def explore(self):
        s0 = self.init()
        seen = {self.key(s0): s0}
        pred = {self.key(s0): None}
        st = [s0]
        res = dict(hazards=[], data=[], deadlocks=[], states=0)
        succ = {}
        while st:
            s = st.pop()
            g = self.enabled(s)
            if not g:
                res["deadlocks"].append(s)
            for k in g:
                t, err = self.fire(s, k)
                if err:
                    res["data"].append((err, s, k))
                # hazards on the gates' own excitation (not on the scheduling the --rt assumptions impose)
                x1, x2 = self.excited(s), self.excited(t)
                for o in x1:
                    if o != k and o in self.ctrl and o not in x2:
                        # a control gate disabled before it fired (data gates re-follow by design)
                        res["hazards"].append((s, k, o))
                succ.setdefault(self.key(s), set()).add(self.key(t))
                if self.key(t) not in seen:
                    seen[self.key(t)] = t
                    pred[self.key(t)] = (self.key(s), k)
                    st.append(t)
        # liveness: from every reachable state B0 can still capture again (the initial state itself is a transient --
        # the region's data starts stale -- so "back to the initial state" is not the test)
        cap = self.b0en_name()
        home = {self.key(x) for x in seen.values() if cap in self.enabled(x) and x[cap] == 1}
        rev = {}
        for a, bs in succ.items():
            for b in bs:
                rev.setdefault(b, set()).add(a)
        back, dq = set(home), deque(home)
        while dq:
            x = dq.popleft()
            for y in rev.get(x, ()):
                if y not in back:
                    back.add(y)
                    dq.append(y)
        res["unreturned"] = [k for k in seen if k not in back]
        res["states"] = len(seen)
        res["pred"] = pred
        return res

    def path(self, pred, s):
        out, cur = [], self.key(s)
        while pred.get(cur):
            a, k = pred[cur]
            v = dict(zip(self.order, cur))[k]
            out.append("%s%s" % (k, ("=%d" % v) if k in self.data else ("+" if v else "-")))
            cur = a
        return " ".join(reversed(out))


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--b0", default="dctl", choices=("dctl", "muller"))
    ap.add_argument("--broad", type=int, default=1, choices=(0, 1))
    ap.add_argument("--stages", type=int, default=2, choices=(1, 2))
    ap.add_argument("--rt", default="bundle,env,capture")
    ap.add_argument("-M", type=int, default=3)
    ap.add_argument("-v", action="store_true")
    a = ap.parse_args(argv)
    rt = [x for x in a.rt.split(",") if x and x != "none"]
    r = Ring(a.b0, a.broad, a.stages, rt, a.M)
    res = r.explore()
    print("b0=%s broad=%d stages=%d rt=%s M=%d: %d states" % (a.b0, a.broad, a.stages, ",".join(rt) or "none", a.M,
                                                               res["states"]))
    for k in ("hazards", "data", "deadlocks", "unreturned"):
        print("  %-10s %d" % (k, len(res[k])))
    if res["data"]:
        err, s, k = res["data"][0]
        print("  first data error: %s  (firing %s)\n    path: %s" % (err, k, r.path(res["pred"], s) + " " + k))
    if res["deadlocks"]:
        s = res["deadlocks"][0]
        print("  first deadlock: %s\n    path: %s" % ({k: s[k] for k in r.ctrl}, r.path(res["pred"], s)))
    if a.v and res["hazards"]:
        seen = set()
        for s, k, o in res["hazards"]:
            if (k, o) in seen:
                continue
            seen.add((k, o))
            print("  hazard: %s disables %s after %s" % (k, o, r.path(res["pred"], s)))
    ok = not (res["data"] or res["deadlocks"] or res["unreturned"]) and ("env" not in rt or not res["hazards"])
    print("  VERDICT", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
