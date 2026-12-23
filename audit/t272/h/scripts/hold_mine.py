#!/usr/bin/env python3
"""hold_mine.py BUILD_DIR OUT_TSV [--fasm F] [--routed J] -- my own hold check of one kept Dynamatic route (audit T272 h),
written without research's hold_fast.py / dyn_sta.py code, plus a per-pin input-class re-judgement of every failing
flop D pin.

Inputs (all from the route's kept build, BUILD_DIR = .../dyn38/<K>_s<S>):
  gls/xray.sdf        xray_delay.py's SDF: per arc FAST_MIN:SLOW_MIN:SLOW_MAX, FAST_MAX in a /* */ comment;
                      SETUPHOLD checks (hold = the largest number of the hold triple, as research does)
  ../../crpr.json     clock_crpr.py's clock-net tree (element FAST_MIN/FAST_MAX, per clock pin the element path); used
                      ONLY for the common-path credit between a launch and a capture clock pin
  route/dynsil_top.fasm, route/dynsil_top_routed.json, $XRAY_DB/xc7z010/tilegrid.json: the classifier
Timing model (Vivado's min analysis, as research states it): data = launch clock FAST_MIN + clk->Q FAST_MIN + arcs
FAST_MIN; capture = capture clock FAST_MAX minus the FAST_MAX-FAST_MIN spread of the clock path the two pins share
(PS7 -> BUFG -> BUFG out, plus the shared prefix of the BUFG net tree); slack = data - capture - hold.
Per failing flop D pin (exact slack < 0) the classifier reads the FF's BEL from the routed json, the slice's FFMUX /
5FFMUX setting from the fasm, and nextpnr's site pip on the D net (ROUTING attribute), and re-judges the pin at the
site pin DS187 (v1.21 Table 62, -1C/-1I/-1LI) specifies:
  LUT-fed  (xFFMUX O6/O5, x5FFMUX IN_A): every input of the driving LUT, TAH 180 ps (An-Dn input to CLK)
  bypass   (xFFMUX AX..DX, x5FFMUX IN_B): the AX..DX site pin = D arrival minus the db's FAST_MIN ax->xFF routing-BEL
           delay that xray_delay.py charges, TCKDI 260 ps (AX-DX input to CLK)
  carry / F7 / F8: reported, not re-judged (DS187's 'AX-DX through MUXs and/or carry' row covers only the AX path)
Also written: the slack with the D hold replaced by the lead's 225 ps (prjxray FF_INIT SLICEL top)."""
import argparse
import collections
import heapq
import json
import os
import re
import sys

CLK = re.compile(r"^(CK|CLK|C|CLKARDCLK|CLKBWRCLK)$")
RX_TRI = re.compile(r"\((-?\d+(?:\.\d+)?)(?::(-?\d+(?:\.\d+)?):(-?\d+(?:\.\d+)?))?\)")
RX_FMAX = re.compile(r"/\* FAST_MAX (-?\d+(?:\.\d+)?) \*/")
TAH, TCKDI, LEAD = 180.0, 260.0, 225.0


def unesc(s):
    return re.sub(r"\\(.)", r"\1", s)


def split_pin(ref):
    k = len(ref) - 1
    while k >= 0:
        if ref[k] == "/" and (k == 0 or ref[k - 1] != "\\"):
            return unesc(ref[:k]), ref[k + 1:]
        k -= 1
    raise ValueError(ref)


def sdf_tokens(line):
    """split an SDF line into atoms, keeping backslash-escaped characters inside atoms"""
    out, cur, i = [], "", 0
    while i < len(line):
        ch = line[i]
        if ch == "\\" and i + 1 < len(line):
            cur += line[i:i + 2]; i += 2; continue
        if ch in "() \t\n":
            if cur:
                out.append(cur); cur = ""
            if ch in "()":
                out.append(ch)
        else:
            cur += ch
        i += 1
    if cur:
        out.append(cur)
    return out


