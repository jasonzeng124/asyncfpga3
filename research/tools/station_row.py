#!/usr/bin/env python3
"""station_row.py -- rule S, the station-aware capture row: a load's result, from the RAM's clock edge to the latch that
captures it (research/data/signoff/README.md "Designs, not implemented", first bullet; PROGRAM 5 item 2).

WHY. The link L that captures a load's result has its data from outside every rule: tighten.py's rule I finds no
upstream link stage that both requests L and feeds its latch ("data enters from outside the design ... -- not
audited"), because the word comes from the RAM, launched by the station's manufactured clock, and L's request is the
station's `done` (bdc/mem.py: z_req = done; z_data = the capture latch ucap's Q, or the RAM's DOADO itself on a port no
other station clocks). corner_audit's gap triage gates that as G I-capture. This row measures it.

THE ROW is rule C's clock-to-out arithmetic continued one stage. Rule C (tighten.py) times, from every start s that
reaches both, the station's ack line (uco) tail at its EARLIEST against the RAM clock pin at its LATEST:
best = min over s of early(s)[tail] - late(s)[CLK]. Every term below starts at that clock edge (per RAM r of the station,
with r's own clock, ack line and rule C best):
  t_done = best + the earliest arrival tail -> the station's done (through the port's ack join / arbiter, if any, by
           earliest disturbance: every storage node fires the moment it is reached, a LOWER bound)
  data at a pin = T_CO (tighten.T_CO, the RAM's clock-to-out; the sign-off reads it at the corner's side) + the longest
           walk DOADO -> the pin; through a capture latch ucap: DOADO -> ucap D + ucap's D -> Q arc, then ucap Q -> the pin
  cap     (capture-latch setup; ports another station also clocks): data at ucap's D pins + D arc + loop wire (rule I's
          data arithmetic: a mux-latch bit holds D only once D is back at its feedback pin) against t_done + the shortest
          walk done -> ucapen -> ucap's enable pins + the enable's own LUT arc (the bit that closes first, rule I's close).
          Today only rule C's "ack after DO" implies it.
  L-open  (the latch-OPEN contract, corner_audit A'j's, which every rule that composes through L assumes: L's Q valid at
          its node's rise + EN -> Q): data at L's D pins + D -> Q against t_done + the shortest walk done -> L's node
          + its enable arc + EN -> Q.
  L-close (rule I's close): data at L's D + D arc + loop wire against L's close: a bd_link_dc closes on its capture node
          b's rise (b -> ult -> enable, + the latch LUT arc), a Muller link on its node's FALL a handshake later (node ->
          the station's done falling -> node, earliest disturbance both ways, as corner_audit.rule_i_cross).
  margin = min over RAMs and terms of (later - earlier - req_guard(the data leg after DOADO)).
  (research/data/signoff/README.md's design names L's enable CLOSE; the L-open term is added because rule I and A' read
  L's output from its node's rise through EN -> Q, which holds only if the station's word is at L's D by then.)
  Shared prefix (s -> the clock buffer): taken as rule C takes it -- the row reads rule C's printed best, so any change
  to rule C's pairing carries over unchanged; the sign-off (signoff_audit.py) credits an S row with its rule C row's
  credit for the same line (station_credit below).

FAIL CLOSED. A latch whose data the station feeds gets a row only when every term pairs: its data cone (back to storage
outputs and RAM read pins) holds only RAM read pins, capture latches and constants; each RAM has a rule C row (its own
uco line, its own instance); the station's done reaches L's controller and every RAM's ack tail reaches done; the
capture latch's enable and data pins are found. Anything else: no row, and the reason goes to the gap triage, which
keeps the latch's G I-capture row (corner_audit.gap_triage).

Direct arc reads on a must-be-LATER term (the enable arcs, the latch's enable LUT arc) go through tighten.arc_later
(A113 Q-S1); every walk is tighten's (twinned by the sign-off: shortest at the corner's MIN, longest at its MAX)."""
import heapq, math, re

RE_C_ROW = re.compile(r"^  (\S+): (\d+) links, ack trails the clock edge by (-?\d+) ps, t_co (-?\d+) -> margin (-?\d+) ps")
RE_CAP = re.compile(r"^(.*)\.ucap\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$")      # bdc/mem.py CAPTURE (caphold.py's)
RE_DO = re.compile(r"/DO(?:ADO|PADOP)\d+$")                                      # port A read data (bd_mem, DOA_REG=0)
RE_DONE = re.compile(r"^(.*)\.udone(?:\$LUT6)?$")       # the station's done: udone's O6 (a LUT6_2 since 2026-12-03)


