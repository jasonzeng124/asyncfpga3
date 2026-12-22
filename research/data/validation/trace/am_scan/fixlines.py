#!/usr/bin/env python3
"""fixlines.py -- per kernel, the delay lines each of the two validation findings' compiler fixes would touch, so that only
those kernels need timing (from keep/am_lines.tsv; seeds pooled; a line is listed with the seeds it appears in).
  lap   the if_loop_3 lap: an A'm-bound mux line whose binding row could enter through the divider's own acknowledge
        (am_lap YES: divider -> br -> mux data, D >= 10 ns).  A rule change that drops such a row moves these lines only.
  am_cyc  every A'm-bound line on a recorded critical cycle (any change to how A'm sizes a mux -- e.g. moving one arm's
        need onto that arm's own link -- can move these; elsewhere it moves sizes but not the recorded period).
  ff    a memory kernel's link / mux lines the critical cycle crosses on BOTH edges (no fast fall: bdc/emit.py
        BDC_LINK_FASTFALL = not has_memory).  A link fast fall changes EVERY link of every memory kernel; these are the
        ones the recorded cycle pays twice for.
usage: fixlines.py WD -> WD/keep/fix_lines.tsv"""
import csv, os, sys, collections

WD = sys.argv[1]
rows = list(csv.DictReader(open(os.path.join(WD, "keep", "am_lines.tsv")), delimiter="\t"))
acc = collections.OrderedDict()
for r in rows:
    key = (r["set"], r["kernel"])
    d = acc.setdefault(key, {"mem": r["memory_kernel"], "seeds": set(), "cyc_seeds": set(),
                             "lap": collections.defaultdict(list), "am_cyc": collections.defaultdict(list),
                             "ff": collections.defaultdict(list), "ff_ps": collections.defaultdict(float),
                             "am_ps": collections.defaultdict(float), "lap_ps": collections.defaultdict(float),
                             "linkmux": set()})
    d["seeds"].add(r["seed"])
    if r["P_ps"] not in ("", "0"):
        d["cyc_seeds"].add(r["seed"])
    if r["line_kind"] in ("link", "mux"):
        d["linkmux"].add(r["line"])
    if r["am_lap"] == "YES":
        d["lap"][r["line"]].append(r["seed"])
        d["lap_ps"][r["seed"]] += float(r["cyc_chain_ps"] or 0)
    if r["bind_rule"] == "A'm" and r["on_cycle"] == "Y":
        d["am_cyc"][r["line"]].append(r["seed"])
        d["am_ps"][r["seed"]] += float(r["am_adds_cyc_ps_ub"] or 0)
    if r["memory_kernel"] == "mem" and r["on_cycle"] == "Y" and r["line_kind"] in ("link", "mux") \
            and r["edges_crossed"] and float(r["edges_crossed"]) >= 1.5:
        d["ff"][r["line"]].append(r["seed"])
        d["ff_ps"][r["seed"]] += float(r["cyc_chain_ps"] or 0)


def fmt(dd):
    return ",".join("%s[s%s]" % (k, "".join(sorted(v))) for k, v in sorted(dd.items(), key=lambda kv: (-len(kv[1]), kv[0])))


def mean(dd, n):
    return round(sum(dd.values()) / n) if n else ""


with open(os.path.join(WD, "keep", "fix_lines.tsv"), "w") as f:
    f.write("\t".join(["set", "kernel", "memory_kernel", "seeds", "seeds_with_cycle", "lap_lines", "lap_cycle_ps_mean",
                       "am_cycle_lines", "am_adds_cycle_ps_ub_mean", "ff_both_edge_lines", "ff_both_edge_ps_mean",
                       "ff_all_link_mux_lines"]) + "\n")
    for (s, k), d in acc.items():
        nc = len(d["cyc_seeds"])
        f.write("\t".join(str(v) for v in [
            s, k, d["mem"] or "-", len(d["seeds"]), nc, fmt(d["lap"]) or "-", mean(d["lap_ps"], nc) if d["lap"] else "",
            fmt(d["am_cyc"]) or "-", mean(d["am_ps"], nc), fmt(d["ff"]) or "-", mean(d["ff_ps"], nc) if d["ff"] else "",
            len(d["linkmux"]) if d["mem"] else ""]) + "\n")
