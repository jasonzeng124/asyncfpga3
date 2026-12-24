#!/usr/bin/env python3
"""signoff_joindip.py SO_DIR [--out TSV] -- formal A114 F2 on a signoff_audit.py result: the join dip of every A'j row,
by A114's one-pass recursion over the WHOLE request walk (replaces A113's capture-path dip, which A114's Lean
offpath_join_breaks shows is not sound: a crossing join on an in-edge off the capture path can become the earliest
between the corners).

Between FAST (t = 0) and SLOW (t = 1) every arc is affine in t. A row's later leg (its capture: the request walk, a
shortest join-aware walk_floor walk on MIN arcs) can fall below the chord of its two corner values; its earlier leg (the
data, a longest walk on MAX arcs) cannot rise above its chord (Lean chord_longest). So the row holds at every die
between the corners iff (the smaller corner margin) - D >= 0 (margin_between_corners), D = the later leg's dip bound:
  - the launch: D = 0; an arc: D unchanged (chord_affine);
  - a first arrival (a pin inside a level, a storage node other than an AND, the capture's minimum over its events, the
    credit's minimum over its launches): D = max_i (D_i - s_i), s_i = min over the two corners of (in-edge i's arrival -
    the node's arrival) (chord_first_fin);
  - a join (an AND seeded with its latest input; the credit's maximum over its inputs): the same input last at both
    corners: that input's D (chord_join_lead); else, i last at FAST by u, j last at SLOW by v: max(D_i, D_j) +
    u v / (u + v) (chord_join_cross; with k inputs the FAST and SLOW leaders' pair, chord_weaken). With ties, the
    smallest such bound;
  - the sibling credit (corner_audit's join floor: its own shortest walks from each launch L0 to the sibling input,
    minus a longest walk, which adds nothing; a first arrival over the launches, a join over the credited inputs) is a
    leaf of J's join carrying its OWN D inside the recursion (formal A115 Q1, Lean credit_readings (i), the tight
    reading; a114's "D 0 inside, the credit's D added at the row" is valid but never tighter). The row: D at the
    capture.
Per (launch S, capture p) pair of the row (corner_audit records every pair at each corner: DIP_CAPTURE, set by the
sign-off's twin): g = min(m_FAST, m_SLOW) - D; the row passes iff every pair's g >= 0, so its gate value is the minimum
of g over pairs. A pair whose credit applies at one corner only is taken without it at both (its own-request margins and
walk: the credit only raises the capture). FAIL CLOSED: a row whose pairs, walks or credits differ in structure between
the corners, whose derivation is missing or inconsistent, whose margins are not the TSV's, or that has no record at one
corner, is "FAIL" with the reason (never a pass).

Inputs: SO_DIR/<corner>/twin/result.json (corner_audit's aj_dip, A114) and SO_DIR/<corner>.tsv. Writes TSV (default
SO_DIR/joindip.tsv): key, dip (min corner (b) - the gate value: what so_cost subtracts), a / b per corner, the gate
value (a_dip = b_dip: A'j rows get no CRPR credit), verdicts, the binding pair, its mode (cred / own), D at the capture,
D of the credit, pairs, the largest pair D, a note. Prints the rows whose verdict the dip changes."""
import argparse, collections, csv, json, os, sys


class Bad(Exception):
    """a structure / consistency mismatch: the row fails closed"""


def load(so, corner):
    p = os.path.join(so, corner, "twin", "result.json")
    if not os.path.exists(p):
        return None
    return json.load(open(p))["r"].get("aj_dip")


