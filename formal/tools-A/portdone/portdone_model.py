#!/usr/bin/env python3
"""portdone_model.py VARIANT OBLIGATION [RT...] -- formal A105 (research's on-call ask of 2026-12-22, "PORT DONE",
research/data/validation/trace/portlap/REPORT.md section 4): an exhaustive interleaving check of the root of an
arbitrated memory port with a host slot, as bdc/mem.py emits it today and with portlap's draft (portdone.patch).

VARIANT
  pd      the draft: uportdone = ONE LUT6_2 (INIT 64'h00E8_00E8_FFFF_0A0A), pins I0 R0, I1 m_ack, I2 k_ack (its own O6,
          routed back), I3 rst (0), I4 h_req, I5 1; O6 = k_ack (the root arbiter's A0), O5 = m_req.  uhphase = LUT6_2
          00EA_00EA_C0C0_C0C0 (I0 h_req, I1 m_ack, I2 hphase): O6 hphase, O5 h_ack.
  pda     formal's alternative (not research's): uhphase as today (O5 = m_ack & ~hphase), uportdone reads that O5 at
          I1 instead of m_ack, h_ack on its own gate as today; uportdone's INIT as the draft's.
  neg     the draft's own negative control (INIT 64'h00A8_00A8_FFFF_0A0A: O6 = R0 & (m_ack | k_ack)).
  today   bdc/mem.py now: m_req = R0 | h_req (one LUT); uhphase = LUT6_2 00EA_00EA_0C0C_0C0C: O6 hphase, O5 A0 =
          m_ack & ~hphase; h_ack = m_ack & hphase (its own gate, its own m_ack wire).
Every LUT is evaluated from its INIT, not from a reading of it.

The rest (all variants): the root bd_arbiter as cells/rtl/bd_arb.v (ustate 64'hFFF0_FFB2_ACAC_ACAC: q on O6, R0 on
O5, q frozen while A0; ugrant 64'h0C0C_0C0C_A0A0_A0A0; A1 / A2 = bd_c2(g, A0)), trusted: its internal feedback and its
own input forks are direct reads (CLAUDE.md "trust the arbiter").  Two kernel clients at the root (a subtree is a
four-phase client like a slot) is a LOAD station as bdc/mem.py emits it: udone = C(A, ~z_ack) (rises on the port's
ack, falls once its consumer acked and the port's ack fell), the claim r drops at done, CAPTURE open = ~done & ~z_ack
(ucapen), any four-phase consumer z_ack on done; the next claim comes once done, z_ack are 0 and CAPTURE reopened.  The RAM
(bd_mem): m_req -> the DSETUP line (one element) -> ram_clk (LUT1) -> the DCO line (one element) -> m_ack; the rising
edge of ram_clk is the access; the RAM samples its address at `samp` (one element after ram_clk); DOADO changes once
after each edge (`dout`).  The payload selects at the RAM's pins: s1w / s2w (the grants through the mux), shw (the
host's request, the host slot's select).

Semantics (as il3_ackpath.py): every element (LUT output, C-element, wire branch) has an unbounded inertial delay; one
fires at a time; every interleaving is explored (BFS).  Wire branches that are their own elements: R0 -> uportdone.I0
(R0w), m_ack -> uportdone.I1 (mpk), m_ack -> uhphase.I1 (mph), m_ack -> today's h_ack gate (mhh), h_req -> uportdone.I4
(hqp), h_req -> uhphase.I0 (hqh), A0 -> the arbiter (a0w), k_ack -> uportdone.I2 (kfb, unless RT_FB).  Library
C-elements (bd_c2, uhphase's hphase, the arbiter's q) read their own output directly (the library's assumption).

OBLIGATION (how the host and the kernel hand the port over; the bench alternates them, research/data/suite/bench):
  full   a side may start only when the whole port is at rest (every element settled, every request and ack 0);
  ack    a side may start when the other side's requests and acknowledges are 0 as that side sees them (the kernel
         clients' r / A; the host's h_req / h_ack): each waits for its own acknowledge's fall;
  req    research's statement: h_req rises only while R0, m_ack and both claims are 0; a claim rises only while h_req
         is 0 (no phase).
RT (timing assumptions, each a guard; the default set is all of them):
  RT_DSETUP  ram_clk rises only when the grants and the select wires are settled (rule B);
  RT_HOLD    no select wire changes between ram_clk's rise and the RAM's sample (address hold);
  RT_DCO     m_ack rises only after DOADO has changed for the edge (rule C);
  RT_CAP     DOADO does not change while a load's capture latch is still open over its own data (CAPTURE vs the next
             edge's clock-to-out);
  RT_FB      uportdone's k_ack reaches its own I2 pin before anything else moves (a C-element's feedback, as every
             bd_c2's; without it kfb is a wire with an unbounded delay);
  RT_UCAP    a station's ucapen closes CAPTURE before the station's own handshake returns (done falls only after
             ucapen has responded to its rise: one LUT against the loop claim -> arbiter -> A0 -> A -> done; as today);
  RT_HQ      (today only) h_req's branch into uhphase, and hphase's rise, come before the RAM's answer reaches
             uhphase (one wire and one LUT against m_req's OR, the DSETUP line, the RAM and the DCO line);
  RT_MHH     (today only) m_ack's branches into uhphase and into the separate h_ack gate taken as one wire (an
             isochronic fork against the host's loop);
  RT_MFORK   (pd / neg only) m_ack's branches into uportdone and into uhphase taken as one wire (the fork's skew
             against the bench's handover loop, as RT_MHH is for today's h_ack gate);
  RT_HP      the host issues its next h_req only after hphase has reset from its last access (today's uhphase too: its
             O6 against a loop through its own O5, the host sequencer, h_req and the RAM).
Properties (a violation is a reachable firing):
  SEL   at each ram_clk rise exactly one select is high at the RAM;     OWN  ... and it is a slot with a live request;
  TWO   no second edge for one access;   ACK  every A1 / A2 / h_ack rise follows an edge made for that slot;
  MREQ  m_req never rises while m_ack is high;   P2  A0 rises only while R0 is high and falls only while R0 is low;
  HZ    no output of uportdone / uhphase (or today's h_ack / m_req gates) loses its excitation without firing (a
        hazard: the LUT could pulse);
  HOLD  (RT_HOLD's property);   CAP  (RT_CAP's);   DCO  a load's capture closes only after its data arrived;
  liveness: from every reachable state each client and the host can still be acknowledged (main runs).
Untrusted search: Python, not Lean.
"""
import collections, os, sys
MAXSTATES = int(os.environ.get("PD_MAXSTATES", "2000000"))

