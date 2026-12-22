#!/usr/bin/env python3
"""T269 ecount part B: b_sum.tsv + b_rows.tsv -> markdown tables for README.md (per route and totals)."""
import csv, sys
S = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))
R = list(csv.DictReader(open(sys.argv[2]), delimiter="\t"))
G = ["1/1", "0.9/1.1", "0.772/1.155", "0.95/1.05", "1/1.1"]
C = ["fastmin", "meas", "slowmax"]
routes = []
for s in S:
    if s["route"] not in routes:
        routes.append(s["route"])
print("Per route: negative kernel E rows / distinct mux-steer instances, at each corner (FAST_MIN | meas | SLOW_MAX).\n")
print("| route | E rows | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |")
print("|---|---|---|---|---|---|---|")
tot = {(c, g): 0 for c in C for g in G}
for r in routes:
    ss = {s["corner"]: s for s in S if s["route"] == r}
    if any(c not in ss or "neg_1/1" not in ss[c] or ss[c]["neg_1/1"] is None for c in C):
        print("| %s | incomplete | | | | | |" % r)
        continue
    cells = []
    for g in G:
        cells.append(" \\| ".join(ss[c]["neg_" + g] for c in C))
        for c in C:
            if not ss[c]["neg_" + g].startswith("0/"):
                tot[(c, g)] += 1
    print("| %s | %s | %s |" % (r, ss["fastmin"]["n_E_rows_kernel"], " | ".join(cells)))
n = len([r for r in routes if all(c in {s["corner"] for s in S if s["route"] == r} for c in C)])
print("\nRoutes (of %d measured) with >= 1 negative kernel E row:\n" % n)
print("| corner | raw 1.0/1.0 | 0.90/1.10 | **0.772/1.155** | 0.95/1.05 | 1.0/1.10 |")
print("|---|---|---|---|---|---|")
for c in C:
    print("| %s | %s |" % (c, " | ".join(str(tot[(c, g)]) for g in G)))
print("\nWorst row per route and corner under 0.772/1.155 (t in ps; m = guarded margin; flow lines = the line E-bound at "
      "that request pin in the shipped lines files, band:ps_left(size->proposed)):\n")
print("| route | corner | request pin | t_req | t_sel | t_c | S/R | raw | 0.90/1.10 | 0.772/1.155 | 0.95/1.05 | 1.0/1.10 | flow lines |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
for s in S:
    if not s.get("worst_772_1155_site"):
        continue
    print("| %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
        s["route"], s["corner"], s["worst_772_1155_site"].replace("bridge_i.udut.", "").replace("$", "\\$"),
        s["worst_t_req"], s["worst_t_sel"], s["worst_t_c"], s["worst_ratio"], s["worst_m_1/1"], s["worst_m_0.9/1.1"],
        s["worst_m_0.772/1.155"], s["worst_m_0.95/1.05"], s["worst_m_1/1.1"], s["worst_E_bound_in_flow_lines"]))
kr = [r for r in R if r["kernel_row"] == "1" and r["ratio_S/R"] != "inf"]
print("\nLargest S/R (least headroom) per route over the three corners:\n")
print("| route | corner | request pin | t_req | t_sel | S/R | raw | 0.90/1.10 | 0.95/1.05 | 1.0/1.10 | flow lines |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
best = None
for r in routes:
    rr = [x for x in kr if x["route"] == r]
    if not rr:
        continue
    w = max(rr, key=lambda x: float(x["ratio_S/R"]))
    if best is None or float(w["ratio_S/R"]) > float(best["ratio_S/R"]):
        best = w
    print("| %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
        r, w["corner"], w["req_pin"].replace("bridge_i.udut.", "").replace("$", "\\$"), w["t_req"], w["t_sel"],
        w["ratio_S/R"], w["m_1/1"], w["m_0.9/1.1"], w["m_0.95/1.05"], w["m_1/1.1"], w["E_bound_in_flow_lines"]))
if best:
    q = float(best["ratio_S/R"])
    print("\nOverall largest S/R: %.4f (%s, %s, %s). With no guard the row fails when the select leg runs %.1f %% slower "
          "than the request leg relative to their modelled delays (1/ratio = %.3f), e.g. request x %.3f with select x 1.0, "
          "or a symmetric split request x %.3f / select x %.3f." % (
              q, best["route"], best["corner"], best["req_pin"], (1 / q - 1) * 100, 1 / q, q,
              2 * q / (1 + q), 2 / (1 + q)))
