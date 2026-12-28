#!/usr/bin/env python3
"""hs_an.py [--plant drop|offset] PREFIX... -- split each traced binding cycle (hs_trace.py PREFIX.json) into phases and
cell / wire classes, check that the arcs sum to the measured period, and print one table per route plus the mean and
range over the routes given (helper h13b, PROGRAM 13 b).

Phases (each arc belongs to the phase of the event it produces):
  rise     the region's matched delay rising: arcs into its uor, line head and line elements on a rising edge
           (join -> uor wire, uor, uor -> g[0] wire, every element and the wires between them);
  fwd_hs   forward handshake after the line: from the line's output rise to the input link releasing (its C falling):
           request wire into the capturing link, its C, its acknowledge (DACK element, fork C-tree), the wires back;
  rtz      return to zero: from the input link's C falling to its C rising again (join falls, the line's fast-fall tap,
           the capturing link's C falls, its acknowledge falls through DACK, back to the input link);
  rearm    from the input link's C rising to the join rising.
  (A cycle whose shape is not one channel's loop gets every non-rise arc as 'other_hs'; the summary says so.)
Classes: wire_inter (ICBUF between two instances), wire_intra (inside one instance: link C -> its own DACK, join -> its
own line tap), lut_ctl (link C, join C, fork C-tree, uor), lut_delay (DACK, SDELAY, link DELAY, the line's fast-fall
tap), env (testbench), plus the rise part's own chain.

CHECK (can fail): sum(arcs) must equal tokens x the testbench's measured period (out0 rises 16..40) within
max(1 %, 100 ps) per token, and the walk must have closed with every arc exact.  --plant drop removes the largest wire
arc; --plant offset adds 1000 ps to one arc's delay WITHOUT moving any event time: either must make the check FAIL.
"""
import json, re, statistics as st, sys

args = sys.argv[1:]
plant = None
if args and args[0] == "--plant":
    plant = args[1]
    args = args[2:]
