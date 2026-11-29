#!/usr/bin/env python3
"""tools-A/race/ramco.py MDIR [--ram-y Y ...]  (shard A, 2026-11-29, FOR-RESEARCH A74; UNTRUSTED extraction + arithmetic)

A lower bound (kappa_lo) for the CLOCK-TO-OUT race of every RAMB18 read path of a decoded memory route. A load
station captures the RAM's word in a latch (bdc/mem.py CAPTURE, `ucap`): it is transparent until `done` rises and
closes it. The word has to reach the latch before the latch closes.

  Launch: ram_clk, the clock buffer's output inside bd_mem. Both the RAM's clock pin and the acknowledge line (DCO)
  read this one net (cells/rtl/bd_mem.v: "keep the capture edge and the timing tap downstream of the same buffer").

  Data side, an upper bound. The longest path of maximum delays: ram_clk, the routing to CLKARDCLK, the RAM's CLK -> DO
  arc, the routing from DO to the latch's data pin, and that pin's arc. The RAM arc is prjxray's SLOW_MAX (2454 ps)
  by default, or with --ram-y Y it is 585 + Y x 1869 ps (prjxray (0.585::1.098)(1.353::2.454) at band position Y, as
  in research's design note for T_CO).

  Close side, a lower bound: a forcing walk (B's ChainHold logic, as ramsafe.py's request side). Walk back from the
  latch's enable pin, which holds the value that keeps the latch transparent, through gates where one pin, at its own
  old value, holds the gate's output at its old value. A storage node's feedback pin counts at the node's own old
  value. Only at the capture latch's own enable gate (ucapen = ~done & ~z_ack) may pins force jointly: the bound there
  is the least of their bounds, and a pin with no bound of its own is a printed premise (the consumer's z_ack stays
  low until done has risen, which closes the latch first). The walk ends at ram_clk (old value 0). Close = the largest sum of minimum delays over such
  chains, plus the enable pin's arc; any one chain is a valid bound. Through bd_mem's DCO line this follows the line
  element by element: an element's fast-fall input (ram_clk itself) also holds it at 0, but a chain through the
  line's previous element is longer, and the largest is taken.

  Capture: Data <= Close, where Data also carries the latch's feedback window: the new word, at the latch's output
  through the data pin's arc (max), must go round the feedback (routing and the feedback pin's arc, max) before the
  enable's change (its pin arc, min) takes effect, plus H_RUNT's read filter width (--runt, default 20 ps, simx --w).
  (Without the feedback window, as in capsafe.py's convention, cocheck.sh's simulation failed 17-43 ps INSIDE the
  bound on share_test_2 s1: that convention is optimistic for a LUT latch.)
  kappa_lo = (Close - Data) / (Close + Data), per corner c in {0, 1} of the net's arcs. The reported value is the least
  over the latch bits that read the RAM's DO bits.

The latches are found as the storage LUTs (an output that feeds back to its own LUT) reading a DO bit directly through
routing. A DO bit read only by logic (no latch) is listed as "not captured here". NOT covered: the hold half (the
word must not change before the latch has closed); reads by the host port."""
import collections, heapq, json, re, sys
M = sys.argv[1]
YS = [float(sys.argv[i + 1]) for i, a in enumerate(sys.argv) if a == "--ram-y"]
RUNT = float(sys.argv[sys.argv.index("--runt") + 1]) if "--runt" in sys.argv else 20.0   # H_RUNT(w), simx --w
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
cons = collections.defaultdict(list)
for gi, g in enumerate(G):
    for p, u in enumerate(g["ins"]):
        cons[u].append((gi, p))
lerp = lambda a, b, c: a + (b - a) * c


def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return (bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]).replace("bridge_i.udut.", "")


def through(u):
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"):
            return u
        u = G[gi]["ins"][0]
    return u


def constval(u):
    s = through(u); gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const":
        return None
    return 1 if "VCC" in G[gi]["name"].upper() else 0 if "GND" in G[gi]["name"].upper() else None


def depends(g, p):
    """does LUT g's function depend on pin p, for some value of its other non-constant pins (constant pins at their
    values: a fractured LUT6's O6 with I5 tied high does not read the O5 half's pins)?"""
    k = len(g["ins"]); init = int(g["init"])
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    for ad in range(1 << k):
        if any(v is not None and ((ad >> i) & 1) != v for i, v in fix.items()):
            continue
        if ((init >> ad) & 1) != ((init >> (ad ^ (1 << p))) & 1):
            return True
    return False


