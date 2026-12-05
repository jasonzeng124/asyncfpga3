#!/usr/bin/env python3
"""The sizing rule's share of flow v19's farm tasks, split by where it runs.

Reads, from origin/claude/cluster, every finished task of suite13t_s5a_v19x and suite13t_s5a_v19u_1..4:
  phases.txt            phase_prof's wall / CPU per phase ("rule" = every corner_audit process)
  auto/sizer_<it>.txt   nextpnr's in-place sizer rounds, one line per round with its wall "seconds"
Splits the rule's wall into the sizer's first round, its middle rounds, its final (clean) round, and the rest
(the flow's own rule() calls after the sizer: the repeat of the last round, trims, search).  A round's "seconds"
also holds xray_delay and size_io (6-7 % of a round on the desktop, npnr/data/v19rule/README.md), so the rounds are
counted at 0.94 of their seconds and "the rest" is the remainder; it is approximate (a few small tasks go negative).
Run from the repo: python3 npnr/data/v19rule/suite_split.py
"""
import re
import subprocess
import sys

REQS = ["suite13t_s5a_v19x"] + ["suite13t_s5a_v19u_%d" % i for i in range(1, 5)]
REF = "origin/claude/cluster"
ROUND_RULE = 0.94


def show(path):
    r = subprocess.run(["git", "show", "%s:%s" % (REF, path)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def main():
    names = subprocess.run(["git", "ls-tree", "-r", "--name-only", REF, "results/"], capture_output=True,
                           text=True).stdout.split()
    tasks = sorted({n.rsplit("/", 1)[0] for n in names if n.endswith("/phases.txt")
                    and n.split("/")[1] in REQS and re.fullmatch(r"\d+", n.split("/")[2])})
    tot = dict(W=0, C=0, R=0, RC=0, G=0, first=0.0, mid=0.0, fin=0.0, rounds=0, sizers=0)
    print("%-26s %-15s %4s %6s %6s %6s %6s %6s %6s %6s %6s" % ("task", "kernel", "seed", "wall", "rule", "rule%",
                                                              "r1", "mid", "final", "rest", "rounds"))
    for t in tasks:
        ph = {}
        for line in show(t + "/phases.txt").splitlines():
            m = re.match(r"^(\S+)\s+(\d+)\s+([\d.]+)%\s+(\d+)", line)
            if m:
                ph[m.group(1)] = (int(m.group(2)), int(m.group(4)))
        if "total" not in ph:
            continue
        res = (show(t + "/result.txt") or "? ?").split()
        first = mid = fin = 0.0
        nr = ns = 0
        for n in names:
            if n.startswith(t + "/auto/sizer_") and n.endswith(".txt"):
                ns += 1
                for line in show(n).splitlines():
                    m = re.search(r"round (\d+) .*seconds ([\d.]+)", line)
                    if not m:
                        continue
                    nr += 1
                    s = float(m.group(2))
                    if m.group(1) == "1":
                        first += s
                    elif "final" in line:
                        fin += s
                    else:
                        mid += s
        tw, tc = ph["total"]
        rw, rc = ph.get("rule", (0, 0))
        rest = rw - ROUND_RULE * (first + mid + fin)
        print("%-26s %-15s %4s %6d %6d %5.1f%% %6.0f %6.0f %6.0f %6.0f %6d" % (
            t.split("/", 1)[1], res[0], res[1], tw, rw, 100.0 * rw / tw, ROUND_RULE * first, ROUND_RULE * mid,
            ROUND_RULE * fin, rest, nr))
        for k, v in (("W", tw), ("C", tc), ("R", rw), ("RC", rc), ("first", first), ("mid", mid), ("fin", fin),
                     ("rounds", nr), ("sizers", ns)):
            tot[k] += v
        tot["G"] += sum(v[0] for k, v in ph.items() if k.startswith("gls"))
    W = tot["W"]
    if not W:
        sys.exit("no finished task")
    f = ROUND_RULE
    rest = tot["R"] - f * (tot["first"] + tot["mid"] + tot["fin"])
    print()
    print("tasks %d, sizer runs %d, rounds %d (%.1f per sizer run)" % (
        len(tasks), tot["sizers"], tot["rounds"], tot["rounds"] / max(1, tot["sizers"])))
    print("task wall %d s; rule %d s = %.1f %% of wall (CPU %.1f %%); gls-* %.1f %% of wall" % (
        W, tot["R"], 100.0 * tot["R"] / W, 100.0 * tot["RC"] / tot["C"], 100.0 * tot["G"] / W))
    for name, v in (("sizer round 1", f * tot["first"]), ("sizer middle rounds", f * tot["mid"]),
                    ("sizer final (clean) rounds", f * tot["fin"]), ("the flow's rule() calls (rest)", rest)):
        print("  %-32s %7.0f s = %4.1f %% of wall, %4.1f %% of the rule" % (name, v, 100.0 * v / W,
                                                                          100.0 * v / tot["R"]))


if __name__ == "__main__":
    main()