VARIANT = sys.argv[1] if len(sys.argv) > 1 else "pd"
OBL = sys.argv[2] if len(sys.argv) > 2 else "full"
RTS = set(sys.argv[3].split(",")) if len(sys.argv) > 3 and sys.argv[3] not in ("all", "-") else (
    set() if len(sys.argv) > 3 and sys.argv[3] == "-" else {"RT_DSETUP", "RT_HOLD", "RT_DCO", "RT_CAP", "RT_FB", "RT_HP", "RT_UCAP"})
assert VARIANT in ("pd", "neg", "today", "pda") and OBL in ("full", "ack", "req"), (VARIANT, OBL)
if VARIANT == "today" and not (len(sys.argv) > 3 and sys.argv[3] not in ("all",)):
    RTS |= {"RT_HQ", "RT_MHH"}
assert RTS <= {"RT_DSETUP", "RT_HOLD", "RT_DCO", "RT_CAP", "RT_FB", "RT_HP", "RT_UCAP", "RT_HQ", "RT_MHH", "RT_MFORK"}, RTS


def lut62(init, o6, pins):
    """A fractured LUT6_2 (I5 = 1): O6 = INIT[32 + idx], O5 = INIT[idx], idx from I0..I4."""
    idx = sum(b << k for k, b in enumerate(pins))
    return (init >> (32 + idx if o6 else idx)) & 1


