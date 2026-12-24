"""Exhaustive speed-independent (SI) search of bd_mux (N = 2, frozen INITs) / bdc_muxn (N >= 3) with ONE LINE PER
INPUT, inside a four-phase environment (untrusted; formal A121).

Every gate is atomic with an unbounded, unknown delay: in each state any excited gate (output != its function of its
current inputs) or any enabled environment move may happen next.  Checked in every reachable state:
  ONEHOT   at most one leg output r_k is high (the OR's inputs);
  PERSIST  no gate loses its excitation without firing (no hazard / glitch: semi-modularity), for every cell gate;
  TOKEN    z_req rises only with the leg named by the select of the current control token.
Timing assumptions, each a switch (default on; turning one off is a negative control that must fail):
  RULE_E   s changes only while ctl_req = 0 and ctl_ack = 0 (the control channel's contract) and reaches the joins
           (an SI wire s_pin) before ctl_req rises (rule E);
  RULE_F   a leg's tap source (bd_mux: the anchor; bdc_muxn's gated line: the join, with the anchor counted as part
           of the line) may not rise again while any element of its line is still 1 (rule F's drain).
Environment: inputs k: req_k rises when ack_k = 0, falls when ack_k = 1; select: s may change (any value) when
ctl_req = ctl_ack = 0, ctl_req rises when ctl_ack = 0, falls when ctl_ack = 1; consumer: z_ack rises when z_req = 1,
falls when z_req = 0.  Lines: FASTFALL (g0 = buffer of the anchor, g_i = g_{i-1} AND tap; tap = anchor for bd_mux,
the join for bdc_muxn's bd_delay_gated) or symmetric (buffers)."""
import sys, itertools, collections

def lut(init, *ins):
    a = sum((1 << i) for i, v in enumerate(ins) if v)
    return (init >> a) & 1

def build(N, L, fastfall, rule_e=True, rule_f=True, ctl_mid_change=False, rule_ack=True, muxn=None):
    muxn = (N >= 3) if muxn is None else muxn
    # signal names
    sig = []
    env = [f"req{k}" for k in range(N)] + ["ctl", "zack"]
    sig += env + ["s", "spin"]
    gates = []          # (name, fn(state)->value)
    jn = [f"j{k}" for k in range(N)]
    an = [f"a{k}" for k in range(N)]
    gn = [[f"g{k}_{i}" for i in range(L)] for k in range(N)]
    sig += jn + an + [g for row in gn for g in row] + ["zreq"] + [f"ack{k}" for k in range(N)]
    if muxn:
        sig += [f"sel{k}" for k in range(N)]
    idx = {n: i for i, n in enumerate(sig)}
    def v(st, n): return st[idx[n]]
    for k in range(N):
        if not muxn:
            init = 0x0000AE08 if k == 0 else 0x0000EA80
            gates.append((jn[k], (lambda k, init: lambda st: lut(init, v(st, f"req{k}"), v(st, "ctl"), v(st, "spin"),
                                                                 v(st, f"j{k}"), 0))(k, init)))
        else:
            gates.append((f"sel{k}", (lambda k: lambda st: int(v(st, "ctl") == 1 and v(st, "spin") == k))(k)))
            gates.append((jn[k], (lambda k: lambda st: lut(0x00E8, v(st, f"req{k}"), v(st, f"sel{k}"), v(st, f"j{k}"), 0))(k)))
        gates.append((an[k], (lambda k: lambda st: v(st, jn[k]))(k)))
        tap = an[k] if not muxn else jn[k]
        for i in range(L):
            if i == 0:
                gates.append((gn[k][0], (lambda k: lambda st: v(st, an[k]))(k)))
            elif fastfall:
                gates.append((gn[k][i], (lambda k, i, tap: lambda st: v(st, gn[k][i - 1]) & v(st, tap))(k, i, tap)))
            else:
                gates.append((gn[k][i], (lambda k, i: lambda st: v(st, gn[k][i - 1]))(k, i)))
        gates.append((f"ack{k}", (lambda k: lambda st: lut(0x00E8, v(st, jn[k]), v(st, "zack"), v(st, f"ack{k}"), 0))(k)))
    gates.append(("zreq", lambda st: int(any(v(st, gn[k][-1]) for k in range(N)))))
    if not rule_e:
        gates.append(("spin", lambda st: v(st, "s")))     # s reaches the joins through a wire of unknown delay
    gfn = dict(gates)
    def tapsrc(k): return an[k]

    def env_moves(st):
        out = []
        for k in range(N):
            r, a = v(st, f"req{k}"), v(st, f"ack{k}")
            if r == 0 and a == 0: out.append((f"req{k}", 1))
            if r == 1 and a == 1: out.append((f"req{k}", 0))
        c, za = v(st, "ctl"), v(st, "zack")
        if c == 0 and za == 0:
            if rule_e:
                if v(st, "spin") == v(st, "s"):
                    out.append(("ctl", 1))
            else:
                out.append(("ctl", 1))
            for nv in range(N):
                if nv != v(st, "s"):
                    out.append(("s", nv))
        if ctl_mid_change and c == 1:
            for nv in range(N):
                if nv != v(st, "s"):
                    out.append(("s", nv))
        if c == 1 and za == 1: out.append(("ctl", 0))
        z = v(st, "zreq")
        # RULE_ACK: an acknowledge C-element excited to fall (the previous token's input, j_k = 0) falls before z_ack
        # rises again (the next token through ANOTHER input): the race this search found; off = informational
        if za == 0 and z == 1 and not (rule_ack and any(v(st, f"ack{k}") == 1 and v(st, jn[k]) == 0 for k in range(N))):
            out.append(("zack", 1))
        if za == 1 and z == 0: out.append(("zack", 0))
        return out

    def set_(st, n, val):
        l = list(st); l[idx[n]] = val
        if rule_e and n == "s":
            l[idx["spin"]] = val          # rule E: s at the joins before ctl_req can rise (atomic with s)
        return tuple(l)

    def excited(st):
        ex = []
        for n, f in gates:
            if f(st) != v(st, n):
                ex.append(n)
        return ex

    def blocked(st, n):
        # RULE_F: a leg's TAP SOURCE may not rise again while its line still holds a 1 -- rule F's row (tighten.py
        # audit_fastfall: side taps from one net; t_flush covers every element's ripple input).  bd_mux's bd_delay taps
        # from the anchor a_k (chain input a_k too); bdc_muxn's bd_delay_gated taps from the join j_k while its chain
        # input is the anchor a_k = buf(j_k), so the anchor is part of what must drain before j_k re-rises.
        if not rule_f or v(st, n) != 0:
            return False
        for k in range(N):
            if n == (jn[k] if muxn else an[k]):
                pend = [an[k]] if muxn else []
                if any(v(st, g) for g in pend + gn[k]):
                    return True
        return False

    init = tuple(0 for _ in sig)
    seen = {init}; work = [init]; viol = collections.Counter(); first = {}
    while work:
        st = work.pop()
        if sum(v(st, gn[k][-1]) for k in range(N)) > 1:
            viol["ONEHOT"] += 1; first.setdefault("ONEHOT", st)
        ex = [n for n in excited(st) if not blocked(st, n)]
        moves = [(n, 1 - v(st, n)) for n in ex] + env_moves(st)
        for (n, val) in moves:
            nst = set_(st, n, val)
            # PERSIST: every other excited cell gate must still be excited (or have fired)
            for g in ex:
                if g == n: continue
                if gfn[g](nst) == v(nst, g):
                    viol["PERSIST:" + g.rstrip("0123456789_")] += 1; first.setdefault("PERSIST", (st, n, g))
            # TOKEN: z_req's rise needs the current control token to name the high leg
            if n == "zreq" and val == 1:
                hi = [k for k in range(N) if v(st, gn[k][-1])]
                if len(hi) != 1 or v(st, "s") != hi[0]:
                    viol["TOKEN"] += 1; first.setdefault("TOKEN", st)
            if nst not in seen:
                seen.add(nst); work.append(nst)
    return len(seen), viol, first, sig