def c_best(tighten_log):
    """rule C's rows as tighten printed them: {uco line base: best (ps)}"""
    out = {}
    sec = None
    for ln in tighten_log.splitlines():
        m = re.match(r"^([A-Z])\. ", ln)
        if m:
            sec = m.group(1)
            continue
        if sec == "C":
            m = RE_C_ROW.match(ln)
            if m:
                out[m.group(1)] = int(m.group(3))
    return out


def _ed_to(T, timing, start, target, falls):
    """tighten.earliest_disturbance's arrival at ONE target (the same walk: storage nodes fire the moment they are
    reached, the start on its own edge, every later node on either), stopped once nothing can arrive earlier."""
    best, heap, hit = {start: 0}, [(0, start)], None
    while heap:
        t, s = heapq.heappop(heap)
        if hit is not None and t >= hit:
            break
        if t > best.get(s, t):
            continue
        table = (timing.early_fall(s) if falls else timing.early(s)) if s == start else timing.early_any(s)
        for pin, d in table.items():
            at = t + d
            if pin == target and (hit is None or at < hit):
                hit = at
            if pin in timing.stops and pin != s and at < best.get(pin, math.inf):
                best[pin] = at
                heapq.heappush(heap, (at, pin))
    return hit


def _cone(T, back, stops, pins, own):
    """storage / RAM-read / primary sources of `pins`, back through combinational logic only:
    -> {"do": {DO pin}, "cap": {ucap output}, "own": {...}, "other": {...}}"""
    out = {"do": set(), "cap": set(), "own": set(), "other": set()}
    seen, work = set(pins), list(pins)
    while work:
        p = work.pop()
        srcs = back.get(p, ())
        if not srcs and p not in pins:
            out["other"].add(p)
            continue
        for s in srcs:
            if T.is_const(s):
                continue
            i = T.pin_split(s)[0]
            if RE_DO.search(s):
                out["do"].add(s)
            elif s in stops:
                out["own" if i in own else "cap" if RE_CAP.match(i) else "other"].add(s)
            elif s not in seen:
                seen.add(s)
                work.append(s)
    return out