USTATE, UGRANT = 0xFFF0_FFB2_ACAC_ACAC, 0x0C0C_0C0C_A0A0_A0A0
UPD = {"pd": 0x00E8_00E8_FFFF_0A0A, "pda": 0x00E8_00E8_FFFF_0A0A, "neg": 0x00A8_00A8_FFFF_0A0A}.get(VARIANT)
UHP = 0x00EA_00EA_C0C0_C0C0 if VARIANT in ("pd", "neg") else 0x00EA_00EA_0C0C_0C0C
C2 = 0x00E8                                   # bd_c2: LUT6 00E8_00E8_00E8_00E8, I0 a, I1 b, I2 q, I3 rst

NAMES, FUNCS, INS = [], [], []
I = {}


def el(name, ins, f):
    I[name] = len(NAMES)
    NAMES.append(name)
    INS.append(ins)
    FUNCS.append(f)


ENV = ("rq1", "rq2", "hq", "zack1", "zack2")
for n in ENV:
    el(n, (), None)
for k in "12":
    el("zack" + k, (), None)                              # the load's consumer (four-phase on done)
    el("done" + k, ("A" + k, "zack" + k, "done" + k),     # udone: rises on the port's ack, falls once the consumer
       lambda v: (C2 >> (v[0] | (1 - v[1]) << 1 | v[2] << 2)) & 1)   # acked and the port's ack fell: C(A, ~z_ack)
    el("cap" + k, ("done" + k, "zack" + k), lambda v: (1 - v[0]) & (1 - v[1]))   # ucapen: open = ~done & ~z_ack
# the root arbiter (trusted; direct reads)
el("q", ("rq1", "rq2", "q", "a0w"), lambda v: lut62(USTATE, 1, (v[0], v[1], v[2], 0, v[3])))
el("R0", ("rq1", "rq2", "q", "a0w"), lambda v: lut62(USTATE, 0, (v[0], v[1], v[2], 0, v[3])))
el("g1", ("rq1", "rq2", "q"), lambda v: lut62(UGRANT, 0, (v[0], v[1], v[2], 0, 0)))
el("g2", ("rq1", "rq2", "q"), lambda v: lut62(UGRANT, 1, (v[0], v[1], v[2], 0, 0)))
el("A1", ("g1", "a0w", "A1"), lambda v: (C2 >> (v[0] | v[1] << 1 | v[2] << 2)) & 1)
el("A2", ("g2", "a0w", "A2"), lambda v: (C2 >> (v[0] | v[1] << 1 | v[2] << 2)) & 1)
el("R0w", ("R0",), lambda v: v[0])
el("hqh", ("hq",), lambda v: v[0])
el("mph", ("mack",), lambda v: v[0])
el("hph", ("hqh", "mph", "hph"), lambda v: lut62(UHP, 1, (v[0], v[1], v[2], 0, 0)))
if VARIANT == "today":
    el("A0t", ("hqh", "mph", "hph"), lambda v: lut62(UHP, 0, (v[0], v[1], v[2], 0, 0)))
    el("a0w", ("A0t",), lambda v: v[0])
    el("hqp", ("hq",), lambda v: v[0])
    el("mreq", ("R0w", "hqp"), lambda v: v[0] | v[1])
    if "RT_MHH" in RTS:                                   # the fork of m_ack into uhphase and h_ack taken as one wire
        el("hack", ("mph", "hph"), lambda v: v[0] & v[1])
    else:
        el("mhh", ("mack",), lambda v: v[0])
        el("hack", ("mhh", "hph"), lambda v: v[0] & v[1])
    LUTS = ("A0t", "hph", "mreq", "hack")
elif VARIANT == "pda":
    # formal's alternative: uhphase as today (O5 = m_ack & ~hphase, its INIT 00EA_00EA_0C0C_0C0C), and uportdone reads
    # THAT at I1 instead of m_ack; h_ack back on its own gate (as today)
    el("A0t", ("hqh", "mph", "hph"), lambda v: lut62(UHP, 0, (v[0], v[1], v[2], 0, 0)))
    if "RT_MHH" in RTS:
        el("hack", ("mph", "hph"), lambda v: v[0] & v[1])
    else:
        el("mhh", ("mack",), lambda v: v[0])
        el("hack", ("mhh", "hph"), lambda v: v[0] & v[1])
    el("mpk", ("A0t",), lambda v: v[0])          # uhphase's O5 -> uportdone.I1
    el("hqp", ("hq",), lambda v: v[0])
    fb = "kack" if "RT_FB" in RTS else "kfb"
    MPK = "mpk"
    el("kack", ("R0w", MPK, fb, "hqp"), lambda v: lut62(UPD, 1, (v[0], v[1], v[2], 0, v[3])))
    if fb == "kfb":
        el("kfb", ("kack",), lambda v: v[0])
    el("mreq", ("R0w", MPK, fb, "hqp"), lambda v: lut62(UPD, 0, (v[0], v[1], v[2], 0, v[3])))
    el("a0w", ("kack",), lambda v: v[0])
    LUTS = ("kack", "mreq", "hph", "A0t", "hack")
