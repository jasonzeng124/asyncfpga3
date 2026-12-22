#!/usr/bin/env python3
"""analyze.py -- per delay line of every shipped route collect.py gathered: the rule that binds its final size, a bound
on what rule A'm adds over the other rules, its place on the event graph's critical cycle, the if_loop_3 lap test, and
(for the memory kernels' missing fast fall) whether the cycle crosses it on both edges.
Reads WD/routes.tsv, WD/raw/<set>/<kernel>_s<seed>/{lines_0.20.txt,lines_0.31.txt,cyc.txt}, WD/keep/divmux.tsv.

Binding rule.  The sizer audits the shipped route at two corners (the farm's lines_<it>_0.20.txt / _0.31.txt; columns
macro size proposed D_ps D_new_ps c_rm_ps constraints why).  The binding corner is the one whose 'proposed' is larger
(tie: fewer ps left, then 0.31); its 'why' ("bound by RULE PARENT (N ps left)", "floor 1", "on no measured
constraint: kept", ...) names the rule.

What A'm adds (a BOUND: the farm records only the binding rule, not every rule's size).  For an A'm-bound line the
other rules need at least lb = the other corner's 'proposed' when A'm does not bind there, else 1 (the floor).  So A'm
adds at most proposed - lb elements ('am_adds_el_ub'); on the critical cycle that is at most cyc_chain_ps *
(proposed - lb) / size ps ('am_adds_cyc_ps_ub').  rerun_ca.sh measures the true figure (CA_MUX_PEERS=0) on 5 routes.

The if_loop_3 lap ('am_lap').  The binding A'm row of if_loop_3's mux3 enters the divider's output link n30 through
n30's own acknowledge (z_ack -> uhold -> the divider's enable chain -> its datapath -> n30's latch).  Only bdc/compute.py's
dividers have a datapath gated by their output's acknowledge, and the walk stops at any other storage node, so the lap
needs a divider whose result reaches the mux's DATA input through br only (divmux.tsv: MUX_DATA) -- the structural
test -- and it costs about the divider's whole line -- the magnitude test, D >= 10000 ps (no A'm-bound line that is not
a lap exceeds 5.5 ns on any route here).  YES = both; struct = structure only; no = neither; '' = not A'm-bound.

Critical cycle: cyc_<it>.txt (per stage: chain ps (elements crossed), inter-wire, other).  A line belongs to the stage
whose name is the macro's suffix (BD_SZ_BRIDGE_I_UDUT_X -> ux...), exactly or as a prefix up to '_' (longest stage
wins); a stage with several lines splits its chain ps by line size ('shared').  edges_crossed = elements crossed / size
(2 = both edges: a memory kernel's link with no fast fall, bdc/emit.py BDC_LINK_FASTFALL = not has_memory).

ESTIMATES (label them so): P_lapfix_est = P - sum over lap lines on the cycle of cyc_chain_ps * (size - lb) / size, the
critical cycle's own length with each lap line at its non-A'm lower bound; the next cycle is not modelled, so the true
period can be higher (if_loop_3 s1: the control ring, 37441 ps by the event graph's whatif, vtrace REPORT section 3).
usage: analyze.py WD   -> WD/keep/am_lines.tsv, WD/keep/am_routes.tsv, WD/keep/am_kernels.tsv"""
import os, re, sys, collections, math

WD = sys.argv[1]
PFX = "BD_SZ_BRIDGE_I_UDUT_"
WHY = re.compile(r"^bound by (\S+) (\S+)(?: #\d+)? \((-?\d+) ps left\)")
LAP_PS = 10000
MEMRX = re.compile(r"MEM_CONTROLLER|ULOAD|USTORE|_UMEM")


