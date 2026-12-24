#!/usr/bin/env python3
# (helper h13b copy of helper dctl's keep/eg/whatif_dctl.py, research/data/dctl; only the import path changed: --tools DIR, default research/tools/eventgraph)
"""whatif_dctl.py GRAPHDIR EDIT [EDIT ...] -- research/tools/eventgraph/whatif.py (imported, not edited: a memo key)
plus one edit, `dctl:CELL[:broad]`: one link stage's C-element replaced by SEPTEMBER's decoupled controller
bd_link_dctl (cells/rtl/bd_link.v; LDN=0), the cell helper dctl puts on varshift's ulink_n_trueResult_24 stage 0:
    b   set req_in.ld.~ack_out   reset ack_out.~ld       (capture node; the forward request reads b)
    a   set req_in.b.ld          reset ~req_in.~ld       (the acknowledge users read a)
    ld  set lt.~a                reset a
    lt  = ~b.~a(.~ack_out if broad)    (lt falls on b's rise -- the capture; rises when b, a (and ack_out) are low)
Timed as AND-causality (each edge after the last of its enabling inputs). Weights: the external arcs (Rin, Aout) keep
the replaced C-element's wire + arc; each internal arc takes wint = the median of those four (whatif.deco's rule).
Event indices (token m): b.R, a.R, lt.F, ld.F at m; b.F, a.F at m + lF (lF as the old C's fall); lt.R and ld.R that
enable token m at m - 1 + lF. Other EDITs are whatif.py's. Prints whatif.py's period line."""
import sys, os, statistics as st
if "--tools" in sys.argv:          # the eventgraph tools (maxplus.py, whatif.py): --tools DIR, default the repo's
    _i = sys.argv.index("--tools"); TOOLS = sys.argv[_i + 1]; del sys.argv[_i:_i + 2]
else:
    TOOLS = "research/tools/eventgraph"
sys.path.insert(0, TOOLS)
import whatif  # noqa: E402