def merge(dF, dS):
    """two corners' derivations of one walk -> ([(key, kind, aF, aS, [(input key, inF, inS)])] in topological order,
    {target: key}); Bad if they differ in anything but the numbers"""
    if not dF or not dS:
        raise Bad("no derivation at %s" % ("FAST" if not dF else "SLOW"))
    nF, nS = dF["n"], dS["n"]
    if len(nF) != len(nS) or set(dF["t"]) != set(dS["t"]):
        raise Bad("walks differ in size between the corners")
    kS = {(x[0], x[1]): x for x in nS}
    out = []
    for x in nF:
        key = (x[0], x[1])
        y = kS.get(key)
        if y is None or y[2] != x[2]:
            raise Bad("node %s differs between the corners" % (key,))
        pf = [((nF[i][0], nF[i][1]), v) for i, v in x[4]]
        ps = [((nS[i][0], nS[i][1]), v) for i, v in y[4]]
        if sorted(k for k, _ in pf) != sorted(k for k, _ in ps):
            raise Bad("in-edges of %s differ between the corners" % (key,))
        occ, sd = collections.Counter(), {}
        for k, v in ps:
            sd[(k, occ[k])] = v
            occ[k] += 1
        occ, ins = collections.Counter(), []
        for k, v in pf:
            ins.append((k, v, sd[(k, occ[k])]))
            occ[k] += 1
        out.append((key, x[2], x[3], y[3], ins))
    tF = {t: (nF[i][0], nF[i][1]) for t, i in dF["t"].items()}
    tS = {t: (nS[i][0], nS[i][1]) for t, i in dS["t"].items()}
    if tF != tS:
        raise Bad("targets at different levels between the corners")
    return out, tF


def first_dip(ins, aF, aS):
    """a first arrival: [(D_i, inF_i, inS_i)] -> max(0, max_i (D_i - s_i)) (chord_first_fin)"""
    if not ins or min(x[1] for x in ins) != aF or min(x[2] for x in ins) != aS:
        raise Bad("a first arrival is not the minimum of its inputs")
    return max(0.0, max(d - min(f - aF, s - aS) for d, f, s in ins))


def join_dip(ins, aF, aS):
    """a join: [(D_i, inF_i, inS_i)] -> the leaders' bound (chord_join_lead / chord_join_cross / chord_weaken)"""
    if not ins or max(x[1] for x in ins) != aF or max(x[2] for x in ins) != aS:
        raise Bad("a join is not the maximum of its inputs")
    cf = [i for i, x in enumerate(ins) if x[1] == aF]
    cs = [i for i, x in enumerate(ins) if x[2] == aS]
    both = set(cf) & set(cs)
    if both:
        return min(ins[i][0] for i in both)
    best = None
    for i in cf:
        for j in cs:
            u, v = ins[i][1] - ins[j][1], ins[j][2] - ins[i][2]
            d = max(ins[i][0], ins[j][0]) + (u * v / float(u + v) if u + v > 0 else 0.0)
            best = d if best is None else min(best, d)
    return best


def walk_dips(merged, fD=0.0):
    """D of every node of a merged walk; the credit's leaf "f" carries fD, the credit's own D (formal A115 Q1)"""
    D = {}
    for key, kind, aF, aS, ins in merged:
        if kind == "s":
            D[key] = 0.0
        elif kind == "f":
            D[key] = fD
        elif kind == "m":
            D[key] = first_dip([(D[k], f, s) for k, f, s in ins], aF, aS)
        elif kind == "j":
            D[key] = join_dip([(D[k], f, s) for k, f, s in ins], aF, aS)
        else:
            raise Bad("unknown node kind %r" % kind)
    return D


_WD = {}


def walk_dips_of(dF, dS, fD=0.0):
    """merge + walk_dips, once per pair of derivation objects and credit D -> (D, arrivals, targets)"""
    k = (id(dF), id(dS), fD)
    if k not in _WD or _WD[k][0] is not dF or _WD[k][1] is not dS:
        merged, tg = merge(dF, dS)
        _WD[k] = (dF, dS, walk_dips(merged, fD), {k_: (aF, aS) for k_, _, aF, aS, _ in merged}, tg)
    return _WD[k][2:]


def capture_dip(dF, dS, evF, evS, tF, tS, fD=0.0):
    """the capture: the minimum over its events e of (e's arrival + its arc) -> D (the credit leaf at fD)"""
    D, arr, tg = walk_dips_of(dF, dS, fD)
    if sorted(e for e, _ in evF) != sorted(e for e, _ in evS):
        raise Bad("capture events differ between the corners")
    aeS = dict((e, a) for e, a in evS)
    ins = []
    for e, aeF in evF:
        if e not in tg:
            raise Bad("capture event %s not in the derivation" % e)
        k = tg[e]
        ins.append((D[k], arr[k][0] + aeF, arr[k][1] + aeS[e]))
    return first_dip(ins, tF, tS)