def kind(m):
    """link (a bd_link / pipe / fork-out / merge-out line, BDC_LINK_FASTFALL's RFAST), mux (bd_mux's output line,
    FASTFALL under the same switch), mem (a memory port's line), compute (an operator's line), other"""
    s = m[len(PFX):] if m.startswith(PFX) else m
    if re.search(r"MEM_CONTROLLER|ULOAD|USTORE|_UMEM", s):
        return "mem"
    if re.match(r"UMUX\d+$", s):
        return "mux"
    if re.search(r"(^ULINK_|_OLINK|_RLINK|_FOLINK|_SDELAY|_UACK)", s):
        return "link"
    if re.match(r"U[A-Z_]+\d+$", s):
        return "compute"
    return "other"


def read_lines(path):
    out = {}
    if not os.path.exists(path):
        return out
    for ln in open(path).read().splitlines()[1:]:
        f = ln.split("\t")
        if len(f) < 8:
            continue
        why = f[7]
        m = WHY.match(why)
        if m:
            rule, parent, left = m.group(1), m.group(2), int(m.group(3))
        elif why.startswith("floor"):
            rule, parent, left = "floor", "-", None
        elif why.startswith("on no measured constraint"):
            rule, parent, left = "none", "-", None
        elif why.startswith("trim"):
            rule, parent, left = "trimkept", "-", None
        else:
            rule, parent, left = (why.split(":")[0].split(" ")[0] or "-"), "-", None
        out[f[0]] = dict(size=int(f[1]), proposed=int(f[2]), D=int(f[3]), cons=int(f[6]), rule=rule,
                         parent=parent, left=left, why=why)
    return out


def read_cyc(path):
    P, stages = None, []
    if not os.path.exists(path):
        return P, stages
    for ln in open(path):
        m = re.match(r"== (\S+) P=(\d+)", ln)
        if m:
            P = int(m.group(2))
            continue
        m = re.match(r"\s+(\S+)\s+chain\s+(\d+)\s+\(\s*(\d+) el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)", ln)
        if m:
            stages.append((m.group(1), int(m.group(2)), int(m.group(3)), int(m.group(4)), int(m.group(5))))
    return P, stages


def stage_of(macro, stages):
    suf = macro[len(PFX):].lower() if macro.startswith(PFX) else macro.lower()
    best = None
    for st in stages:
        n = st[0].lower()
        if suf == n or suf.startswith(n + "_"):
            if best is None or len(n) > len(best[0]):
                best = st
    return best


