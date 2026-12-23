#!/usr/bin/env python3
"""il3_ackfix.py MODEL -- formal A104 (research's on-call addendum of 2026-12-22 04:0x UTC, Q5): two changes to the
divider's uhold, in A103's interleaving model (il3_ackpath.py: every element and wire branch an unbounded inertial
delay, every interleaving, sources offering tokens forever). MODEL is one of:

  lut3     research's option (and A103's suggestion): uhold = LUT3 OR(joined, z_ack, z_req). z_req is the divider's
           udly output, bdc/compute.py's bd_delay_gated(.a(either), .gate(joined)): every stage but the first is
           s[i+1] = s[i] & joined, so z_req RISES through the whole line (guard RT_A_DIV, as in A103) but FALLS one gate
           after joined falls. Here zreq is that element (rise = the line, fall = the last stage's gate) and zr_u its
           wire to uhold's new pin. The race becomes: z_ack's rise at uhold.I1 against BOTH joined's fall at I0 and
           z_req's fall at I2. Named assumptions besides A103's: RT_UHOLD3 (z_req's fall does not reach I2 before z_ack's
           rise reaches I1) and RT_ZRISE (joined's fall does not reach I0 before z_req's RISE has reached I2, unless
           z_ack's rise already has).
  ackthru  not research's option: the join's acknowledge to its senders is taken THROUGH the uhold LUT (a LUT6_2,
           O6 = I0 | I1 = tp[0] as now, O5 = I1 = z_ack, and bd_join's a_ack = b_ack = O5 instead of z_ack). The
           senders then see z_ack only after it has reached uhold's I1 pin, so joined can fall only after that; uhold's
           O6 sees one input change (I0 falling with I1 = 1) and does not move. No race assumption on uhold.

Checked properties: P1, P2 and liveness, as il3_ackpath.py. Exit 0 iff every expectation in RUNS holds. Untrusted
search: Python, not Lean. The rest of the model (senders, chain, stage, link n30 with its FASTRISE uack, consumer) is
il3_ackpath.py's, unchanged.
    python3 formal/tools-A/falsepath/il3_ackfix.py lut3
    python3 formal/tools-A/falsepath/il3_ackfix.py ackthru
"""
import collections, sys
MODEL = sys.argv[1] if len(sys.argv) > 1 else ""
if MODEL not in ("lut3", "ackthru"):
    sys.exit("usage: il3_ackfix.py lut3|ackthru")


NODES = []          # (name, kind, inputs, func)
IDX = {}


def node(name, kind, ins=(), func=None):
    IDX[name] = len(NODES)
    NODES.append((name, kind, tuple(ins), func))


def buf(name, src):
    node(name, "gate", [src], lambda v: v[0])


# --- senders A (ulink_n27) and B (ulink_n28 stage 1), each with an ideal four-phase source
for k in "AB":
    node(f"envr_{k}", "env")                              # the source's request (env rules below)
    node(f"envd_{k}", "envd")                             # its data bit (toggles with each new request)
    node(f"cs_{k}", "C", [f"envr_{k}", f"zw_{k}"], ("p", "n"))   # bd_link_ctl: C(req_in, ~ack_out); req_out = cs
    node(f"qs_{k}", "latch", [f"envd_{k}", f"cs_{k}"])            # its latch (en = node; the sender's own H assumed)
# --- udivsi0
node("joined", "C", ["cs_A", "cs_B"], ("p", "p"))         # bd_join's C-tree (2 inputs: one C-element)
buf("jw_u", "joined")                                     # joined -> uhold.I0 (a wire of its own)
buf("zreq", "joined")                                     # uor + udly, lumped (guard RT_A_DIV on its rise)
buf("zw_u", "zack")                                       # z_ack -> uhold.I1
if MODEL == "ackthru":
    buf("o5", "zw_u")                                     # uhold's O5 = I1: z_ack passed through the uhold LUT
    buf("zw_A", "o5")                                     # O5 -> sender A's controller (a_ack = O5)
    buf("zw_B", "o5")                                     # O5 -> sender B's controller
    node("tp0", "gate", ["jw_u", "zw_u"], lambda v: v[0] | v[1])  # uhold O6, as now