def credit_dip(rF, rS):
    """the sibling credit (corner_audit's join floor) at both corners -> D, or None if it does not apply at both
    with the same structure (the pair is then taken without it)"""
    fF, fS = rF.get("floor") or {}, rS.get("floor") or {}
    if not fF or not fS:
        return None
    if set(fF) != set(fS) or len(fF) != 1:
        raise Bad("credit floors differ between the corners")
    J = next(iter(fF))
    ipsF = [x for x in rF["ips"] if x[3]]
    ipsS = [x for x in rS["ips"] if x[3]]
    if [x[0] for x in ipsF] != [x[0] for x in ipsS]:
        return None                       # an input credited at one corner only: the pair is taken without the credit
    terms = []
    for xF, xS in zip(ipsF, ipsS):
        ip, arcF, candF = xF[0], xF[1], xF[2]
        arcS, candS = xS[1], xS[2]
        if [c[0] for c in candF] != [c[0] for c in candS]:
            raise Bad("credit launches differ between the corners for %s" % ip)
        cins = []
        for cF, cS in zip(candF, candS):
            D, _, tg = walk_dips_of(cF[2], cS[2])
            if ip not in tg:
                raise Bad("credit input %s not in its launch's derivation" % ip)
            cins.append((D[tg[ip]], cF[1], cS[1]))
        mF, mS = min(c[1] for c in cins), min(c[2] for c in cins)
        terms.append((first_dip(cins, mF, mS), mF + arcF, mS + arcS))
    if max(t[1] for t in terms) != fF[J] or max(t[2] for t in terms) != fS[J]:
        raise Bad("credit floor is not the maximum of its credited inputs")
    return join_dip(terms, fF[J], fS[J])


def pair_gate(pF, pS, sF, sS):
    """one (S, p) pair at both corners -> (gate value, D, mode, D at the capture, D of the credit); the credit's D
    rides on its leaf inside the capture's recursion (formal A115 Q1: the tight reading), so D = D at the capture"""
    dc = credit_dip(sF, sS)
    if dc is not None:
        D0 = capture_dip(sF["cred"], sS["cred"], pF[7], pS[7], pF[5], pS[5], dc)
        D, mF, mS, mode = D0, pF[2], pS[2], "cred"
    else:
        D0 = capture_dip(sF["own"], sS["own"], pF[8], pS[8], pF[6], pS[6])
        dc, D, mF, mS, mode = 0.0, D0, pF[3], pS[3], "own"
    return min(mF, mS) - D, D, mode, D0, dc