class G2(whatif.G):
    def dctl(self, cell, broad=True):
        sc = self.stage_cells()
        if cell not in sc: raise ValueError("dctl: %s is not a link stage" % cell)
        inst, k, nst = sc[cell]
        cn = {n["edge"]: n["id"] for n in self.nodes if n.get("cell") == cell}
        if set(cn) != {"R", "F"}: raise ValueError("dctl: %s not in the graph" % cell)
        ins = [a for a in self.arcs if a["v"] in cn.values()]
        same = [a for a in ins if self.nodes[a["u"]]["edge"] == self.nodes[a["v"]]["edge"]]
        opp = [a for a in ins if self.nodes[a["u"]]["edge"] != self.nodes[a["v"]]["edge"]]
        rin = {self.nodes[a["v"]]["edge"]: a for a in same}
        aout = {self.nodes[a["v"]]["edge"]: a for a in opp}
        if set(rin) != {"R", "F"} or set(aout) != {"R", "F"} or len(same) != 2 or len(opp) != 2:
            raise ValueError("dctl: %s inputs are not (Rin, Aout): %d same %d opposite" % (cell, len(same), len(opp)))
        t, par, ports = self.verilog()[inst]
        own = "bridge_i.udut.%s." % inst + ("" if nst == 1 else "many.stage[%d].u." % k)
        nxt = "bridge_i.udut.%s.many.stage[%d].u.ctl" % (inst, k + 1)
        cons = set()
        if k == nst - 1:
            for n in self.downstream(ports["req_out"][0]): cons |= self.listing(n)
            cons = {c for c in cons - {inst} if self.verilog()[c][0] != "bd_fork"}
        outs = [a for a in self.arcs if a["u"] in cn.values()]

        def fwd(a):
            v = self.nodes[a["v"]]; c = v.get("cell", "")
            return c.startswith(own + "rdly") or c.startswith(nxt) or v["inst"] in cons
        ph = {e: self.nodes[cn[e]]["phase"] for e in "RF"}
        lF = 1 if ph["F"] < ph["R"] else 0
        ids = {}
        for nm in ("b", "a", "ld", "lt"):
            for e in "RF":
                ids[(nm, e)] = len(self.nodes)
                self.nodes.append(dict(id=len(self.nodes), name="%s.dctl.%s" % (cell, nm), edge=e, phase=ph[e],
                                       inst=inst, cell="%s.dctl.%s" % (cell, nm)))
        idx = {("b", "R"): 0, ("a", "R"): 0, ("lt", "F"): 0, ("ld", "F"): 0, ("b", "F"): lF, ("a", "F"): lF,
               ("lt", "R"): lF - 1, ("ld", "R"): lF - 1}
        wint = st.median([rin["R"]["w"], rin["F"]["w"], aout["R"]["w"], aout["F"]["w"]])
        new = []

        def add(u, v, w, o): new.append(dict(u=u, v=v, w=w, o=o, slack=0, kind="dctl", pin=""))

        def internal(s, tg, extra=0):   # s / tg = (node, edge); extra: tokens between them (source of an earlier token)
            add(ids[s], ids[tg], wint, idx[tg] - idx[s] + extra)
        oRR, oRF = rin["R"]["o"], rin["F"]["o"]          # C.R_m <- Rin.R, C.F_m <- Rin.F
        oAF, oAR = aout["R"]["o"], aout["F"]["o"]        # C.R_m <- Aout.F_{m-1}, C.F_m <- Aout.R_m
        # b.R_m <- Rin.R_m, ld.R_m, Aout.F_{m-1}
        add(rin["R"]["u"], ids[("b", "R")], rin["R"]["w"], oRR)
        add(aout["R"]["u"], ids[("b", "R")], aout["R"]["w"], oAF)
        internal(("ld", "R"), ("b", "R"))
        # b.F_m <- Aout.R_m, ld.F_m
        add(aout["F"]["u"], ids[("b", "F")], aout["F"]["w"], oAR)
        internal(("ld", "F"), ("b", "F"))
        # a.R_m <- Rin.R_m, b.R_m, ld.R_m
        add(rin["R"]["u"], ids[("a", "R")], rin["R"]["w"], oRR)
        internal(("b", "R"), ("a", "R")); internal(("ld", "R"), ("a", "R"))
        # a.F_m <- Rin.F_m, ld.F_m
        add(rin["F"]["u"], ids[("a", "F")], rin["F"]["w"], oRF)
        internal(("ld", "F"), ("a", "F"))
        # ld.F_m <- a.R_m ; ld.R_m <- lt.R_m, a.F_{m-1}
        internal(("a", "R"), ("ld", "F"))
        internal(("lt", "R"), ("ld", "R")); internal(("a", "F"), ("ld", "R"), 1)
        # lt.F_m <- b.R_m ; lt.R_m <- b.F_{m-1}, a.F_{m-1} (, Aout.F_{m-1})
        internal(("b", "R"), ("lt", "F"))
        internal(("b", "F"), ("lt", "R"), 1); internal(("a", "F"), ("lt", "R"), 1)
        if broad:   # C.R_m <- Aout.F_{m-1} had offset oAF at index m; lt.R_m is at m-1+lF
            add(aout["R"]["u"], ids[("lt", "R")], aout["R"]["w"], oAF - 1 + lF)
        for a in outs:
            e = self.nodes[a["u"]]["edge"]
            a["u"] = ids[("b" if fwd(a) else "a", e)]
        self.arcs = [a for a in self.arcs if a["v"] not in cn.values()] + new
        return self

    def apply(self, ed):
        p = ed.split(":")
        if p[0] == "dctl":
            c = p[1] if p[1].startswith("bridge_i") else "bridge_i.udut." + p[1]
            return self.dctl(c, broad=not (len(p) > 2 and p[2] == "early"))
        return super().apply(ed)


if __name__ == "__main__":
    d = sys.argv[1]
    g = G2(d); base, _ = g.period()
    g2 = g.copy(); g2.__class__ = G2
    for ed in sys.argv[2:]: g2.apply(ed)
    lam, cyc = g2.period()
    by, flips = g2.describe(cyc)
    print("base %.0f ps  edited %.0f ps  delta %+.0f ps  (%s)" % (base, lam, lam - base, " ".join(sys.argv[2:])))
    print("  cycle stages: %s" % ", ".join(by))
    print("  polarity changes: %s" % ", ".join(flips))