else:
    buf("zw_A", "zack")                                   # z_ack -> sender A's controller (bd_join: a_ack = z_ack)
    buf("zw_B", "zack")                                   # z_ack -> sender B's controller
    buf("zr_u", "zreq")                                   # z_req -> uhold.I2 (the new pin)
    node("tp0", "gate", ["jw_u", "zw_u", "zr_u"], lambda v: v[0] | v[1] | v[2])   # uhold, LUT3 OR
buf("tp1", "tp0")                                                # tp[1] = tp[0] & tp[0]
node("tp2", "gate", ["tp1", "tp0"], lambda v: v[0] & v[1])       # tp[2] = tp[1] & tp[0]: the stage's enable
node("D0", "gate", ["tp2", "qs_A"], lambda v: v[0] & v[1])       # a gated stage bit (0 until its enable rises)
node("D1", "gate", ["tp2", "qs_B"], lambda v: v[0] & (1 - v[1]))
buf("Dp0", "D0"); buf("Dp1", "D1")                               # z_data -> n30's latch D pins (wires)
# --- ulink_n30
node("c", "C", ["zreq", "ao"], ("p", "n"))                # bd_link_ctl: C(req_in, ~ack_out)
buf("enw", "c")                                           # c -> latch enable pin (a wire of its own)
node("q0", "latch", ["Dp0", "enw"]); node("q1", "latch", ["Dp1", "enw"])
buf("s1", "c")                                            # uack (FASTRISE, N = 2): s[1] = c
node("zack", "gate", ["s1", "c"], lambda v: v[0] | v[1])  # s[2] = s[1] | c  = ack_in = the divider's z_ack
buf("ao", "c")                                            # the consumer (umux3's y side): any four-phase consumer

N = len(NODES)
for name, kind, ins, f in NODES:
    for i in ins:
        assert i in IDX, (name, i)
I = IDX
DATA_CONE = [I[x] for x in ("qs_A", "qs_B", "jw_u", "tp0", "tp1", "tp2", "D0", "D1", "Dp0", "Dp1")]


def bit(s, i):
    return (s >> i) & 1


INS = [tuple(I[x] for x in ins) for _, _, ins, _ in NODES]
CS = {k: I["cs_" + k] for k in "AB"}


def target(s, i):
    """The value element i is driven toward in state s (== its value when not excited)."""
    name, kind, ins, f = NODES[i]
    v = [(s >> j) & 1 for j in INS[i]]
    cur = bit(s, i)
    if kind == "gate":
        return f(v)
    if kind == "C":
        lit = [x if pol == "p" else 1 - x for x, pol in zip(v, f)]
        if all(lit):
            return 1
        if not any(lit):
            return 0
        return cur
    if kind == "latch":
        return v[0] if v[1] else cur
    if kind == "env":
        k = name[-1]
        ack = bit(s, CS[k])                       # the source sees the sender's node (its ack, uack ignored)
        return 1 if (cur == 0 and ack == 0) else (0 if (cur == 1 and ack == 1) else cur)
    if kind == "envd":
        return cur                                       # changes only with its request's rise (below)
    raise ValueError(kind)


def excited(s, i):
    return target(s, i) != bit(s, i)