def row_gate(rF, rS, bF, bS):
    """an A'j row's records at FAST and SLOW and its TSV margins -> (gate, binding pair, its D, mode, D0, Dc, n, maxD)"""
    if rF.get("fail") or rS.get("fail"):
        raise Bad("derivation failed: %s" % "; ".join((rF.get("fail") or []) + (rS.get("fail") or []))[:150])
    pF = {(x[0], x[1]): x for x in rF["pairs"]}
    pS = {(x[0], x[1]): x for x in rS["pairs"]}
    if set(pF) != set(pS) or not pF:
        raise Bad("pairs differ between the corners (%d FAST, %d SLOW)" % (len(pF), len(pS)))
    if min(x[2] for x in pF.values()) != bF or min(x[2] for x in pS.values()) != bS:
        raise Bad("pair margins (%d / %d) are not the row's (%s / %s)" % (
            min(x[2] for x in pF.values()), min(x[2] for x in pS.values()), bF, bS))
    best, maxD = None, 0.0
    for k in sorted(pF):
        S = k[0]
        if S not in rF["S"] or S not in rS["S"]:
            raise Bad("no walk record for launch %s" % S)
        g = pair_gate(pF[k], pS[k], rF["S"][S], rS["S"][S])
        maxD = max(maxD, g[1])
        if best is None or g[0] < best[0][0]:
            best = (g, k)
    return best[0][0], best[1], best[0][1], best[0][2], best[0][3], best[0][4], len(pF), maxD


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("so_dir")
    ap.add_argument("--out")
    a = ap.parse_args()
    js, jf = load(a.so_dir, "slow"), load(a.so_dir, "fast")
    if js is None or jf is None:
        sys.exit("signoff_joindip: %s has no aj_dip (a twin run from before A114's capture, or no twin run)" % a.so_dir)
    rows = {}
    for corner in ("slow", "fast"):
        for r in csv.DictReader(open(os.path.join(a.so_dir, corner + ".tsv")), delimiter="\t"):
            if r["key"].startswith("A'j ") and r["status"] == "gate":
                rows.setdefault(r["key"], {})[corner] = r
    iv = lambda x: None if x in (None, "", "None") else int(x)
    short = lambda n: n.split(".udut.", 1)[1] if ".udut." in n else n
    out = open(a.out or os.path.join(a.so_dir, "joindip.tsv"), "w")
    out.write("key\tdip\ta_slow\ta_fast\tb_slow\tb_fast\ta_dip\tb_dip\tverdict_a\tverdict_b\tpair\tmode\td_capture\t"
              "d_credit\tpairs\tmax_pair_dip\tnote\n")
    n_rows = n_dip = 0
    changed, closed = [], []
    for k, rc in sorted(rows.items()):
        par = k.split(" ", 1)[1]
        n_rows += 1
        a_s, a_f = iv(rc.get("slow", {}).get("a_nocrpr")), iv(rc.get("fast", {}).get("a_nocrpr"))
        b_s, b_f = iv(rc.get("slow", {}).get("b_crpr")), iv(rc.get("fast", {}).get("b_crpr"))
        try:
            if None in (b_s, b_f):
                raise Bad("no margin at one corner")
            if (a_s, a_f) != (b_s, b_f):
                raise Bad("A'j row with a CRPR credit (a != b): not handled")
            if par not in js or par not in jf:
                raise Bad("no dip record at %s" % ("SLOW" if par not in js else "FAST"))
            g, pk, D, mode, D0, Dc, npairs, maxD = row_gate(jf[par], js[par], b_f, b_s)
            gi = int(g // 1)                  # floor: a fractional dip never rounds a failing row up
            v = "FAIL" if gi < 0 else "pass"
            dip = min(b_s, b_f) - gi
            n_dip += D > 0
            out.write("%s\t%d\t%s\t%s\t%s\t%s\t%d\t%d\t%s\t%s\t%s\t%s\t%.1f\t%.1f\t%d\t%.1f\t\n" % (
                k, dip, a_s, a_f, b_s, b_f, gi, gi, v, v, "%s > %s" % (short(pk[0]), short(pk[1])), mode, D0, Dc,
                npairs, maxD))
            if min(b_s, b_f) >= 0 and gi < 0:
                changed.append("%s: %+d -> %+d (dip %d, %s)" % (k, min(b_s, b_f), gi, dip, mode))
        except Bad as ex:
            closed.append("%s: %s" % (k, ex))
            out.write("%s\t\t%s\t%s\t%s\t%s\t\t\tFAIL\tFAIL\t\t\t\t\t\t\t%s\n" % (k, a_s, a_f, b_s, b_f, str(ex)[:200]))
            if None not in (b_s, b_f) and min(b_s, b_f) >= 0:
                changed.append("%s: %+d -> FAIL closed (%s)" % (k, min(b_s, b_f), str(ex)[:80]))
    out.close()
    print("signoff_joindip %s: %d A'j row(s), %d with a dip > 0, %d failed closed; verdict changed by the dip: %d%s" % (
        a.so_dir, n_rows, n_dip, len(closed), len(changed), (" -- " + "; ".join(changed[:6])) if changed else ""))
    for c in closed[:6]:
        print("  failed closed: " + c)
    return 0


if __name__ == "__main__":
    sys.exit(main())