LUTC = {"linkC", "linkC_hold", "joinC", "forkC", "uor", "ctl_other"}
DELC = {"dack", "sdelay", "linkdelay", "line"}
allrows = []
for pre in args:
    J = json.load(open(pre + ".json"))
    rows = J["rows"]
    per = J["per_tb"]
    dur = J["dur"]
    if plant == "drop":
        w = max((r for r in rows if r["kind"] == "wire"), key=lambda r: r["d"])
        rows = [r for r in rows if r is not w]
    elif plant == "offset":
        rows = [dict(r) for r in rows]
        rows[len(rows) // 2]["d"] += 1000
    tot = sum(r["d"] for r in rows)
    tokens = max(1, round(dur / per))
    tol = max(0.01 * per, 100) * tokens
    exact = all(r["exact"] for r in rows)
    # the walk's own consistency: event times must be reproduced by the arcs
    tcheck = all(rows[i + 1]["t"] - rows[i]["t"] == rows[i + 1]["d"] for i in range(len(rows) - 1)) and \
        (rows[0]["t"] + dur - rows[-1]["t"] == rows[0]["d"])
    ok = abs(tot - tokens * per) <= tol and exact and tcheck
    # ---- phases ----
    # rise: arcs into uor / line_head / line on '+'
    for r in rows:
        r["phase"] = "rise" if (r["dcls"] in ("uor", "line_head", "line") and r["edge"] == "+") else None
    # the region whose line rises
    regs = sorted({r["dinst"] for r in rows if r["phase"] == "rise"})
    # locate: end of rise = last rise arc (line output rise); input link C fall, input link C rise
    n = len(rows)
    idx_rise = [i for i, r in enumerate(rows) if r["phase"] == "rise"]
    shape = "one-channel" if len(regs) == 1 else "multi-region(%s)" % ",".join(regs)
    linkC_events = [(i, r) for i, r in enumerate(rows) if r["kind"] == "cell" and r["dcls"] == "linkC"]
    if len(regs) == 1 and idx_rise:
        reg = regs[0]
        e = idx_rise[-1]                     # line output rise
        order = [(e + 1 + k) % n for k in range(n - 1 - len(idx_rise))] if False else None
        # walk forward from the line's output rise, cyclically
        seq = [(e + 1 + k) % n for k in range(n)]
        # input link = the link C whose fall comes from an acknowledge (dack / forkC / env) after the line rise
        st_ = "fwd_hs"
        a_inst = None
        for i in seq:
            r = rows[i]
            if r["phase"] == "rise":
                continue
            if st_ == "fwd_hs" and r["kind"] == "cell" and r["dcls"] == "linkC" and r["edge"] == "-" and \
                    rows[i - 1]["scls"] in ("dack", "forkC", "env", "linkC_hold", "ctl_other"):
                r["phase"] = "fwd_hs"
                st_ = "rtz"
                a_inst = r["dinst"]
                continue
            if st_ == "rtz" and r["kind"] == "cell" and r["dcls"] == "linkC" and r["edge"] == "+" and r["dinst"] == a_inst:
                r["phase"] = "rtz"
                st_ = "rearm"
                continue
            r["phase"] = st_
        if st_ != "rearm":
            shape = "unrecognised"
            for r in rows:
                if r["phase"] != "rise":
                    r["phase"] = "other_hs"
    else:
        for r in rows:
            if r["phase"] != "rise":
                r["phase"] = "other_hs"
    for r in rows:
        if r["kind"] == "wire":
            r["cls"] = "wire_inter" if r["dinst"].split("[")[0] != r["sinst"].split("[")[0] or \
                (r["dinst"] != r["sinst"]) else "wire_intra"
            if r["scls"] == "env" or r["dcls"] == "env":
                r["cls"] = "wire_inter"
        elif r["kind"] == "cell":
            r["cls"] = "lut_delay" if r["dcls"] in DELC else ("lut_ctl" if r["dcls"] in LUTC else "lut_other")
            if r["dcls"] in ("line_head",):
                r["cls"] = "lut_delay"
        else:
            r["cls"] = "env"
    # link stages on the cycle and how the cycle enters them (req side / ack side)
    ent = {}
    for i, r in enumerate(rows):
        if r["kind"] == "cell" and r["dcls"] == "linkC":
            src = rows[i - 1]["scls"]
            side = "ack" if src in ("dack", "forkC", "linkC_hold") or (src == "env" and "_ack" in rows[i - 1]["sinst"]) else "req"
            ent.setdefault(r["dinst"], []).append(r["edge"] + side)
    coupled = [k for k, v in ent.items() if len(set(x[1:] for x in v)) > 1]
    # slow-fall lines eligible for fast fall (B): link DELAY elements on a falling edge (bd_link RFAST); mux / merge
    # lines would show as ctl_other here (none in a straight kernel)
    b_elem = [r for r in rows if r["kind"] == "cell" and r["dcls"] == "linkdelay" and r["edge"] == "-"]
    ph = {}
    for r in rows:
        ph.setdefault(r["phase"], {}).setdefault(r["cls"], 0)
        ph[r["phase"]][r["cls"]] += r["d"]
    hs = sum(r["d"] for r in rows if r["phase"] != "rise")
    rec = dict(pre=pre, per=per, tot=tot, tokens=tokens, ok=ok, shape=shape, regs=regs, ph=ph, hs=hs,
               rise=sum(r["d"] for r in rows if r["phase"] == "rise"), ent=ent, coupled=coupled,
               b=sum(r["d"] for r in b_elem), nb=len(b_elem), rows=rows,
               nhops=sum(1 for r in rows if r["phase"] != "rise" and r["kind"] == "cell"))
    allrows.append(rec)
    print("== %s" % pre)
    print("   CHECK %s: sum of arcs %d ps vs %d token(s) x measured period %.0f ps (tol %.0f); all arcs exact %s; "
          "event times reproduced %s%s" % ("PASS" if ok else "FAIL", tot, tokens, per, tol, exact, tcheck,
                                         "   [planted: %s]" % plant if plant else ""))
    print("   shape %s, region(s) %s; link stages: %s; coupled (entered from both sides): %s" %
          (shape, ",".join(regs), " ".join("%s:%s" % (k, "/".join(v)) for k, v in ent.items()), coupled or "none"))
    print("   rise %d ps (%.1f %%) | handshake (everything else) %d ps (%.1f %%), %d cell arcs" %
          (rec["rise"], 100 * rec["rise"] / tot, hs, 100 * hs / tot, rec["nhops"]))
    for p in ("rise", "fwd_hs", "rtz", "rearm", "other_hs"):
        if p in ph:
            s = sum(ph[p].values())
            print("   %-8s %6d ps  " % (p, s) + "  ".join("%s %d" % (k, v) for k, v in sorted(ph[p].items())))
    hw = sum(v for p, d in ph.items() if p != "rise" for k, v in d.items() if k.startswith("wire"))
    hl = sum(v for p, d in ph.items() if p != "rise" for k, v in d.items() if k == "lut_ctl")
    hd = sum(v for p, d in ph.items() if p != "rise" for k, v in d.items() if k == "lut_delay")
    he = sum(v for p, d in ph.items() if p != "rise" for k, v in d.items() if k == "env")
    rec.update(hw=hw, hl=hl, hd=hd, he=he)
    print("   handshake by class: wire %d (%.0f %%), ctl LUT %d (%.0f %%), delay elements %d (%.0f %%), env %d" %
          (hw, 100 * hw / hs, hl, 100 * hl / hs, hd, 100 * hd / hs, he))
    print("   bound A (decoupled, waits across a link): %d ps; bound B (slow-fall link DELAY elements on falls): %d ps "
          "(%d el)" % (0 if not coupled else -1, rec["b"], rec["nb"]))
if len(allrows) > 1:
    def mr(xs):
        return "%.2f [%.2f-%.2f]" % (st.mean(xs) / 1000, min(xs) / 1000, max(xs) / 1000)
    print("== MEAN [range] over %d routes (ns)" % len(allrows))
    print("   period %s" % mr([r["per"] for r in allrows]))
    print("   rise %s; handshake %s; handshake share %.1f %% [%.1f-%.1f]" % (
        mr([r["rise"] for r in allrows]), mr([r["hs"] for r in allrows]),
        st.mean([100 * r["hs"] / r["tot"] for r in allrows]), min(100 * r["hs"] / r["tot"] for r in allrows),
        max(100 * r["hs"] / r["tot"] for r in allrows)))
    for p in ("fwd_hs", "rtz", "rearm"):
        xs = [sum(r["ph"].get(p, {}).values()) for r in allrows]
        print("   %-7s %s" % (p, mr(xs)))
    print("   handshake wire %s (%.0f %%), ctl LUT %s, delay elements %s, env %s" % (
        mr([r["hw"] for r in allrows]), st.mean([100 * r["hw"] / r["hs"] for r in allrows]),
        mr([r["hl"] for r in allrows]), mr([r["hd"] for r in allrows]), mr([r["he"] for r in allrows])))
    print("   checks: %s" % " ".join("PASS" if r["ok"] else "FAIL" for r in allrows))