def main():
    rows = [l.split("\t") for l in open(os.path.join(WD, "routes.tsv")).read().splitlines()]
    routes = [dict(zip(rows[0], r)) for r in rows[1:]]
    shape_k = collections.defaultdict(set)          # kernel -> muxes fed by a divider through br only
    p = os.path.join(WD, "keep", "divmux.tsv")
    if os.path.exists(p):
        for ln in open(p):
            f = ln.rstrip("\n").split("\t")
            if len(f) >= 5 and f[3] == "MUX_DATA":
                for c in f[4].split(","):
                    m = re.match(r"mux:(\w+)\(data\)", c)
                    if m:
                        shape_k[f[0].rstrip("/").split("/")[-1]].add("u" + m.group(1))
    L, R = [], []
    for r in routes:
        if not r["files"]:
            continue
        d = os.path.join(WD, "raw", r["set"], "%s_s%s" % (r["kernel"], r["seed"]))
        c20 = read_lines(os.path.join(d, "lines_0.20.txt"))
        c31 = read_lines(os.path.join(d, "lines_0.31.txt"))
        P, stages = read_cyc(os.path.join(d, "cyc.txt"))
        mem = any(MEMRX.search(m) for m in set(c20) | set(c31))
        per_stage = collections.defaultdict(list)
        for m in set(c20) | set(c31):
            st = stage_of(m, stages)
            if st:
                per_stage[st[0]].append(m)
        acc = collections.Counter()
        for m in sorted(set(c20) | set(c31)):
            a, b = c20.get(m), c31.get(m)
            if a and b:
                if a["proposed"] != b["proposed"]:
                    bc = "0.20" if a["proposed"] > b["proposed"] else "0.31"
                else:
                    la = a["left"] if a["left"] is not None else 10 ** 9
                    lb_ = b["left"] if b["left"] is not None else 10 ** 9
                    bc = "0.20" if la < lb_ else "0.31"
            else:
                bc = "0.20" if a else "0.31"
            x = a if bc == "0.20" else b
            o = b if bc == "0.20" else a
            size = x["size"]
            st = stage_of(m, stages)
            on = st is not None and st[1] > 0
            if on:
                tot = sum((c31.get(q) or c20.get(q))["size"] for q in per_stage[st[0]]) or 1
                frac = size / tot
                ch_ps, ch_el = st[1] * frac, st[2] * frac
            else:
                ch_ps = ch_el = 0
            edges = (ch_el / size) if (on and size) else 0
            lap, lb, add_el, add_ps = "", "", "", ""
            if x["rule"] == "A'm":
                lb = o["proposed"] if (o and o["rule"] != "A'm") else 1
                lb = max(1, min(lb, x["proposed"]))
                add_el = x["proposed"] - lb
                add_ps = ch_ps * add_el / size if (on and size) else 0
                pmux = x["parent"].split(".")[-1]
                struct = pmux in shape_k.get(r["kernel"], set()) and m == PFX + pmux.upper()
                lap = "YES" if (struct and x["D"] >= LAP_PS) else ("struct" if struct else "no")
                acc["am_n"] += 1
                acc["am_el_ub"] += add_el
                if on:
                    acc["am_cyc_n"] += 1
                    acc["am_cyc_ps"] += ch_ps
                    acc["am_cyc_add_ub"] += add_ps
                if lap == "YES":
                    acc["lap_n"] += 1
                    if on:
                        acc["lap_cyc_ps"] += ch_ps
                        acc["lap_cyc_save"] += add_ps
            kd = kind(m)
            if on:
                acc["cyc_chain"] += ch_ps
                if edges >= 1.5:
                    acc["both_n"] += 1
                    acc["both_ps"] += ch_ps
                    if kd in ("link", "mux"):
                        acc["both_lm_n"] += 1
                        acc["both_lm_ps"] += ch_ps
            if x["rule"] == "A'm":
                acc["am_D_sum"] += x["D"]
                acc["am_D_max"] = max(acc["am_D_max"], x["D"])
            L.append([r["set"], r["kernel"], r["seed"], r["form"], r["route"], m[len(PFX):] if m.startswith(PFX) else m,
                      size, x["proposed"], b["D"] if b else "", a["D"] if a else "", bc, x["rule"], x["parent"],
                      "" if x["left"] is None else x["left"], o["rule"] if o else "", o["proposed"] if o else "",
                      lb, add_el, "Y" if on else "", st[0] if on else "", round(ch_ps) if on else "",
                      round(ch_el) if on else "", ("%.2f" % edges) if on else "",
                      "shared" if on and len(per_stage[st[0]]) > 1 else "", round(add_ps) if on and add_ps != "" else "",
                      lap, "mem" if mem else "", P or "", kd])
        Pv = P or 0
        R.append([r["set"], r["kernel"], r["seed"], r["form"], r["route"], r["edge"], P or "", len(set(c20) | set(c31)),
                  "mem" if mem else "", acc["am_n"], acc["am_el_ub"], acc["am_cyc_n"], round(acc["am_cyc_ps"]),
                  round(acc["am_cyc_add_ub"]), ("%.4f" % (acc["am_cyc_add_ub"] / Pv)) if Pv else "",
                  acc["lap_n"], round(acc["lap_cyc_ps"]), (Pv - round(acc["lap_cyc_save"])) if Pv and acc["lap_n"] else "",
                  round(acc["cyc_chain"]), acc["both_n"], round(acc["both_ps"]),
                  ("%.4f" % (acc["both_ps"] / Pv)) if Pv else "", acc["both_lm_n"], round(acc["both_lm_ps"]),
                  ("%.4f" % (acc["both_lm_ps"] / Pv)) if Pv else "", acc["am_D_sum"], acc["am_D_max"],
                  "cycle" if Pv else "NO-CYCLE (event graph not recorded)", r["sdf_check"]])
    H_L = ["set", "kernel", "seed", "form", "route", "line", "size", "proposed_bind", "D_ps_0.31", "D_ps_0.20",
           "bind_corner", "bind_rule", "bind_parent", "ps_left", "rule_other_corner", "proposed_other",
           "noAm_size_lb", "am_adds_el_ub", "on_cycle", "cyc_stage", "cyc_chain_ps", "cyc_el", "edges_crossed",
           "stage_shared", "am_adds_cyc_ps_ub", "am_lap", "memory_kernel", "P_ps", "line_kind"]
    H_R = ["set", "kernel", "seed", "form", "route", "edge_rung", "P_ps", "lines", "memory_kernel", "am_bound",
           "am_adds_el_ub", "am_on_cycle", "am_cycle_chain_ps", "am_adds_cyc_ps_ub", "am_adds_cyc_share_ub", "lap_lines",
           "lap_cycle_chain_ps", "P_lapfix_ESTIMATE", "cycle_chain_ps", "both_edge_lines_on_cycle",
           "both_edge_cycle_ps", "both_edge_share_of_P", "both_edge_linkmux_lines", "both_edge_linkmux_ps",
           "both_edge_linkmux_share", "am_D_sum_ps", "am_D_max_ps", "cycle", "sdf_check"]
    with open(os.path.join(WD, "keep", "am_lines.tsv"), "w") as f:
        f.write("\t".join(H_L) + "\n")
        for x in L:
            f.write("\t".join(str(v) for v in x) + "\n")
    with open(os.path.join(WD, "keep", "am_routes.tsv"), "w") as f:
        f.write("\t".join(H_R) + "\n")
        for x in R:
            f.write("\t".join(str(v) for v in x) + "\n")
    # per kernel (per set; the x2 proxies kept apart): means over seeds
    K = collections.OrderedDict()
    for x in R:
        K.setdefault((x[0], x[1]), []).append(dict(zip(H_R, x)))
    with open(os.path.join(WD, "keep", "am_kernels.tsv"), "w") as f:
        f.write("\t".join(["set", "kernel", "seeds", "forms", "memory_kernel", "P_mean", "am_bound_mean",
                           "am_on_cycle_mean", "am_adds_cyc_ps_ub_mean", "am_adds_cyc_share_ub_mean", "lap_lines",
                           "lap_cycle_ps_mean", "P_lapfix_ESTIMATE_mean", "both_edge_cycle_ps_mean",
                           "both_edge_share_mean", "both_edge_linkmux_ps_mean", "both_edge_linkmux_share_mean",
                           "am_D_sum_mean", "am_D_max", "seeds_with_cycle"]) + "\n")
        for (s, k), xs in K.items():
            n = len(xs)
            cy = [v for v in xs if v["P_ps"] not in ("", "0")]
            mean = lambda key: (sum(float(v[key] or 0) for v in cy) / len(cy)) if cy else 0.0
            amean = lambda key: sum(float(v[key] or 0) for v in xs) / n
            pl = [float(v["P_lapfix_ESTIMATE"]) for v in xs if v["P_lapfix_ESTIMATE"] != ""]
            f.write("\t".join(str(v) for v in [
                s, k, n, ",".join(sorted({v["form"] for v in xs})), xs[0]["memory_kernel"], round(mean("P_ps")),
                "%.1f" % amean("am_bound"), "%.1f" % mean("am_on_cycle"), round(mean("am_adds_cyc_ps_ub")),
                "%.4f" % mean("am_adds_cyc_share_ub"), sum(int(v["lap_lines"]) for v in xs),
                round(mean("lap_cycle_chain_ps")), round(sum(pl) / len(pl)) if pl else "",
                round(mean("both_edge_cycle_ps")), "%.4f" % mean("both_edge_share_of_P"),
                round(mean("both_edge_linkmux_ps")), "%.4f" % mean("both_edge_linkmux_share"),
                round(amean("am_D_sum_ps")), max(int(v["am_D_max_ps"]) for v in xs), len(cy)]) + "\n")


main()
