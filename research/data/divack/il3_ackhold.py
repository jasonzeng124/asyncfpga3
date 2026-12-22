#!/usr/bin/env python3
"""il3_ackhold.py -- formal A103's il3_ackpath.py (origin/claude/formal formal/tools-A/falsepath/, copied unchanged
except for the UHOLD variants below; helper divack, 2026-12-22): does a new uhold make the "uhold race" hold by
construction?

    python3 il3_ackhold.py            # all runs for all three uholds; exit 0 iff every expectation held

UHOLD variants (the only change to the circuit model; everything else is A103's model as it was):
  lut2    today's bdc: uhold = LUT2 OR(joined, z_ack); bd_join returns z_ack to both senders on its own wires.
  lut62   this change: uhold = ONE fractured LUT6_2 (I5 = 1).  O5 = joined | z_ack = tp[0]; O6 = z_ack = the ack
          bd_join returns to both senders.  The halves share the site's input pins, so the pin wire zw_u (z_ack ->
          uhold's I1) is ONE element read by both halves: tp0 reads zw_u, and the senders' wires read ackq (the O6
          half, its own element with an unbounded delay) which reads zw_u.
  lut3z   formal's option, as bdc builds the line today (BDC_FASTFALL=1, bd_delay_gated with gate = joined): uhold =
          LUT3 OR(joined, z_ack, z_req), z_req -> uhold on its own wire (zr_u).  z_req's fall follows joined's fall
          through the gated line's last LUT, with any delay.

--- A103's original docstring follows ---
il3_ackpath.py -- is the rule-A'm path that sizes if_loop_3's mux3 a false path?  (formal A103, research's on-call
ask of 2026-12-22 01:59 UTC)

An exhaustive interleaving check of the cells on the path, as bdc emits them for if_loop_3 s1 x2 at flow v30:

  sender A = ulink_n27 (bd_link, DELAY 0)   sender B = ulink_n28's last stage (bd_pipe, DELAY 0)
  udivsi0 (bdc/compute.py): joined = bd_join's C-tree of (a_req, b_req); a_ack = b_ack = z_ack (bd_join);
      udly (the matched line) from joined to z_req;
      uhold = LUT2 OR (joined, z_ack) = tp[0];  tp[i] = tp[i-1] & tp[0]  (the enable chain, here 2 links);
      a stage gated by the chain's tap: z_data bit = en & f(a_data, b_data)  (2 bits, so that a zeroing is always seen)
  ulink_n30 (bd_link, DELAY 0, DACK = FASTRISE line): c = C(z_req, ~ack_out); latch en = c; req_out = c;
      ack_in = z_ack = s[N] = s[N-1] | c  (FASTRISE: the rise in one LUT, the fall through the chain; here N = 2)
  consumer of n30 (umux3's y side): any four-phase consumer (ack_out follows req_out, each edge after any delay).

Semantics: every LUT, C-element and latch is its own element with an unbounded delay, and so is every wire branch
the question turns on (joined -> uhold.I0; z_ack -> uhold.I1, -> each sender; z_data -> n30's D pins; n30's node ->
its latch enable; uack's chain): an element whose wire is lumped into it carries that wire's delay, so no fork is
assumed isochronic except where one element reads another directly; one element fires at a time; an element fires only while excited (an excitation
withdrawn before it fires is filtered: inertial).  Every interleaving is explored (BFS over the reachable states).
The two environments (the senders' own sources) offer a new token whenever the four-phase protocol lets them, forever,
each with new data.

Named timing assumptions (each a guard on one element; each can be switched off):
  RT_A_DIV  the divider's rule A: z_req rises only when its data cone (both senders' latches and data wires, the join
            output's wire into uhold, uhold, the chain, the stage, the wires to n30's D pins) is quiet.
  RT_H_N30  rule H at link n30: once n30's node c has fallen, no D pin of n30's latch changes until the enable has
            fallen at the latch (rule H measures exactly this: the earliest release-path arrival at a D pin against
            the latest enable fall).
  RT_UHOLD  the race the trace's argument skips: z_ack's RISE reaches uhold's I1 pin before the fall of joined that
            z_ack's rise causes (through bd_join's ack_out = z_ack, both senders' controllers, their request wires and
            the C-tree) reaches uhold's I0 pin.  No rule in tighten.py / corner_audit.py times it.

Checked properties (violation = a reachable firing):
  P1  no D pin of n30's latch changes while the enable at the latch is 1 (the question: the path reaches n30's latch
      output while transparent);
  P2  uhold's output tp[0] does not change while n30's node c is 1 (the A'm path carries no transition at all while
      the latch is open);
  DL  no reachable deadlock; and n30 passes tokens (c rises and falls on some path, from every state: checked as
      'c toggles' being reachable from every reachable state, on the main configuration).

Exit 0 iff every expectation in RUNS holds (the main configuration has no violation and every negative control finds
its counterexample).  Untrusted search: Python, not Lean.

    python3 formal/tools-A/falsepath/il3_ackpath.py            # all runs, one counterexample trace per failing run
"""
import collections, sys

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
UHOLD = (sys.argv[1] if len(sys.argv) > 1 else "lut2")
assert UHOLD in ("lut2", "lut62", "lut3z"), UHOLD
buf("zw_u", "zack")                                       # z_ack -> uhold.I1
if UHOLD == "lut62":
    buf("ackq", "zw_u")                                   # uhold's O6 half: O6 = I1, from the SAME pin wire as O5
    buf("zw_A", "ackq")                                   # O6 -> sender A's controller (bd_join: a_ack = join_ack)
    buf("zw_B", "ackq")                                   # O6 -> sender B's controller