def rows(T, sdf, tighten_log, prefix=""):
    """-> (cons, status): cons {"S <L>": constraint} for every latch group a load station feeds whose terms all pair;
    status {L (controller instance): ("S", key) | ("no", why)} for every such group, paired or not."""
    import pathlib
    edges, back, stops = T.routed_graph(pathlib.Path(sdf))
    timing = T.Timing(edges, stops)
    chains = T.find_chains(edges)
    best = c_best(tighten_log)
    clk_of = {}                                   # RAM instance -> (its uco base, rule C best, ack tail, clock pin)
    rams = {T.pin_split(p)[0] for p in back if T.pin_split(p)[1] == "CLKARDCLK"}
    for base, b in best.items():
        parent = base.rpartition(".")[0]
        own = [r for r in rams if r.startswith(parent + ".")]
        if len(own) == 1 and base in chains:
            _, tail = T.chain_endpoints(edges, back, chains[base])
            if tail is not None:
                clk_of[own[0]] = (base, b, tail, own[0] + "/CLKARDCLK")
    dones = sorted(p for p in stops if RE_DONE.match(T.pin_split(p)[0]) and T.pin_split(p)[1] in ("O6", "O"))
    cons, status = {}, {}
    late_c, early_c = {}, {}

    def late(p):
        if p not in late_c:
            late_c[p] = timing.late(p)
        return late_c[p]

    def early(p):
        if p not in early_c:
            early_c[p] = timing.early(p)
        return early_c[p]

    def d_arc(p):                                 # a data pin's longest LUT arc (must be earlier: as read)
        return max((a for _, a in edges.get(p, ())), default=0)

    def close_rel(enables):                       # rule I: the bit that closes first, its enable arc + LUT arc
        return min(d + min((T.arc_later(p, q, a) for q, a in edges.get(p, ())), default=0) for p, d in enables)

    for ctl in sorted(s for s in stops if T.latch_enables(edges, s)):
        label = T.pin_split(ctl)[0]
        if prefix and not label.startswith(prefix):
            continue
        enables = T.latch_enables(edges, ctl, later=True)
        en_pins = {p for p, _ in enables}
        insts = {T.pin_split(p)[0] for p in en_pins}
        if insts and all(RE_CAP.match(i) for i in insts):
            continue                              # a capture latch's own (it is timed inside its consumer's row)
        d_pins = T.latch_data_pins(back, insts, en_pins)
        if not d_pins:
            continue
        cone = _cone(T, back, stops, d_pins, insts)
        if not cone["do"] and not cone["cap"]:
            continue                              # not a load's result
        why = None
        if cone["other"]:
            why = "its data also comes from %d source(s) that are not the station's (e.g. %s)" % (
                len(cone["other"]), sorted(cone["other"])[0])
        caps = {}                                 # station prefix -> its capture-latch outputs that feed L
        for q in cone["cap"]:
            caps.setdefault(RE_CAP.match(T.pin_split(q)[0]).group(1), set()).add(q)
        if why is None and len(caps) > 1:
            why = "its data comes from %d capture latches (%s)" % (len(caps), ", ".join(sorted(caps)))
        if why is None and caps and cone["do"]:
            why = "its data comes from a capture latch and from a RAM directly"
        st = done = None
        if why is None:
            cand = [d for d in dones if ctl in early(d)]
            if caps:
                st = next(iter(caps))
                cand = [d for d in cand if RE_DONE.match(T.pin_split(d)[0]).group(1) == st]
            if len(cand) != 1:
                why = "%d station done node(s) reach its controller by a combinational path" % len(cand)
            else:
                done = cand[0]
                st = RE_DONE.match(T.pin_split(done)[0]).group(1)
        parts = []                                # per RAM: (margin, uco base, terms)
        if why is None:
            # the data: from each RAM's read pins (its own clock edge + T_CO), through the capture latch if any
            if caps:
                cap_insts = {i for i in {T.pin_split(q)[0] for q in caps[st]}}
                capen = [p for p in edges if T.pin_split(p)[0] == st + ".ucapen" and T.is_output(p)]
                cap_en = {q for c_ in capen for q, _ in edges.get(c_, ()) if T.pin_split(q)[0] in cap_insts}
                cap_d = T.latch_data_pins(back, cap_insts, cap_en)
                ccone = _cone(T, back, stops, cap_d, cap_insts)
                if len(capen) != 1 or not cap_en or not cap_d:
                    why = "capture latch %s: enable pins %d, data pins %d (ucapen outputs %d)" % (
                        st, len(cap_en), len(cap_d), len(capen))
                elif ccone["other"] or ccone["cap"] or not ccone["do"]:
                    why = "capture latch %s: its data is not only the RAM's read pins" % st
                do_pins = ccone["do"] if why is None else set()
            else:
                do_pins = cone["do"]
            by_ram = {}
            for o in do_pins:
                by_ram.setdefault(T.pin_split(o)[0], set()).add(o)
            miss = sorted(r for r in by_ram if r not in clk_of)
            if why is None and (not by_ram or miss):
                why = "RAM %s has no rule C row to pair with (its clock-to-out line)" % (miss[0] if miss else "-")
        if why is None:
            e_done = early(done)
            t_ctl = e_done.get(ctl)               # done -> L's controller (z_req = done)
            dc = T.dc_link_of(ctl)
            if dc is not None:
                l_close = close_rel(enables)
            else:                                 # a Muller link closes on its node's fall, a handshake later
                b2 = _ed_to(T, timing, ctl, done, falls=False)
                b3 = _ed_to(T, timing, done, ctl, falls=True)
                l_close = None if b2 is None or b3 is None else b2 + b3 + close_rel(enables)
            if l_close is None:
                why = "no path from L's controller round the station's done and back (its close)"
        if why is None:
            tco = T.T_CO
            for r, os_ in sorted(by_ram.items()):
                base, b, tail, clk = clk_of[r]
                ack = _ed_to(T, timing, tail, done, falls=False)
                if ack is None:
                    why = "no path from %s's ack tail to the station's done" % base
                    break
                t_done = b + ack
                tco_r = max([tco] + [a for q, a in edges.get(clk, ()) if q in os_])
                terms = {"best": b, "ack_done": ack, "tco": tco_r}
                worst = []
                if caps:
                    # capture-latch setup: DO at ucap D (+ arc + loop) before ucap's first enable closes
                    tD = {}
                    for p in cap_d:
                        v = [late(o)[p] for o in os_ if p in late(o)]
                        if v:
                            tD[p] = tco_r + max(v)
                    if not tD:
                        why = "no path from %s's read pins to capture latch %s" % (r, st)
                        break
                    data_c = max(t + d_arc(p) + T.loop_wire(edges, T.pin_split(p)[0]) for p, t in tD.items())
                    e_en = [(p, e_done[p]) for p in cap_en if p in e_done]
                    if not e_en:
                        why = "no path from the station's done to capture latch %s's enable" % st
                        break
                    close_c = t_done + close_rel(e_en)
                    g_c = T.req_guard(None, data_c - tco_r)
                    worst.append((close_c - data_c - g_c, "cap", close_c, data_c, g_c))
                    # ucap Q: the latest D -> Q of each capture bit this RAM drives
                    srcs = {}
                    for q in caps[st]:
                        v = [tD[p] + a for p in tD if T.pin_split(p)[0] == T.pin_split(q)[0]
                             for q2, a in edges.get(p, ()) if q2 == q]
                        if v:
                            srcs[q] = max(v)
                else:
                    srcs = {o: tco_r for o in os_}
                tL = []                           # (arrival at L's D pin, the pin)
                for s_, t0 in srcs.items():
                    ls = late(s_)
                    tL += [(t0 + ls[p], p) for p in d_pins if p in ls]
                if not tL:
                    why = "no path from %s's data to L's latch" % (r if not caps else st + ".ucap")
                    break
                e_ctl = t_done + t_ctl            # L's node rises (z_req = done)
                # the latch-OPEN contract (A'j's, which every rule composing through L assumes: L's Q valid at its
                # node's rise + EN -> Q): data at Q via D -> Q against the enable via EN -> Q
                data_o, dpin = max((t + d_arc(p), p) for t, p in tL)
                open_o = e_ctl + close_rel(enables)
                g_o = T.req_guard(None, data_o - tco_r)
                worst.append((open_o - data_o - g_o, "L-open", open_o, data_o, g_o))
                # the CLOSE (rule I's): D back at the feedback pin before the bit that closes first closes
                data_l = max(t + d_arc(p) + T.loop_wire(edges, T.pin_split(p)[0]) for t, p in tL)
                close_l = e_ctl + l_close
                g_l = T.req_guard(None, data_l - tco_r)
                worst.append((close_l - data_l - g_l, "L-close", close_l, data_l, g_l))
                m_, kind, cl, da, g_ = min(worst)
                terms.update({"bind": kind, "close": cl, "data": da, "guard": g_, "dpin": dpin,
                              "all": {w[1]: int(w[0]) for w in worst},
                              "legs": {w[1]: [int(w[2]), int(w[3]), int(w[4])] for w in worst}})
                parts.append((int(m_), base, terms))
        if why is not None or not parts:
            status[label] = ("no", why or "no RAM pairs")
            continue
        m_, base, terms = min(parts, key=lambda x: x[0])
        key = "S %s" % label
        cons[key] = {"rule": "S", "margin": m_, "knob": None, "parts": [[p[1], p[0]] for p in parts],
                     "terms": terms["all"], "legs": terms["legs"],     # term -> margin; term -> [later, earlier, guard]
                     "parts_terms": [[p[1], p[2]["all"], p[2]["legs"]] for p in parts],   # sofast v2 (report only)
                     "text": "%s from %s (%s): %s >= %d ps after the RAM clock, data <= %d ps (T_CO %d; "
                             "ack trails clock %d + tail->done %d), guard %d, margin %d [%s]" % (
                                 label, st, base, {"cap": "the capture latch closes", "L-open": "L's latch opens (EN -> Q)",
                                  "L-close": "L's latch closes"}[terms["bind"]],
                                 terms["close"], terms["data"], terms["tco"], terms["best"], terms["ack_done"],
                                 terms["guard"], m_, ", ".join("%s %+d" % kv for kv in sorted(terms["all"].items())))}
        status[label] = ("S", key)
    return cons, status


