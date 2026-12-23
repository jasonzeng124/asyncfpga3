import re, sys
p = sys.argv[1]
s = open(p).read()
def rep(old, new, cnt=1):
    global s
    n = s.count(old)
    assert n == cnt, (n, old[:80])
    s = s.replace(old, new)

# 1. the OR-step classifier inside _waiting_pins, exposed as waits.or_others
rep("""    return waits


def _waiting_fail(T, pins, falls, waits):""",
"""    def or_others(pin, out):
        \"\"\"formal A118 (Q-IX2): the OR-like request steps whose transition waits only for the input that the cell
        SELECTS in a handshake -- the arbiter's R0 (bd_arbiter ustate O5 = r1.q + r2.~q, entered on r1 / r2, with the
        A0-held state INIT on the O6 half) and bd_mux's uor (j0 + j1, entered from a join uj0 / uj1).  -> the other
        request pins of that cell (whose chains must be certified too), or None if this is not such a step.\"\"\"
        inst, ph = T.pin_split(pin)
        c = cells.get(inst, {})
        ports = T.orig_ports(c)
        rev = {v: k for k, v in ports.items()}
        lg = rev.get(ph)
        init = c.get("parameters", {}).get("INIT")
        m = re.search(r"\\.ustate\\$LUT5$", inst)
        if m and init == "10101100" * 4 and lg in ("I0", "I1"):
            part = cells.get(inst[:-1] + "6", {})
            if part.get("parameters", {}).get("INIT") != "11111111111100001111111110110010":
                return None                            # not the A0-held state node (bd_arb.v ARB_STATE_R0_HOLD)
            o = ports.get("I1" if lg == "I0" else "I0")
            return [inst + "/" + o] if o else None
        if inst.endswith(".uor") and init == "1110" and lg in ("I0", "I1"):
            mux = inst[:-len(".uor")]
            pins_ = {k: ports.get(k) for k in ("I0", "I1")}
            for k, ph_ in pins_.items():
                b = one(c, ph_)
                if not isinstance(b, int) or drv.get(b) not in (mux + ".uj0", mux + ".uj1"):
                    return None                        # not bd_mux's OR of its two joins
            o = pins_["I1" if lg == "I0" else "I0"]
            return [inst + "/" + o] if o else None
        return None
    waits.or_others = or_others
    return waits


IX_ORFACT = os.environ.get("CA_IX_ORFACT", "")            # formal A118 Q-IX2: "", "B" or "C"
IX_ORFALL = os.environ.get("CA_IX_ORFALL", "") == "1"     # also at OR falls the truth table passes
IX_ACKCUT = os.environ.get("CA_IX_ACKCUT", "") == "1"     # formal A118 Q-DIV1b: the ack cut in Ix's data leg
_IX_CTX, _IX_KEEP = {}, []


def _pin_walk(timing, start, falls, target, skip):
    \"\"\"The one-edge walk of _reach_one_edge at pin level: Dijkstra over the polarity's arcs from `start`, every
    storage node fired when reached, no pin of `skip` expanded (it may be reached).  -> (best, pred).\"\"\"
    import heapq
    eds = timing.fall_edges if falls else timing.early_edges
    best, pred, heap = {start: 0}, {}, [(0, start)]
    while heap:
        t, p = heapq.heappop(heap)
        if t > best.get(p, math.inf):
            continue
        if p != start and p in skip:
            continue
        for d_, w_ in eds.get(p, ()):
            if t + w_ < best.get(d_, math.inf):
                best[d_], pred[d_] = t + w_, p
                heapq.heappush(heap, (t + w_, d_))
    return best, pred


def _or_certify(T, timing, up, falls, ctl, skip, waits, t_two):
    \"\"\"formal A118 Q-IX2: certify the leg up -> ctl with the OR facts.  Every step of the pin chain must wait
    (_waiting_pins), except an OR-like step (waits.or_others) that fails only because the cell is an OR: it is
    accepted when every OTHER request input of that cell is either not reached by the walk (mode B: required;
    mode C: allowed) or reached by a chain that is itself certified (mode C, recursively).  Inputs the walk does
    not reach rest on premise (d) (A116): an input through which ctl captures up's data is reached by up's
    request without crossing another link controller or a latch.  -> None (certified) or why not.\"\"\"
    best, pred = _pin_walk(timing, up, falls, ctl, skip)
    if best.get(ctl) != t_two:
        return "pin walk %s != %s" % (best.get(ctl), t_two)
    done = {}

    def chain(x):
        c = [x]
        while c[-1] != up:
            c.append(pred[c[-1]])
        return c[::-1]

    def cert(x, depth):
        if x in done:
            return done[x]
        done[x] = "cycle at %s" % x
        r = None
        if depth > 6:
            r = "OR facts nested deeper than 6 at %s" % x
        else:
            pins = chain(x)
            for p_, o_ in zip(pins, pins[1:]):
                if T.is_output(p_):
                    continue
                why = waits(p_, o_, not falls)
                oth = waits.or_others(p_, o_)
                if oth is None:
                    if why:
                        r = "%s leg enters %s: %s" % ("fall" if falls else "rise", p_, why)
                        break
                    continue
                if not why and not IX_ORFALL:
                    continue
                for q_ in oth:
                    if q_ not in best:
                        continue
                    if IX_ORFACT == "B":
                        r = "at %s another input %s is reached (mode B)" % (p_, q_)
                        break
                    r2 = cert(q_, depth + 1)
                    if r2:
                        r = "at %s the other input %s: %s" % (p_, q_, r2)
                        break
                if r:
                    break
        done[x] = r
        return r
    return cert(ctl, 0)


def _waiting_fail(T, pins, falls, waits):""")