else:
    el("hack", ("hqh", "mph", "hph"), lambda v: lut62(UHP, 0, (v[0], v[1], v[2], 0, 0)))
    if "RT_MFORK" not in RTS:
        el("mpk", ("mack",), lambda v: v[0])         # m_ack -> uportdone.I1, its own branch
    el("hqp", ("hq",), lambda v: v[0])
    fb = "kack" if "RT_FB" in RTS else "kfb"
    MPK = "mph" if "RT_MFORK" in RTS else "mpk"      # RT_MFORK: one wire into uportdone and uhphase
    el("kack", ("R0w", MPK, fb, "hqp"), lambda v: lut62(UPD, 1, (v[0], v[1], v[2], 0, v[3])))
    if fb == "kfb":
        el("kfb", ("kack",), lambda v: v[0])
    el("mreq", ("R0w", MPK, fb, "hqp"), lambda v: lut62(UPD, 0, (v[0], v[1], v[2], 0, v[3])))
    el("a0w", ("kack",), lambda v: v[0])
    LUTS = ("kack", "mreq", "hph", "hack")
el("ln", ("mreq",), lambda v: v[0])            # the DSETUP line
el("clk", ("ln",), lambda v: v[0])             # ram_clk (LUT1 / BUFG)
el("samp", ("clk",), lambda v: v[0])           # the RAM's address sample
el("co", ("clk",), lambda v: v[0])             # the DCO line
el("mack", ("co",), lambda v: v[0])            # m_ack
el("s1w", ("g1",), lambda v: v[0])
el("s2w", ("g2",), lambda v: v[0])
el("shw", ("hq",), lambda v: v[0])

N = len(NAMES)
INSI = [tuple(I[x] for x in ins) for ins in INS]
SEL = [I["s1w"], I["s2w"], I["shw"]]
SLOT_ACK = [I["A1"], I["A2"], I["hack"]]
LUTI = {I[x] for x in LUTS}
NONENV = [i for i in range(N) if NAMES[i] not in ENV]
# extras above the element bits: owed[3], dpend, dslot(2), served[2], edge[2], phase
B_OWED, B_DPEND, B_DSLOT, B_SERV, B_EDGE, B_PH = N, N + 3, N + 4, N + 6, N + 8, N + 10
DOUT = -1                                       # the DOADO event's id in traces


def bit(s, i):
    return (s >> i) & 1


def target(s, i):
    return FUNCS[i]([(s >> j) & 1 for j in INSI[i]])


def excited(s):
    return [i for i in NONENV if target(s, i) != bit(s, i)]


def at_rest(s, exc):
    return not exc and not any(bit(s, I[x]) for x in ("rq1", "rq2", "hq", "A1", "A2", "hack")) and not bit(s, B_DPEND)