def amin(g, p, c):
    return lerp(g["arcs"][p]["fmin"], g["arcs"][p]["smin"], c)


def amax(g, p, c):
    return lerp(g["arcs"][p]["fmax"], g["arcs"][p]["smax"], c)


def route_max(u, target, c):
    """max delay along the pip / hop chain that drives node target back to node u (None if target is not on it)"""
    t, acc = target, 0.0
    for _ in range(400):
        if t == u:
            return acc
        gi = drv.get(t)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"):
            return None
        acc += amax(G[gi], 0, c); t = G[gi]["ins"][0]
    return None


def readers(u):
    """the non-routing (gate, pin) reached from node u through pips / hops, with the routing's max delay per corner"""
    out, todo = [], [(u, (0.0, 0.0))]
    while todo:
        v, d = todo.pop()
        for gi, p in cons.get(v, []):
            g = G[gi]
            if g["kind"] in ("pip", "hop"):
                todo.append((g["out"], (d[0] + amax(g, 0, 0), d[1] + amax(g, 0, 1))))
            else:
                out.append((gi, p, d))
    return out


def forces(g, q, vq, w, others0):
    """with pin q at vq (feedback pins at w, constants at their values; others0: every other pin at 0), is g's output w?"""
    k = len(g["ins"]); init = int(g["init"])
    fix = {}
    for i, u in enumerate(g["ins"]):
        cv = constval(u)
        if cv is not None:
            fix[i] = cv
        elif through(u) == g["out"]:
            fix[i] = w
        elif others0 and i != q:
            fix[i] = 0
    fix[q] = vq
    for ad in range(1 << k):
        if any(((ad >> i) & 1) != v for i, v in fix.items()):
            continue
        if ((init >> ad) & 1) != w:
            return False
    return True


def close_walk(C, c, PREM, allow):
    """R(u, w): a lower bound on how long node u keeps value w after ram_clk (node C, old value 0) rises; None: no
    bound. Each step is a forcing argument checked on the gate's INIT:
      * pins that ALONE hold the output at w (a storage node's feedback pin at w): the output cannot change until
        every one of them has changed, so the largest of their bounds;
      * otherwise, at gates `allow` admits (the capture latch's enable gate ucapen), a pin q and the gate's other pins at 0 that
        TOGETHER hold it: the output can change when the first of them changes, so the smallest of their bounds. A
        pin there with no bound of its own is a premise (printed): assumed to stay 0 for the whole window."""
    memo, onst = {}, set()

    def R(u, w):
        key = (u, w)
        if key in memo:
            return memo[key]
        if u == C:
            return 0.0 if w == 0 else None
        gi = drv.get(u)
        if gi is None or key in onst:
            return None
        g = G[gi]
        onst.add(key)
        best = None
        if g["kind"] in ("pip", "hop"):
            r = R(g["ins"][0], w)
            best = None if r is None else r + amin(g, 0, c)
        elif g["kind"] in ("lut5", "lut6"):
            free = [q for q, v in enumerate(g["ins"]) if constval(v) is None and through(v) != g["out"]]
            for q in free:
                for vq in (0, 1):
                    if forces(g, q, vq, w, False):
                        r = R(g["ins"][q], vq)
                        if r is not None and (best is None or r + amin(g, q, c) > best):
                            best = r + amin(g, q, c)
            if best is None and allow(cellof(g)):
                for q in free:
                    for vq in (0, 1):
                        if not forces(g, q, vq, w, True):
                            continue
                        S = [(q, vq)] + [(i, 0) for i in free if i != q]
                        rs, prem = [], []
                        for i, vi in S:
                            r = R(g["ins"][i], vi)
                            if r is None:
                                prem.append(i)
                            else:
                                rs.append(r + amin(g, i, c))
                        if rs and (best is None or min(rs) > best):
                            best = min(rs)
                            for i in prem:
                                PREM.add("%s: pin %d (%s) stays 0" % (cellof(g), i, cellof(G[drv[through(g["ins"][i])]])
                                                                       if through(g["ins"][i]) in drv else names[through(g["ins"][i])]))
        onst.discard(key)
        memo[key] = best
        return best
    R.memo = memo
    return R