def station_credit(rule_c_records, parts, bridge):
    """The sign-off's (b) for an S row (signoff_audit.py): each part (uco base, margin) gets its rule C row's credit for
    the same line -- the S row reads rule C's best, so its two legs leave rule C's two pins (the ack tail, the RAM clock)
    and everything before them is rule C's -- and (b) is the worst part. The credit is computed as signoff_audit
    main()'s rule C branch computes C's: per start, its d plus the X-relative delta where a node X dominates both pins
    (formal A114 F1), else plus the shared prefix's bridge credit (A113 Q-S2); the best start re-taken; credit = that
    minus the row's best d. (research/data/signoff/icap/tests/s_credit_check.py checks, on a sign-off's output, that
    every S row's credit equals its line's C row credit.)
    rule_c_records: signoff_audit's crpr_C {base: [(s, d, credit, n bridges, n arcs, X-relative delta or None, n shared,
    why, X, fall, ack pin, clock pin)]}.
    -> (b, credit of the binding part, how) or None when a part's line has no record (no credit: the caller keeps (a))."""
    out = []
    for base, m in parts:
        cs = rule_c_records.get(base)
        if not cs or not bridge:
            return None
        d0 = min(x[1] for x in cs)
        per = [(x[1] + (x[5] if len(x) > 8 and x[5] is not None else x[2]), x) for x in cs]
        vbest, sb = min(per, key=lambda y: (y[0], y[1][0]))
        how = ("X-relative from %s (%+d ps)" % (sb[8], sb[5]) if len(sb) > 8 and sb[5] is not None else
               "%d of %d shared arc(s) bridges (%d ps)" % (sb[3], sb[4], sb[2]))
        out.append((m + vbest - d0, vbest - d0, base, how))
    if not out:
        return None
    vb, dlt, base, how = min(out)
    return vb, dlt, "S: rule C's credit for %s (%s; credit %d ps)" % (base, how, dlt)