def _expr_target(i, variant):
    """Python source for element i's target value in state s (an int)."""
    name, kind, ins, f = NODES[i]
    if variant == "plain" and name == "tp0":
        return "1"                                    # a sender whose datapath does not read its own z_ack
    b = lambda j: "((s >> %d) & 1)" % j
    v = [b(j) for j in INS[i]]
    cur = b(i)
    if kind == "gate":
        if name == "tp0" and len(v) == 3:
            return "(%s | %s | %s)" % tuple(v)
        if name in ("tp0", "zack"):
            return "(%s | %s)" % tuple(v)
        if name in ("tp2", "D0"):
            return "(%s & %s)" % tuple(v)
        if name == "D1":
            return "(%s & (1 - %s))" % tuple(v)
        assert len(v) == 1, name                      # a buffer / wire
        return v[0]
    if kind == "C":
        lit = [x if pol == "p" else "(1 - %s)" % x for x, pol in zip(v, f)]
        return "(1 if (%s) else (0 if not (%s) else %s))" % (" and ".join(lit), " or ".join(lit), cur)
    if kind == "latch":
        return "(%s if %s else %s)" % (v[0], v[1], cur)
    if kind == "env":
        ack = b(CS[name[-1]])
        return "(1 if (%s == 0 and %s == 0) else (0 if (%s == 1 and %s == 1) else %s))" % (cur, ack, cur, ack, cur)
    if kind == "envd":
        return cur
    raise ValueError(kind)


def _make_exc(variant):
    """The excitation mask of a state, as one generated function (the same as excited(), 30x faster)."""
    src = ["def _exc(s):", "    e = 0"]
    for i in range(len(NODES)):
        src.append("    if %s != ((s >> %d) & 1): e |= %d" % (_expr_target(i, variant), i, 1 << i))
    src.append("    return e")
    env = {}
    exec("\n".join(src), env)
    return env["_exc"]


EXC = {v: _make_exc(v) for v in ("div",)}
CONE_MASK = sum(1 << j for j in DATA_CONE)
ZREQ, DP0, DP1, JWU, ZWU, CI, ENW = (I[x] for x in ("zreq", "Dp0", "Dp1", "jw_u", "zw_u", "c", "enw"))
ENVR = {I["envr_" + k]: I["envd_" + k] for k in "AB"}


def moves(s, cfg):
    """[(element, new state)] for every element allowed to fire in s under cfg."""
    e = EXC[cfg.get("VARIANT", "div")](s)
    out = []
    i = 0
    while e >> i:
        if (e >> i) & 1:
            new = s ^ (1 << i)
            rising = not (s >> i) & 1
            if i == ZREQ and rising and cfg["RT_A_DIV"] and (e & CONE_MASK):
                pass
            elif (i == DP0 or i == DP1) and cfg["RT_H_N30"] and not (s >> CI) & 1 and (s >> ENW) & 1:
                pass
            elif i == JWU and not rising and cfg.get("RT_UHOLD") and not (s >> ZWU) & 1:
                pass
            elif MODEL == "lut3" and i == I["zr_u"] and not rising and cfg.get("RT_UHOLD3") and not (s >> ZWU) & 1:
                pass                                   # z_req's fall reaches I2 only after z_ack's rise reached I1
            elif (MODEL == "lut3" and i == JWU and not rising and cfg.get("RT_ZRISE")
                  and not (s >> I["zr_u"]) & 1 and not (s >> ZWU) & 1):
                pass                                   # joined's fall reaches I0 only after z_req's rise reached I2
            else:
                if i in ENVR and rising:
                    new ^= 1 << ENVR[i]                # a new token: new data with the new request
                out.append((i, new))
        i += 1
    return out


def violations(s, i, new):
    """Properties broken by firing element i in state s."""
    name = NODES[i][0]
    bad = []
    if name in ("Dp0", "Dp1") and bit(s, I["enw"]) == 1:
        bad.append("P1 (n30 D pin %s changes while its latch enable is 1; c = %d)" % (name, bit(s, I["c"])))
    if name == "tp0" and bit(s, I["c"]) == 1:
        bad.append("P2 (uhold output tp[0] changes while n30's node c is 1)")
    return bad