def close_chain(R, u, w, allow, c):
    """the (gate output node, pin) steps of the forcing chain R chose from node u at value w back to ram_clk"""
    steps, cur = [], (u, w)
    for _ in range(2000):
        uu, ww = cur
        gi = drv.get(uu)
        if gi is None:
            break
        g = G[gi]
        if g["kind"] in ("pip", "hop"):
            steps.append((names[g["out"]], 0)); cur = (g["ins"][0], ww); continue
        target = R.memo.get((uu, ww))
        if target is None:
            break
        nxt = None
        free = [q for q, v in enumerate(g["ins"]) if constval(v) is None and through(v) != g["out"]]
        for q in free:
            for vq in (0, 1):
                r = R.memo.get((g["ins"][q], vq))
                if r is None:
                    continue
                if forces(g, q, vq, ww, False) and abs(r + amin(g, q, c) - target) < 1e-6:
                    nxt = (q, vq)
                elif allow(cellof(g)) and forces(g, q, vq, ww, True) and abs(r + amin(g, q, c) - target) < 1e-6:
                    nxt = nxt or (q, vq)
        if nxt is None:
            break
        steps.append((names[g["out"]], nxt[0])); cur = (g["ins"][nxt[0]], nxt[1])
    return steps


def shortest(src, c):
    dist = {src: 0.0}; pq = [(0.0, src)]
    while pq:
        d, u = heapq.heappop(pq)
        if d > dist.get(u, 1e18):
            continue
        for gi, p in cons.get(u, []):
            g = G[gi]
            if g["kind"] == "const" or (g["kind"] == "ram" and p != 0):
                continue   # a RAM's other pins are sampled at its clock edge: no combinational path to DO
            nd = d + amin(g, p, c)
            if nd < dist.get(g["out"], 1e18):
                dist[g["out"]] = nd; heapq.heappush(pq, (nd, g["out"]))
    return dist


storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}


WORST = [None]
CLSOUT = sys.argv[sys.argv.index("--classes") + 1] if "--classes" in sys.argv else None


def write_classes():
    """--classes OUT.json: the route's binding latch bit (least kappa_lo at the widest RAM, its corner): its data side
    (routing to CLKARDCLK, the RAM's CLK -> DO, routing to the latch's data pin, that pin) in class S, the forcing chain
    of its close side (and the latch's enable pin) in class F; for an injection check with simx --cdefault M."""
    k, c, w, C, clkpin, walks = WORST[0]
    gi, lg, p, qen, ven, st = w[9]
    g, L = G[gi], G[lg]
    S, F = [], []
    t = clkpin
    while t != C:
        gg = drv[t]; S.append(names[G[gg]["out"]]); t = G[gg]["ins"][0]
    roles = g["ram"]["roles"]
    S.append([names[g["out"]], 0])
    # routing from DO to the latch's data pin
    t = L["ins"][p]
    while t != g["out"]:
        gg = drv[t]; S.append(names[G[gg]["out"]]); t = G[gg]["ins"][0]
    S.append([names[L["out"]], p])
    F.append([names[L["out"]], qen])
    R = walks[st][c]
    for nm, pin in close_chain(R, L["ins"][qen], ven, lambda nm, st=st: nm.startswith(st), c):
        F.append([nm, pin])
    inj = [[names[x["out"]], 0] for x in G if x["kind"] == "ram"]
    json.dump({"S": S, "F": F, "corner": c, "slack": w[2] - w[3], "close": w[2], "data": w[3], "latch": cellof(L),
               "bit": g["name"], "ram_do_arcs": inj}, open(CLSOUT, "w"))
    print("classes: %s (corner %d, slack %+.0f ps at the widest RAM, %d S arcs, %d F arcs; latch %s, %s)"
          % (CLSOUT, c, w[2] - w[3], len(S), len(F), cellof(L), g["name"]))