def main():
    cases = [
        # (label, N, L, fastfall, rule_e, rule_f, ctl_mid_change, expect_clean[, rule_ack])
        ("bd_mux N=2 L=1 FASTFALL", 2, 1, True, True, True, False, True),
        ("bd_mux N=2 L=3 FASTFALL", 2, 3, True, True, True, False, True),
        ("bd_mux N=2 L=3 symmetric", 2, 3, False, True, True, False, True),
        ("muxn N=3 L=2 gated", 3, 2, True, True, True, False, True),
        ("muxn N=3 L=1 gated", 3, 1, True, True, True, False, True),
        ("NEG bd_mux N=2 L=3 FASTFALL, no rule F", 2, 3, True, True, False, False, False),
        ("NEG bd_mux N=2 L=2, no rule E (s reaches the joins late)", 2, 2, True, False, True, False, False),
        ("NEG bd_mux N=2 L=2, s changes while ctl_req is high", 2, 2, True, True, True, True, False),
        ("NEG muxn N=3 L=2, no rule E", 3, 2, True, False, True, False, False),
        ("INFO bd_mux N=2 L=3 FASTFALL, no RULE_ACK", 2, 3, True, True, True, False, False, False),
        ("muxn structure (decode + bd_c2 joins, gated lines) N=2 L=3", 2, 3, True, True, True, False, True, True, True),
        ("NEG muxn structure N=2 L=3, no rule F", 2, 3, True, True, False, False, False, True, True),
        ("INFO muxn N=3 L=2 gated, no RULE_ACK", 3, 2, True, True, True, False, False, False),
    ]
    bad = 0
    if len(sys.argv) > 1:
        cases = [cases[int(i)] for i in sys.argv[1:]]
    for case in cases:
        lab, N, L, ff, re_, rf, mid, exp = case[:8]
        rack = case[8] if len(case) > 8 else True
        mx = case[9] if len(case) > 9 else None
        n, viol, first, sig = build(N, L, ff, re_, rf, mid, rack, mx)
        clean = not viol
        ok = clean == exp
        bad += not ok
        print("%-58s states %7d  %s  %s" % (lab, n, "CLEAN" if clean else "VIOLATIONS " + dict(viol).__repr__(),
                                            "as expected" if ok else "UNEXPECTED"), flush=True)
    print("RESULT:", "OK" if bad == 0 else "%d unexpected" % bad)
    sys.exit(1 if bad else 0)

if __name__ == "__main__":
    main()
