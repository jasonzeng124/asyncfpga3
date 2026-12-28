#!/usr/bin/env python3
"""hs_hops.py PREFIX... -- the binding cycle of each route (hs_trace.py PREFIX.json) as handshake HOPS (wire + the cell it
drives), rising pass and falling pass side by side, and per-option bounds (helper h13b, PROGRAM 13 b).

A hop is named by the cell it drives (class:instance).  In an edge-independent delay model (the GLS's: one prjxray
value per pin and per wire) a hop crossed on both passes costs the same twice; the table shows it.
Bounds printed (fractions of the period; ESTIMATES are marked so):
  A  decoupled controller: arcs that reach a link stage from its other side (a stage entered from both sides); else 0.
  B  fast fall: slow-fall link DELAY elements on the falling pass, minus one element per line.
  2P every falling arc 0 (two-phase; owner-excluded, reference only): the falling pass's hops.
  Cd the DACK hop (link C -> its own DACK element: intra-stage wire + element), both passes.  Descriptive, NOT a
     separate bound: where the element sits between B and A, moving it next to its C moves the distance onto the
     DACK -> A.C wire (Cw counts the distance once).
  Cw handshake wires above the route's own median chain-internal wire (the RLOC'd line's element-to-element hop): what
     a placement as tight as the line's own could remove (ESTIMATE), over the FREE hops only: a rising hop on the
     forward request path (A.C+ -> join+, line z+ -> B.C+) is matched against data (the data launches at A.C+, the line
     is sized so the request arrives after it), so a shorter wire there only makes the sizer add elements.  Cw_all:
     every handshake wire (upper reference).
  Cu the rise part's uor anchor hop (join -> uor -> line head: one wire + one LUT more than join -> head).  NOT free:
     it is on the matched request path, so removing it only lengthens the line; listed for the record.
"""
import json, statistics as st, sys

tab = []
for pre in sys.argv[1:]:
    J = json.load(open(pre + ".json"))
    rows, per = J["rows"], J["per_tb"]
    # pair wire + cell into hops
    hops = []
    i = 0
    while i < len(rows):
        r = rows[i]
        if r["kind"] == "wire" and i + 1 < len(rows) and rows[i + 1]["kind"] == "cell" and rows[i + 1]["dst"] == r["dst"]:
            c = rows[i + 1]
            hops.append(dict(name="%s:%s" % (c["dcls"], c["dinst"]), edge=c["edge"], wire=r["d"], cell=c["d"],
                             wcls="intra" if r["dinst"] == r["sinst"] else "inter", src="%s:%s" % (r["scls"], r["sinst"]),
                             dcls=c["dcls"], dinst=c["dinst"]))
            i += 2
        else:
            hops.append(dict(name="%s:%s" % (r["dcls"], r["dinst"]), edge=r["edge"], wire=r["d"] if r["kind"] == "wire" else 0,
                             cell=r["d"] if r["kind"] != "wire" else 0, wcls="?", src="%s:%s" % (r["scls"], r["sinst"]),
                             dcls=r["dcls"], dinst=r["dinst"]))
            i += 1
    rise_line = [h for h in hops if h["dcls"] in ("uor", "line_head", "line") and h["edge"] == "+"]
    chain_w = [h["wire"] for h in hops if h["dcls"] == "line" and h["edge"] == "+"]
    med_chain = st.median(chain_w) if chain_w else 0
    hs = [h for h in hops if not (h["dcls"] in ("uor", "line_head", "line") and h["edge"] == "+")]
    print("== %s  period %.0f ps, %d hops (%d in the line's rise)" % (pre, per, len(hops), len(rise_line)))
    # rising-pass / falling-pass pairs by hop name
    byname = {}
    for h in hs:
        byname.setdefault(h["name"], {})[h["edge"]] = h
    print("   %-28s %-26s %6s %6s | %6s %6s  %s" % ("hop (cell driven)", "from", "wire+", "cell+", "wire-", "cell-", "wire"))
    for n, d in byname.items():
        p, m = d.get("+"), d.get("-")
        src = (p or m)["src"]
        print("   %-28s %-26s %6s %6s | %6s %6s  %s" % (n, src, p["wire"] if p else "", p["cell"] if p else "",
                                                    m["wire"] if m else "", m["cell"] if m else "", (p or m)["wcls"]))
    rl = sum(h["wire"] + h["cell"] for h in rise_line)
    print("   line rise (join -> uor -> head -> ... -> z): %d ps in %d hops; median chain-internal wire %d ps" %
          (rl, len(rise_line), med_chain))
    # bounds
    fall = sum(h["wire"] + h["cell"] for h in hs if h["edge"] == "-")
    dack = sum(h["wire"] + h["cell"] for h in hs if h["dcls"] == "dack" and h["wcls"] == "intra")
    hsw = [h["wire"] for h in hs]
    cw_all = sum(max(0, w - med_chain) for w in hsw)
    ACK = ("dack", "forkC", "linkC_hold")
    free = [h for h in hs if not (h["edge"] == "+" and (h["dcls"] in ("joinC", "ctl_other") or
                                                        (h["dcls"] == "linkC" and h["src"].split(":")[0] not in ACK)))]
    cw = sum(max(0, h["wire"] - med_chain) for h in free)
    uor = [h for h in rise_line if h["dcls"] in ("uor", "line_head")]
    cu = sum(h["wire"] + h["cell"] for h in uor if h["dcls"] == "uor")
    rec = dict(pre=pre, per=per, fall=fall, dack=dack, cw=cw, cw_all=cw_all, cu=cu, hs=sum(h["wire"] + h["cell"] for h in hs), rl=rl)
    tab.append(rec)
    print("   bounds (ps, %% of period): A 0 (no stage entered from both sides: see hs_an.py) | B 0 | 2P %d (%.1f %%) | "
          "Cd (descriptive) %d (%.1f %%) | Cw %d (%.1f %%, ESTIMATE, free hops) [Cw_all %d (%.1f %%)] | Cu (matched, not free) %d (%.1f %%)" % (
              fall, 100 * fall / per, dack, 100 * dack / per, cw, 100 * cw / per, cw_all, 100 * cw_all / per, cu, 100 * cu / per))
if len(tab) > 1:
    def mr(k):
        xs = [100 * r[k] / r["per"] for r in tab]
        return "%.1f %% [%.1f-%.1f]" % (st.mean(xs), min(xs), max(xs))
    print("== MEAN [range] over %d routes, as %% of the period: 2P %s | Cd %s | Cw (free) %s | Cw_all %s | Cu (matched, not free) %s" %
          (len(tab), mr("fall"), mr("dack"), mr("cw"), mr("cw_all"), mr("cu")))