def explore(cfg, want_live=False):
    s0 = 0                                               # reset: every node, wire and latch 0 (latches' Q = 0)
    seen = {s0: None}
    q = collections.deque([s0])
    first_bad = {}
    dead = 0
    edges = collections.defaultdict(list) if want_live else None
    while q:
        s = q.popleft()
        mv = moves(s, cfg)
        if not mv:
            dead += 1
        for i, t in mv:
            for b in violations(s, i, t):
                kind = b[:2]
                if kind not in first_bad:
                    first_bad[kind] = (b, s, i)
            if want_live:
                edges[s].append((i, t))
            if t not in seen:
                seen[t] = (s, i)
                q.append(t)
    live = None
    if want_live:
        # from every reachable state, can n30's node c still both rise and fall?  (backward reachability from the
        # states where c fires)
        ci = I["c"]
        for direction in (0, 1):                          # 0: c rises, 1: c falls
            goal = {s for s in edges for i, t in edges[s] if i == ci and bit(s, ci) == direction}
            back = collections.defaultdict(list)
            for s in edges:
                for i, t in edges[s]:
                    back[t].append(s)
            ok = set(goal)
            stack = list(goal)
            while stack:
                x = stack.pop()
                for p in back[x]:
                    if p not in ok:
                        ok.add(p)
                        stack.append(p)
            missing = len(seen) - len(ok)
            live = (live or []) + [("c rises" if direction == 0 else "c falls", missing)]
    return seen, first_bad, dead, live


def trace(seen, s, i):
    """The firing sequence from reset to state s, then element i."""
    path = []
    while seen[s] is not None:
        p, j = seen[s]
        path.append((j, s))
        s = p
    path.reverse()
    out = []
    for j, st in path:
        out.append("%s%s" % (NODES[j][0], "+" if bit(st, j) else "-"))
    return out


RUNS = {
    "lut3": [
        ("lut3 with A103's RT_UHOLD (z_ack's rise at I1 before joined's fall at I0): the new pin breaks nothing",
         dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=1), set()),
        ("lut3 with no race assumption on uhold (false by construction? no if this fails)",
         dict(RT_A_DIV=1, RT_H_N30=1), {"P1", "P2"}),
        ("lut3 with the races the new pin offers instead: RT_ZRISE (z_req's rise at I2 before joined's fall at I0) "
         "+ RT_UHOLD3 (z_req's fall at I2 after z_ack's rise at I1)",
         dict(RT_A_DIV=1, RT_H_N30=1, RT_ZRISE=1, RT_UHOLD3=1), set()),
        ("lut3 with RT_UHOLD3 alone", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD3=1), {"P1", "P2"}),
        ("lut3 with RT_ZRISE + RT_UHOLD3, without RT_H_N30 (control: must fail)",
         dict(RT_A_DIV=1, RT_H_N30=0, RT_ZRISE=1, RT_UHOLD3=1), {"P1"}),
    ],
    "ackthru": [
        ("ackthru main: RT_A_DIV + RT_H_N30, NO race assumption on uhold", dict(RT_A_DIV=1, RT_H_N30=1), set()),
        ("ackthru without RT_H_N30 (control: must fail)", dict(RT_A_DIV=1, RT_H_N30=0), {"P1"}),
    ],
}[MODEL]


def main():
    ok = True
    for name, cfg, want in RUNS:
        main_run = not want
        seen, bad, dead, live = explore(cfg, want_live=main_run)
        got = set(bad)
        verdict = "as expected" if got == want else "UNEXPECTED (want %s)" % (sorted(want) or "none")
        ok &= got == want
        print("== %s: %d reachable states, %d deadlocked; violated: %s -- %s"
              % (name, len(seen), dead, sorted(got) or "none", verdict))
        if live is not None:
            for what, missing in live:
                print("   liveness: '%s' reachable from %s reachable states" % (
                    what, "ALL" if missing == 0 else "all but %d" % missing))
                ok &= missing == 0
            ok &= dead == 0
        for k in sorted(bad):
            b, s, i = bad[k]
            tr = trace(seen, s, i)
            print("   %s" % b)
            print("   shortest trace (%d firings): %s" % (len(tr) + 1, " ".join(tr + [NODES[i][0] + ("+" if not bit(s, i) else "-")])))
    print("RESULT:", "PASS (every expectation held)" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