def parse_sdf(path):
    arcs = []                     # (src, dst, fmin, fmax) data + clock arcs; nodes = (inst, pin)
    launch = {}                   # Q node -> (clock pin node, cq fmin)
    hold = {}                     # D node -> (clock pin node, hold ps)
    ctype = {}
    ct = inst = None
    for line in open(path):
        s = line.strip()
        if s.startswith("(CELLTYPE"):
            ct = s.split('"')[1]; continue
        if s.startswith("(INSTANCE"):
            inst = unesc(s[len("(INSTANCE"):].rstrip(")").strip()); ctype[inst] = ct; continue
        if s.startswith("(INTERCONNECT"):
            body = s.split("/*")[0]
            t = sdf_tokens(body)
            src, dst = split_pin(t[2]), split_pin(t[3])
            tri = RX_TRI.findall(body)
            fmin = min(float(x[0]) for x in tri)
            m = RX_FMAX.search(s)
            fmax = float(m.group(1)) if m else None
            arcs.append((src, dst, fmin, fmax)); continue
        if s.startswith("(IOPATH"):
            body = s.split("/*")[0]
            t = [x for x in sdf_tokens(body) if x not in ("(", ")")]
            # IOPATH in out (..) (..)  or  IOPATH posedge in out ...
            k = 1
            if t[k] in ("posedge", "negedge"):
                k += 1
            pin_in, pin_out = t[k], t[k + 1]
            tri = RX_TRI.findall(body)
            fmin = min(float(x[0]) for x in tri)
            m = RX_FMAX.search(s)
            fmax = float(m.group(1)) if m else None
            if CLK.match(pin_in) and ct != "BUFGCTRL":
                old = launch.get((inst, pin_out))
                if old is None or fmin < old[1]:
                    launch[(inst, pin_out)] = ((inst, pin_in), fmin)
            else:
                arcs.append(((inst, pin_in), (inst, pin_out), fmin, fmax))
            continue
        if s.startswith("(SETUPHOLD"):
            t = [x for x in sdf_tokens(s) if x not in ("(", ")")]
            # SETUPHOLD posedge D posedge CK (s) (h)
            dpin = t[2] if t[1] in ("posedge", "negedge") else t[1]
            rest = t[3:] if t[1] in ("posedge", "negedge") else t[2:]
            cpin = rest[1] if rest[0] in ("posedge", "negedge") else rest[0]
            if not CLK.match(cpin):
                continue
            tri = RX_TRI.findall(s)
            if len(tri) < 2:
                continue
            h = tri[1]
            hv = max(float(x) for x in h if x != "")
            node = (inst, dpin)
            old = hold.get(node)
            if old is None or hv > old[1]:
                hold[node] = ((inst, cpin), hv)
    return arcs, launch, hold, ctype


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("build")
    ap.add_argument("crpr")
    ap.add_argument("out")
    ap.add_argument("--tilegrid", default=os.path.join(os.environ.get("XRAY_DB", ""), "xc7z010", "tilegrid.json"))
    ap.add_argument("--timings", default=os.path.join(os.environ.get("XRAY_DB", ""), "timings"))
    ap.add_argument("--margin", type=float, default=0.0,
                    help="also classify / re-judge flop D pins whose exact slack is in [0, MARGIN) (rows that pass)")
    a = ap.parse_args()
    B = a.build
    arcs, launch, hold, ctype = parse_sdf(os.path.join(B, "gls", "xray.sdf"))
    # ---- clock: PS7 FCLKCLK* -> BUFGCTRL I -> O -> pins (FAST_MIN / FAST_MAX per pin)
    bufg = [i for i, c in ctype.items() if c == "BUFGCTRL"]
    assert len(bufg) == 1, bufg
    bg = bufg[0]
    cm_min = cm_max = None
    for s_, d_, fmn, fmx in arcs:
        if d_[0] == bg and ctype.get(s_[0]) == "PS7_PS7" and s_[1].startswith("FCLKCLK"):
            cm_min, cm_max = fmn, fmx
    io = [(fmn, fmx) for s_, d_, fmn, fmx in arcs if s_[0] == bg and d_[0] == bg]
    cm_min += io[0][0]; cm_max += io[0][1]
    cmin, cmax = {}, {}
    for s_, d_, fmn, fmx in arcs:
        if s_[0] == bg and s_[1] == "O":
            cmin[d_] = cm_min + fmn; cmax[d_] = cm_max + fmx
    cr = json.load(open(a.crpr))
    el = cr["elements"]
    spread = [e[1] - e[0] for e in el]
    paths = {k: v["path"] for k, v in cr["sinks"].items()}
    common_spread = cm_max - cm_min

    def credit(lp, cp):
        p1, p2 = paths.get("%s/%s" % lp), paths.get("%s/%s" % cp)
        s = common_spread
        if p1 is None or p2 is None:
            return s, False
        for x, y in zip(p1, p2):
            if x != y:
                break
            s += spread[x]
        return s, True
    # ---- data graph (clock net arcs excluded)
    succ, pred = collections.defaultdict(list), collections.defaultdict(list)
    for s_, d_, fmn, fmx in arcs:
        if s_[0] == bg or d_[0] == bg:
            continue
        succ[s_].append((d_, max(fmn, 0.0)))
        pred[d_].append((s_, max(fmn, 0.0)))
    A = {}
    for q, (lp, cq) in launch.items():
        if lp in cmin:
            A[q] = cmin[lp] + cq
    amin = min(A.values())
    # forward earliest arrival
    dist = {}
    h = [(t, i, q) for i, (q, t) in enumerate(A.items())]
    heapq.heapify(h)
    cnt = len(h)
    for q, t in A.items():
        dist[q] = min(dist.get(q, 1e18), t)
    while h:
        t, _, u = heapq.heappop(h)
        if t > dist.get(u, 1e18):
            continue
        for v, w in succ[u]:
            if t + w < dist.get(v, 1e18):
                dist[v] = t + w
                heapq.heappush(h, (t + w, cnt, v)); cnt += 1

    def exact(n, cp, hv, AA=None):
        AA = A if AA is None else AA
        """min over launches of data(u->n) - (cmax(cp) - credit(u's clock pin, cp) + hv); and the launch"""
        req_hi = cmax[cp] + hv
        best, bl, nmiss = 1e18, None, 0
        seen = {n: 0.0}
        hq = [(0.0, 0, n)]
        c = 1
        while hq:
            t, _, u = heapq.heappop(hq)
            if t > seen.get(u, 1e18):
                continue
            if u in AA:
                arr = AA[u] + t
                crd, ok = credit(launch[u][0], cp)
                nmiss += (not ok)
                sl = arr - (cmax[cp] - crd + hv)
                if sl < best:
                    best, bl = sl, u
            for v, w in pred[u]:
                nt = t + w
                if nt + amin <= req_hi + 1e-6 and nt < seen.get(v, 1e18):
                    seen[v] = nt
                    heapq.heappush(hq, (nt, c, v)); c += 1
        return best, bl, nmiss
    rows = []
    nfail = collections.Counter()
    worst = (1e18, None)
    for n, (cp, hv) in hold.items():
        if cp not in cmax or n not in dist:
            continue
        nocrpr = dist[n] - cmax[cp] - hv
        same = dist[n] - cmin[cp] - hv
        if nocrpr >= max(a.margin, 0.0):
            ex = nocrpr
            bl = None
        else:
            ex, bl, _ = exact(n, cp, hv)
        if ex < worst[0]:
            worst = (ex, n)
        if ex < 0:
            nfail[re.sub(r"\d+$", "", n[1])] += 1
        if ex < 0 or (ex < a.margin and n[1] == "D" and ctype.get(n[0]) == "SLICE_FFX"):
            rows.append((n, cp, hv, same, nocrpr, ex, bl))
    # ---- classifier
    tg = json.load(open(a.tilegrid))
    SLICEM_SITES = set(s_ for tv in tg.values() for s_, ty in tv.get("sites", {}).items() if ty == "SLICEM")
    rj = json.load(open(os.path.join(B, "route", "dynsil_top_routed.json")))
    top = rj["modules"]["top"]
    cells = top["cells"]
    # CQ FIX (sensitivity): xray_delay.py:474-477 gives EVERY slice flop FF_INIT's CLK->Q (FAST_MIN 99 SLICEL / 102
    # SLICEM), while nextpnr's own SDF and the hold it charges at D use REG_INIT_FF for AFF..DFF (CLK->Q FAST_MIN 112 /
    # 118, prjxray CLBL*_*.sdf). A2 = the launch table with REG_INIT_FF's CLK->Q for launches from AFF..DFF.
    CQ = {"SLICEL": (99.0, 112.0), "SLICEM": (102.0, 118.0)}
    A2 = dict(A)
    ncq = 0
    for q in A:
        cq_cell = cells.get(q[0])
        if q[1] == "Q" and ctype.get(q[0]) == "SLICE_FFX" and cq_cell:
            bel = cq_cell["attributes"].get("NEXTPNR_BEL", "")
            sty = ("SLICEM" if bel.split("/")[0] in SLICEM_SITES else "SLICEL") if bel else None
            if bel and not bel.endswith("5FF") and abs(launch[q][1] - CQ[sty][0]) < 0.5:
                A2[q] = A[q] - CQ[sty][0] + CQ[sty][1]
                ncq += 1
    bit2net = {}
    for nm, v in top["netnames"].items():
        for b in v["bits"]:
            if isinstance(b, int):
                bit2net.setdefault(b, (nm, v.get("attributes", {}).get("ROUTING", "")))
    drivers = {}
    for cn, c in cells.items():
        for p, bits in c["connections"].items():
            if c["port_directions"].get(p) == "output":
                for b in bits:
                    drivers[b] = (cn, p)
    site2 = {}
    for tile, tv in tg.items():
        ss = [s for s, ty in tv.get("sites", {}).items() if ty in ("SLICEL", "SLICEM")]
        ss.sort(key=lambda s: int(re.match(r"SLICE_X(\d+)Y", s).group(1)))
        for i, s in enumerate(ss):
            site2[s] = (tile, "%s_X%d" % (tv["sites"][s], i), tv["sites"][s])
    feats = collections.defaultdict(set)
    for line in open(os.path.join(B, "route", "dynsil_top.fasm")):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        f = line.split()[0].split("[")[0]
        parts = f.split(".")
        if len(parts) >= 4 and "FFMUX" in parts[2]:
            feats[(parts[0], parts[1], parts[2])].add(parts[3])
    # ax -> xFF routing-BEL FAST_MIN from the db (what xray_delay.py charges for an X-fed FF)
    rb = {}
    for st in ("slicel", "slicem"):
        cur = None
        for line in open(os.path.join(a.timings, st + ".sdf")):
            m = re.search(r"\(INSTANCE (SLICE[LM])/(\w+)\)", line)
            if m:
                cur = (m.group(1), m.group(2)); continue
            m = re.search(r"\(INTERCONNECT (\w+) (\w+) \(([\d.]+)::([\d.]+)\)", line)
            if m and cur:
                rb[(cur[0], cur[1], m.group(1))] = float(m.group(3)) * 1000.0
    out = open(a.out, "w")
    out.write("pin\tbel\tsite_type\tfasm_mux\tsitepip\tdriver\tclass\thold_used\tslack_same\tslack_nocrpr\tslack_exact"
              "\tmux_fmin\tcheck_pin\tslack_ds187\tslack_lead225\tlaunch\tslack_ds187_B\tslack_exact_cqfix\n")
    summary = collections.Counter()
    cqsum = {"fail_cqfix": 0}
    for n, cp, hv, same, nocrpr, ex, bl in sorted(rows, key=lambda r: r[5]):
        inst, pin = n
        if pin != "D" or ctype.get(inst) != "SLICE_FFX":
            excq = exact(n, cp, hv, A2)[0] if ex < 0 else ex
            cqsum["fail_cqfix"] += excq < 0
            cqsum["worst_cqfix"] = min(cqsum.get("worst_cqfix", 1e18), excq)
            out.write("%s/%s\t-\t-\t-\t-\t-\tnon-FF\t%.0f\t%.0f\t%.0f\t%.0f\t-\t-\t-\t-\t%s\t-\t%.0f\n"
                      % (inst, pin, hv, same, nocrpr, ex, "%s/%s" % bl if bl else "-", excq))
            summary["nonFF"] += 1
            continue
        c = cells[inst]
        bel = c["attributes"].get("NEXTPNR_BEL", "?")
        site, belname = bel.split("/")
        tile, sx, sty = site2[site]
        letter = belname[0]
        muxname = ("%s5FFMUX" % letter) if belname.endswith("5FF") else ("%sFFMUX" % letter)
        fm = feats.get((tile, sx, muxname), set())
        fmux = ",".join(sorted(fm)) or "(none)"
        dbit = c["connections"]["D"][0]
        net, routing = bit2net.get(dbit, ("?", ""))
        sp = re.findall(r"SITEPIP/%s/(\w+)/(\w+)" % re.escape(site), routing)
        sp = [x for x in sp if x[0] == muxname.replace("FFMUX", "FFMUX")]
        sitepip = ",".join("%s/%s" % x for x in sp) or "-"
        drv = drivers.get(dbit)
        dstr = "%s/%s@%s" % (drv[0], drv[1], cells[drv[0]]["attributes"].get("NEXTPNR_BEL", "?")) if drv else "-"
        if fm & {"O6", "O5", "IN_A"}:
            cls = "LUT"
        elif fm & {"AX", "BX", "CX", "DX", "IN_B"}:
            cls = "bypass"
        elif fm & {"XOR", "CY"}:
            cls = "carry"
        elif fm & {"F7", "F8"}:
            cls = "F7F8"
        else:
            cls = "unknown"
        lead = ex + hv - LEAD
        ds, chk, mux = None, "-", None
        if cls == "LUT":
            # driver must be a LUT in the same site; check every input of it with TAH
            if drv and cells[drv[0]]["type"] == "SLICE_LUTX" and cells[drv[0]]["attributes"].get("NEXTPNR_BEL", "").startswith(site + "/"):
                lut = drv[0]
                ins = [(lut, p) for p, d in cells[lut]["port_directions"].items() if d == "input" and re.match(r"A\d$", p)]
                best = (1e18, None)
                for ip in ins:
                    if ip not in dist:
                        continue
                    sl, _, _ = exact(ip, cp, TAH)
                    if sl < best[0]:
                        best = (sl, ip[1])
                if best[1] is not None:
                    ds, chk = best[0], "LUT/" + best[1]
            else:
                chk = "driver-not-same-site-LUT"
        elif cls == "bypass":
            src = {"AFF": "ax", "BFF": "bx", "CFF": "cx", "DFF": "dx", "A5FF": "ax", "B5FF": "bx", "C5FF": "cx",
                   "D5FF": "dx"}[belname]
            mux = rb.get((sty, belname, src))
            if mux is not None:
                ds, chk = ex + hv - mux - TCKDI, "%sX(site pin)" % letter
        if ex >= 0:
            summary["pass_dynsta:" + cls] += 1
            if ds is not None and ds < 0:
                summary["pass_dynsta:" + cls + ":ds187_fail"] += 1
        summary[cls] += 1
        if ds is not None:
            summary[cls + (":ds187_fail" if ds < 0 else ":ds187_pass")] += 1
        summary[cls + (":lead_fail" if lead < 0 else ":lead_pass")] += 1
        excq = exact(n, cp, hv, A2)[0] if ex < 0 else ex
        if ex < 0:
            cqsum["fail_cqfix"] += excq < 0
            cqsum["worst_cqfix"] = min(cqsum.get("worst_cqfix", 1e18), excq)
        # reading B of DS187's TCKDI: the 0.26 ns at the flop itself (D, after the mux), i.e. hold 260 at D
        dsB = ds if cls == "LUT" else (ex + hv - TCKDI if cls == "bypass" else None)
        if dsB is not None:
            summary[cls + (":ds187B_fail" if dsB < 0 else ":ds187B_pass")] += 1
        out.write("%s/%s\t%s\t%s\t%s\t%s\t%s\t%s\t%.0f\t%.0f\t%.0f\t%.0f\t%s\t%s\t%s\t%.0f\t%s\t%s\t%.0f\n"
                  % (inst, pin, bel, sty, fmux, sitepip, dstr, cls, hv, same, nocrpr, ex,
                     "%.0f" % mux if mux is not None else "-", chk, "%.0f" % ds if ds is not None else "-", lead,
                     "%s/%s" % bl if bl else "-", "%.0f" % dsB if dsB is not None else "-", excq))
    out.close()
    print("hold_mine: %s worst exact %.1f at %s/%s; fail by pin: %s; classes: %s; cqfix: launches %d, nfail %d, worst %s"
          % (B, worst[0], worst[1][0], worst[1][1], dict(nfail), dict(sorted(summary.items())), ncq, cqsum["fail_cqfix"],
             "%.0f" % cqsum["worst_cqfix"] if "worst_cqfix" in cqsum else "-"))


if __name__ == "__main__":
    main()