else:
    buf("zw_A", "zack")                                   # z_ack -> sender A's controller (bd_join: a_ack = z_ack)
    buf("zw_B", "zack")                                   # z_ack -> sender B's controller
if UHOLD == "lut3z":
    buf("zr_u", "zreq")                                   # z_req -> uhold.I2 (its own wire)
    node("tp0", "gate", ["jw_u", "zw_u", "zr_u"], lambda v: v[0] | v[1] | v[2])   # uhold, LUT3 OR
else:
    node("tp0", "gate", ["jw_u", "zw_u"], lambda v: v[0] | v[1])     # uhold's hold (LUT2 4'he, or the LUT6_2's O5)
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
        if name in ("tp0", "zack"):
            return "(" + " | ".join(v) + ")"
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


EXC = {v: _make_exc(v) for v in ("div", "plain")}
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
            elif i == JWU and not rising and cfg["RT_UHOLD"] and not (s >> ZWU) & 1:
                pass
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


RUNS_LUT2 = [
    # name, assumptions, expected: set of violated properties
    ("main: RT_A_DIV + RT_H_N30 + RT_UHOLD", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=1), set()),
    ("without RT_UHOLD (the uhold race)", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=0), {"P1", "P2"}),
    ("without RT_H_N30 (rule H at n30)", dict(RT_A_DIV=1, RT_H_N30=0, RT_UHOLD=1), {"P1"}),
    ("negative control: without RT_A_DIV (the divider's own rule A)", dict(RT_A_DIV=0, RT_H_N30=1, RT_UHOLD=1),
     {"P1", "P2"}),
    ("a sender whose datapath does not read z_ack (uhold := 1), without RT_UHOLD",
     dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=0, VARIANT="plain"), set()),
    ("the same sender, without RT_H_N30", dict(RT_A_DIV=1, RT_H_N30=0, RT_UHOLD=0, VARIANT="plain"), {"P1"}),
]
# The new uhold: RT_UHOLD is never assumed.  The main run must be clean with RT_A_DIV + RT_H_N30 only; dropping either
# must still fail (the model can fail: rule H and the divider's rule A are still needed, and still checked).
RUNS_LUT62 = [
    ("main: RT_A_DIV + RT_H_N30, WITHOUT RT_UHOLD", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=0), set()),
    ("without RT_H_N30 (rule H at n30), without RT_UHOLD", dict(RT_A_DIV=1, RT_H_N30=0, RT_UHOLD=0), {"P1"}),
    ("negative control: without RT_A_DIV, without RT_UHOLD", dict(RT_A_DIV=0, RT_H_N30=1, RT_UHOLD=0), {"P1", "P2"}),
]
# formal's LUT3 option on today's fast-fall line: it still needs the race (RT_UHOLD) in this model.
RUNS_LUT3Z = [
    ("RT_A_DIV + RT_H_N30 + RT_UHOLD", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=1), set()),
    ("without RT_UHOLD (z_req's gated fall can beat z_ack's rise to uhold)", dict(RT_A_DIV=1, RT_H_N30=1, RT_UHOLD=0),
     {"P1", "P2"}),
]
RUNS = {"lut2": RUNS_LUT2, "lut62": RUNS_LUT62, "lut3z": RUNS_LUT3Z}[UHOLD]


def main():
    ok = True
    print("UHOLD variant:", UHOLD, "--", len(NODES), "elements")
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