def main():
  sites = collections.OrderedDict()
  for gi, g in enumerate(G):
      if g["kind"] == "ram":
          sites.setdefault(g["ram"]["site"], []).append(gi)
  if not sites:
      sys.exit("ramco: no RAMB18 in this net")
  for s, gis in sites.items():
      clkpin = G[gis[0]]["ins"][0]
      C = through(clkpin)
      cell = G[gis[0]]["ram"].get("json_cell", s).replace("bridge_i.udut.", "")
      PREM = set()
      PST, linkread = {}, set()
      rows_open = []
      walks = {}
      rows = []   # (y-label, corner, close, data, latch)
      uncaptured = 0
      for gi in gis:
          g = G[gi]
          lat = [(lg, p, d) for lg, p, d in readers(g["out"]) if G[lg]["out"] in storage]
          if not lat:
              uncaptured += 1; continue
          for lg, p, d in lat:
              L = G[lg]
              fb = [q for q, u in enumerate(L["ins"]) if through(u) == L["out"]]
              en = [q for q in range(len(L["ins"])) if q != p and q not in fb and constval(L["ins"][q]) is None
                    and depends(L, q)]
              # the enable value that keeps the latch transparent: with it, the output follows the data pin
              def transparent(q, ve):
                  k = len(L["ins"]); init = int(L["init"])
                  for ad in range(1 << k):
                      if ((ad >> q) & 1) != ve or any(constval(u) is not None and ((ad >> i) & 1) != constval(u)
                                                      for i, u in enumerate(L["ins"])):
                          continue
                      if ((init >> ad) & 1) == ((init >> (ad ^ (1 << p))) & 1):
                          return False
                  return True
              ens = [(q, ve) for q in en for ve in (0, 1) if transparent(q, ve)]
              if not ens:
                  continue
              st = cellof(L).split(".")[0] + "."          # the load station's instance prefix, e.g. 'uload0.'
              if ".ucap." not in cellof(L):
                  # a link stage reads DO directly (no capture latch): its latch is opaque until done reaches the link's
                  # controller. The OPEN criterion, sufficient and not necessary (A60): the word settles before the latch
                  # opens. Opening time: a single-pin forcing walk from the enable at its opaque value back to ram_clk.
                  linkread.add(cellof(L).split(".")[0])
                  def opaque(q, vo):
                      k = len(L["ins"]); init = int(L["init"])
                      for ad in range(1 << k):
                          if ((ad >> q) & 1) != vo or any(constval(u) is not None and ((ad >> i) & 1) != constval(u)
                                                          for i, u in enumerate(L["ins"])):
                              continue
                          if ((init >> ad) & 1) != ((init >> (ad ^ (1 << p))) & 1):
                              return False
                      return True
                  ops = [(q, vo) for q in en for vo in (0, 1) if opaque(q, vo)]
                  if "OPEN" not in walks:
                      PST["OPEN"] = set()
                      walks["OPEN"] = [close_walk(C, c, PST["OPEN"], lambda nm: False) for c in (0, 1)]
                  for ylab, y in [("widest", None)] + [("y=%g" % y, y) for y in YS]:
                      for c in (0, 1):
                          cands = [(walks["OPEN"][c](L["ins"][q], vo), q) for q, vo in ops]
                          cands = [x + amin(L, q, c) for x, q in cands if x is not None]
                          if not cands:
                              continue
                          op = max(cands)
                          rc = route_max(C, clkpin, c)
                          co = g["arcs"][0]["smax"] if y is None else 585 + y * 1869
                          data = (rc or 0.0) + co + d[c] + amax(L, p, c) + RUNT
                          rows_open.append((ylab, c, op, data, cellof(L), g["name"].split(".")[-1]))
                  continue
              if st not in walks:
                  PST[st] = set()
                  # joint forcing only at the capture latch's own enable gate (the premise there: the consumer's
                  # z_ack stays low until done has risen, which closes the latch first)
                  walks[st] = [close_walk(C, c, PST[st], lambda nm, st=st: nm == st + "ucapen") for c in (0, 1)]
              walk = walks[st]
              for ylab, y in [("widest", None)] + [("y=%g" % y, y) for y in YS]:
                  for c in (0, 1):
                      cands = [(walk[c](L["ins"][q], ve), q, ve) for q, ve in ens]
                      cands = [(x + amin(L, q, c), q, ve) for x, q, ve in cands if x is not None]
                      if not cands:
                          continue
                      close, qen, ven = max(cands)
                      rc = route_max(C, clkpin, c)
                      co = lerp(g["arcs"][0]["fmax"], g["arcs"][0]["smax"], c) if y is None else 585 + y * 1869
                      if y is None:
                          co = g["arcs"][0]["smax"]   # prjxray SLOW_MAX at every corner (the net's RAM arcs are unpinned)
                      # the new word must also go round the latch's feedback before the enable takes effect (the
                      # feedback window of B's latch_close_pin), and survive H_RUNT's read filter (RUNT ps)
                      fbw = max((route_max(L["out"], L["ins"][f], c) or 0.0) + amax(L, f, c) for f in fb) if fb else 0.0
                      data = (rc or 0.0) + co + d[c] + amax(L, p, c) + fbw + RUNT
                      rows.append((ylab, c, close, data, cellof(L), g["name"].split(".")[-1], rc or 0.0, co, d[c],
                                   (gi, lg, p, qen, ven, st)))
      if rows_open:
          out = []
          for ylab in ["widest"] + ["y=%g" % y for y in YS]:
              best = None
              for c in (0, 1):
                  rr = [r for r in rows_open if r[0] == ylab and r[1] == c]
                  if not rr:
                      continue
                  w = min(rr, key=lambda r: (r[2] - r[3]) / (r[2] + r[3]))
                  k = (w[2] - w[3]) / (w[2] + w[3])
                  if best is None or k < best[0]:
                      best = (k, c, w)
              if best:
                  k, c, w = best
                  out.append("%s: kappa_lo %.3f (corner %d: opens >= ram_clk + %.0f, word settled <= ram_clk + %.0f; slack %+.0f ps; latch %s, %s)"
                             % (ylab, k, c, w[2], w[3], w[2] - w[3], w[4], w[5]))
          print("%s (%s), launch %s, read by link stage(s) %s directly, OPEN criterion (sufficient, not necessary): %s"
                % (s, cell, names[C], sorted(linkread), "; ".join(out) if out else "not bounded (no forcing walk to ram_clk)"))
          if "OPEN" in PST:
              print("    premises: %s" % ("; ".join(sorted(PST["OPEN"])) or "none"))
      if not rows:
          if not rows_open:
              print("%s (%s): no load station's capture latch reads its DO bits%s" % (s, cell,
                    "; read directly by link stage(s) %s: not bounded" % sorted(linkread)
                    if linkread else " (%d bits read by logic only)" % uncaptured))
          continue
      out = []
      for ylab in ["widest"] + ["y=%g" % y for y in YS]:
          best = None
          for c in (0, 1):
              rr = [r for r in rows if r[0] == ylab and r[1] == c]
              w = min(rr, key=lambda r: (r[2] - r[3]) / (r[2] + r[3]))
              k = (w[2] - w[3]) / (w[2] + w[3])
              if best is None or k < best[0]:
                  best = (k, c, w)
          k, c, w = best
          out.append("%s: kappa_lo %.3f (corner %d: close >= ram_clk + %.0f, data <= ram_clk + %.0f = clk route %.0f + "
                     "CLK->DO %.0f + DO route %.0f + pin; slack %+.0f ps; latch %s, %s)"
                     % (ylab, k, c, w[2], w[3], w[6], w[7], w[8], w[2] - w[3], w[4], w[5]))
      print("%s (%s), launch %s, %d latch bits%s: %s" % (s, cell, names[C], len({r[4] + r[5] for r in rows}),
                                                          ", %d DO bits not latched here" % uncaptured if uncaptured else "",
                                                          "; ".join(out)))
      wst = min(rows, key=lambda r: (r[2] - r[3]) / (r[2] + r[3]))[9][5]
      print("    premises of %s's walk: %s" % (wst.rstrip("."), "; ".join(sorted(PST[wst])) or "none"))
      if linkread:
          print("    also read directly by link stage(s) %s: not bounded here" % sorted(linkread))
      for c in (0, 1):
          rr = [r for r in rows if r[0] == "widest" and r[1] == c]
          w = min(rr, key=lambda r: (r[2] - r[3]) / (r[2] + r[3]))
          k = (w[2] - w[3]) / (w[2] + w[3])
          if WORST[0] is None or k < WORST[0][0]:
              WORST[0] = (k, c, w, C, clkpin, walks)


import threading
sys.setrecursionlimit(1000000)
threading.stack_size(512 * 1024 * 1024)
def run():
    main()
    if CLSOUT and WORST[0] is not None:
        write_classes()


t = threading.Thread(target=run); t.start(); t.join()
