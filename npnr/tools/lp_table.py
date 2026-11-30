#!/usr/bin/env python3
"""lp_table.py [ARM ...] -- the local full-flow A/B (npnr/tools/lp.sh outputs, ~/dev2/proj/afpga-npnr/runs/lp/ARM/K_1)
against flow v14's own seed-1 result lines (as npnr/tools/ab_table.py reads them from origin/claude/cluster).  One row
per (arm, kernel) with a result: status, draws, P and its ratio to v14's, P_untrimmed, P_meas and its ratio, call
latency where there is no period, rule, iterations, LUTs.  Run from the repo after `git fetch origin claude/cluster`."""
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ab_table  # noqa: E402

LP = os.path.expanduser("~/dev2/proj/afpga-npnr/runs/lp")


def v14_lines():
    out = {}
    d = "npnr/data/specs/v14s1"
    import re
    for f in sorted(os.listdir(d)):
        if not f.endswith(".spec"):
            continue
        head = open(os.path.join(d, f)).readline()
        k = re.match(r"(.*)_s1\.spec$", f).group(1)
        m = re.search(r"farm results (\S+)/(\d+)\)", head)
        if m:
            res = ab_table.git("show", "%s:results/%s/%s/result.txt" % (ab_table.REF, m.group(1), m.group(2))).strip()
            out[k] = res.splitlines()[-1] if res else ""
    return out


def num(line, key):
    v = ab_table.field(line, key)
    return int(v) if v and v.isdigit() else None


def main():
    ref = v14_lines()
    seeds = ab_table.v14_seeds()
    arms = sys.argv[1:] or sorted(os.listdir(LP))
    for arm in arms:
        d = os.path.join(LP, arm)
        if not os.path.isdir(d):
            continue
        logs = []
        for kd in sorted(os.listdir(d)):
            f = os.path.join(d, kd, "out", "result.txt")
            if not os.path.isfile(f):
                continue
            line = open(f).read().strip().splitlines()[-1]
            k = kd.rsplit("_", 1)[0]
            v = ref.get(k, "")
            p, pv = num(line, "P"), num(v, "P")
            pm, pmv = num(line, "P_meas"), num(v, "P_meas")
            la, lav = num(line, "lat_call_sum_ns"), num(v, "lat_call_sum_ns")
            r = "%.3f" % (p / pv) if p and pv else "-"
            sp = seeds.get(k, {})
            mean = sum(sp.values()) / len(sp) if sp else None
            if p and mean:
                r += " (v14 mean of %d seeds %.0f: %.3f)" % (len(sp), mean, p / mean)
            rm = "%.3f" % (pm / pmv) if pm and pmv else "-"
            rl = "%.3f" % (la / lav) if la and lav else "-"
            print("%-10s %-16s %-5s draws %-4s P %6s / v14 %6s = %s  untrimmed %6s  meas %6s (%s)  lat %s  rule %s it %s "
                  "luts %s (v14 %s)" % (arm, k, ab_table.field(line, "status"), ab_table.field(line, "draws"), p, pv, r,
                                        ab_table.field(line, "P_untrimmed"), pm, rm, rl, ab_table.field(line, "rule"),
                                        ab_table.field(line, "it"), ab_table.field(line, "luts"),
                                        ab_table.field(v, "luts")))
            if p and pv:
                logs.append(math.log(p / pv))
            elif la and lav:
                logs.append(math.log(la / lav))
        if logs:
            g = math.exp(sum(logs) / len(logs))
            print("%-10s geomean over %d kernels: %.3f (%+.1f %%)" % (arm, len(logs), g, 100 * (g - 1)))


if __name__ == "__main__":
    main()