def env_moves(s, exc):
    out = []
    ph = bit(s, B_PH)                                     # 0: kernel phase, 1: host phase
    for k in "12":                                        # the consumers: z_ack follows done
        z, d = I["zack" + k], I["done" + k]
        if bit(s, z) != bit(s, d):
            out.append(z)
    for k, ack in (("rq1", "A1"), ("rq2", "A2"), ("hq", "hack")):
        i, a = I[k], I[ack]
        cur = bit(s, i)
        load = k != "hq"
        if load:
            d, z, c = (bit(s, I[x + k[-1]]) for x in ("done", "zack", "cap"))
        if cur == 1 and (bit(s, a) == 1 if not load else d == 1):
            out.append(i)                                 # a station drops its claim at done (one LUT after its ack)
        elif cur == 0 and bit(s, a) == 0 and (not load or (d == 0 and z == 0 and c == 1)):
            host = k == "hq"
            if OBL in ("full", "ack"):
                ok = ph == (1 if host else 0)
            else:                                         # req: research's statement
                if host:
                    ok = not any(bit(s, I[x]) for x in ("R0", "mack", "rq1", "rq2"))
                else:
                    ok = bit(s, I["hq"]) == 0
            if host and "RT_HP" in RTS and (bit(s, I["hph"]) or target(s, I["hph"])):
                ok = False                                # RT_HP: the host's next request after hphase has reset
            if ok:
                out.append(i)
    if OBL in ("full", "ack"):                            # hand the port to the other side
        if OBL == "full":
            ok = at_rest(s, exc)
        elif ph == 0:
            ok = not any(bit(s, I[x]) for x in ("rq1", "rq2", "A1", "A2"))
        else:
            ok = not any(bit(s, I[x]) for x in ("hq", "hack"))
        if ok:
            out.append("PH")
    return out


def step(s, exc):
    """[(event, new state, [violations])] for every event allowed in s."""
    res = []
    for ev in env_moves(s, exc):
        if ev == "PH":
            res.append(("PH", s ^ (1 << B_PH), []))
        else:
            res.append((ev, s ^ (1 << ev), []))
    excset = set(exc)
    for i in exc:
        rising = not bit(s, i)
        name = NAMES[i]
        # guards (timing assumptions)
        if name == "clk" and rising and "RT_DSETUP" in RTS and (
                excset & {I["g1"], I["g2"], I["s1w"], I["s2w"], I["shw"]}):
            continue
        if i in SEL and "RT_HOLD" in RTS and bit(s, I["clk"]) and not bit(s, I["samp"]):
            continue
        if name == "mack" and rising and "RT_DCO" in RTS and bit(s, B_DPEND):
            continue
        if name == "mph" and rising and "RT_HQ" in RTS and (I["hqh"] in excset or I["hph"] in excset):
            continue
        if name in ("done1", "done2") and not rising and "RT_UCAP" in RTS and I["cap" + name[-1]] in excset:
            continue
        t = s ^ (1 << i)
        bad = []
        if name == "clk" and rising:
            sel = [k for k in range(3) if bit(s, SEL[k])]
            if len(sel) != 1:
                bad.append("SEL (%d selects high at the edge)" % len(sel))
            for k in sel[:1]:
                live = bit(s, [I["rq1"], I["rq2"], I["hq"]][k]) and not bit(s, SLOT_ACK[k])
                if not live:
                    bad.append("OWN (edge for slot %d, which has no live request)" % k)
                if bit(s, B_OWED + k):
                    bad.append("TWO (second edge for one access of slot %d)" % k)
                t |= 1 << (B_OWED + k)
                if bit(s, B_DPEND):
                    bad.append("DCO (an edge before the previous edge's DOADO change)")
                t |= 1 << B_DPEND
                t = (t & ~(3 << B_DSLOT)) | (k << B_DSLOT)
                if k < 2:
                    t |= 1 << (B_EDGE + k)
        if i in SEL and bit(s, I["clk"]) and not bit(s, I["samp"]):
            bad.append("HOLD (select %s changes between the edge and the RAM's sample)" % name)
        if i in SLOT_ACK and rising:
            k = SLOT_ACK.index(i)
            if not bit(s, B_OWED + k):
                bad.append("ACK (%s rises with no edge made for it)" % name)
            t &= ~(1 << (B_OWED + k))
        if name == "mreq" and rising and bit(s, I["mack"]):
            bad.append("MREQ (m_req rises while m_ack is high)")
        if name == "kack" or (name == "A0t" and VARIANT == "today"):
            r0 = bit(s, I["R0"])
            if rising and not r0:
                bad.append("P2 (A0 rises while R0 is low)")
            if not rising and r0:
                bad.append("P2 (A0 falls while R0 is high)")
        if name in ("cap1", "cap2"):
            k = int(name[-1]) - 1
            if not rising and bit(s, B_EDGE + k) and not bit(s, B_SERV + k):
                bad.append("DCO (load %d's capture closes before its data)" % (k + 1))
            if rising:                                    # reopened: the word was consumed
                t &= ~(1 << (B_EDGE + k)) & ~(1 << (B_SERV + k))
        # hazards: an excited LUT output disabled by this firing
        if bad is not None:
            for j in LUTI:
                if j != i and j in excset and target(t, j) == bit(t, j):
                    bad.append("HZ (%s loses its excitation when %s%s fires)" % (NAMES[j], name, "+" if rising else "-"))
        res.append((i, t, bad))
    if bit(s, B_DPEND):                                   # DOADO changes for the last edge
        k = (s >> B_DSLOT) & 3
        bad = []
        for m in range(2):
            if bit(s, B_SERV + m) and bit(s, I["cap" + str(m + 1)]):
                bad.append("CAP (DOADO changes while load %d's capture is open over its own data)" % (m + 1))
        if not (bad and "RT_CAP" in RTS):
            t = s & ~(1 << B_DPEND)
            if k < 2:
                t |= 1 << (B_SERV + k)
            res.append((DOUT, t, bad))
    return res