# 2. use it in rule_i_cross's fwd
rep("""            pins = _leg_pins(timing, nodes, falls)
            w = "%s leg: its chain could not be rebuilt pin by pin" % leg if pins is None else \\
                _waiting_fail(T, pins, falls, waits)
            if w is None:
                return t
            why.append(w)""",
"""            pins = _leg_pins(timing, nodes, falls)
            w = "%s leg: its chain could not be rebuilt pin by pin" % leg if pins is None else \\
                _waiting_fail(T, pins, falls, waits)
            if IX_ORFACT and getattr(waits, "or_others", None) and (w is not None or IX_ORFALL):
                w2 = _or_certify(T, timing, up, falls, ctl, skip, waits, t)
                if w2 is None:
                    ornote.append("%s leg certified with the OR facts (mode %s%s)" % (leg, IX_ORFACT,
                                                                                    "+fall" if IX_ORFALL else ""))
                    return t
                w = w2 if w is None else w + " [OR facts: %s]" % w2
            if w is None:
                return t
            why.append(w)""")

rep("""    worst = None
    for up, feeders in sorted(ups.items()):
        why = []""",
"""    worst = None
    for up, feeders in sorted(ups.items()):
        why, ornote = [], []""")

rep("""        l_up = timing.late(up)
        arrivals = []""",
"""        l_up = timing.late(up)
        cutnote = ""
        if IX_ACKCUT and _IX_CTX:
            mc = RE_CNODE.match(up)
            if mc:
                cut, whyc = ack_cut(T, edges, _IX_CTX["back"], stops, mc.group("l"), up, _IX_CTX["hrows"],
                                    _IX_CTX["jcells"])
                if cut:
                    ecut = dict(edges)
                    for u_ in {x for x, _ in cut}:
                        ecut[u_] = [(d_, w_) for d_, w_ in edges[u_] if (u_, d_) not in cut]
                    _IX_KEEP.append(ecut)
                    l_up = T.walk(ecut, up, stops, True)
                    cutnote = "; data leg with the ack cut at %s (%s)" % (mc.group("l"), whyc)
        arrivals = []""")

rep("""            "rise and fall legs: one-edge walks whose chains wait at every step (formal A116's check)"
        if worst is None or m < worst[0]:""",
"""            "rise and fall legs: one-edge walks whose chains wait at every step (formal A116's check)"
        note += "".join("; " + x for x in ornote) + cutnote
        if worst is None or m < worst[0]:""")

# 3. context for the cut, set in gap_triage
rep("""    edges, back, stops = T.routed_graph(pathlib.Path(sdf))
    cons = out["constraints"]""",
"""    edges, back, stops = T.routed_graph(pathlib.Path(sdf))
    if IX_ACKCUT:
        _jp = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
        _IX_CTX.update(back=back, hrows=_hrows_from_log(out["tighten_log"]),
                       jcells=_routed_cells(_jp) if _jp.exists() else None)
    cons = out["constraints"]""")
open(p, "w").write(s)
print("ok")