def init_state():
    s = 1 << I["q"] | 1 << I["cap1"] | 1 << I["cap2"]    # the arbiter's q comes up 1 (rst); captures open
    return s


def explore(want_live):
    s0 = init_state()
    seen = {s0: None}
    q = collections.deque([s0])
    first_bad = {}
    dead = 0
    edges = collections.defaultdict(list) if want_live else None
    capped = False
    while q:
        if len(seen) > MAXSTATES:
            capped = True
            break
        s = q.popleft()
        exc = excited(s)
        mv = step(s, exc)
        if not mv:
            dead += 1
        for ev, t, bad in mv:
            for b in bad:
                kind = b.split()[0]
                if kind not in first_bad:
                    first_bad[kind] = (b, s, ev)
            if want_live:
                edges[s].append((ev, t))
            if t not in seen:
                seen[t] = (s, ev)
                q.append(t)
    live = []
    if capped:
        live = None
    elif want_live and not first_bad:
        back = collections.defaultdict(list)
        for s in edges:
            for ev, t in edges[s]:
                back[t].append(s)
        for goal_ev in ("A1", "A2", "hack"):
            gi = I[goal_ev]
            goal = {s for s in edges for ev, t in edges[s] if ev == gi and not bit(s, gi)}
            ok = set(goal)
            stack = list(goal)
            while stack:
                x = stack.pop()
                for p in back[x]:
                    if p not in ok:
                        ok.add(p)
                        stack.append(p)
            live.append((goal_ev + " rises", len(seen) - len(ok)))
    return seen, first_bad, dead, live


def evname(ev, s):
    if ev == "PH":
        return "PHASE->" + ("host" if not bit(s, B_PH) else "kernel")
    if ev == DOUT:
        return "DOADO(slot %d)" % ((s >> B_DSLOT) & 3)
    return NAMES[ev] + ("+" if not bit(s, ev) else "-")


def trace(seen, s, ev):
    path = []
    while seen[s] is not None:
        p, e = seen[s]
        path.append(evname(e, p))
        s = p
    path.reverse()
    return path


def main():
    seen, bad, dead, live = explore(False)
    if not bad and live is not None:
        seen, bad, dead, live = explore(True)
    print("== %s / obligation %s / %s: %d elements, %s%d reachable states, %d deadlocked; violated: %s"
          % (VARIANT, OBL, ",".join(sorted(RTS)) or "no RT", N, "STOPPED AT " if live is None else "", len(seen),
             dead, sorted(bad) or "none"))
    for what, missing in live or []:
        print("   liveness: '%s' reachable from %s" % (what, "ALL reachable states" if missing == 0 else
                                                         "all but %d states" % missing))
    for k in sorted(bad):
        b, s, ev = bad[k]
        tr = trace(seen, s, ev) + [evname(ev, s)]
        print("   %s" % b)
        print("   shortest trace (%d events): %s" % (len(tr), " ".join(tr)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
