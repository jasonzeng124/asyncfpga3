#!/usr/bin/env python3
"""sta_vs_seen.py XRAY_SDF FFMON_NAMES FFMON_LOG [FFMON_LOG...] [--band B --cell CT=b,...] [--top N]
-- per capture pin, dyn_sta.py's STATIC requirement (latest arrival + setup, research/tools/suite/dyn_sta.py's own
parse and arrival rules, imported unchanged) against the DYNAMIC one gen_ffmon.py's monitor saw in the routed GLS
(latest change of the pin after its flop's CK rise, + that flop's setup), maximised over the given runs.

The static number is what STA charges the pin whatever the data; the dynamic one is the longest path the runs' data
actually sensitized into it. A pin whose static requirement is far above anything seen is one whose worst path the
data never exercised (or a false path). Diagnosis only. Pins of flops fed from the PS7 (the host's quasi-static
wires: the argument registers and the first synchronizer stages) are listed apart: their "settle" is the host's own
timing, not a path."""
import argparse
import collections
import os
import re


def unesc(x):
    """an SDF instance name -> the routed JSON's (one level of backslash escapes removed)"""
    return re.sub(r"\\(.)", r"\1", x)
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../suite"))
import dyn_sta  # noqa: E402

HOSTFED = re.compile(r"^(arg\d+|go_s|ld_s|rs)(\[0\])?(\[\d+\])?$")


def arrivals(arcs, launch):
    succ = collections.defaultdict(list)
    indeg = collections.Counter()
    nodes = set(launch)
    for s, d, w, k in arcs:
        succ[s].append((d, w))
        indeg[d] += 1
        nodes.add(s)
        nodes.add(d)
    arr = {}
    q = collections.deque(n for n in nodes if indeg[n] == 0)
    for n in q:
        arr[n] = launch.get(n)
    while q:
        u = q.popleft()
        au = arr.get(u)
        for v, w in succ[u]:
            if au is not None and (arr.get(v) is None or au + w > arr[v]):
                arr[v] = au + w
            indeg[v] -= 1
            if indeg[v] == 0:
                if v in launch and (arr.get(v) is None or launch[v] > arr[v]):
                    arr[v] = launch[v]
                q.append(v)
    return arr


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sdf")
    ap.add_argument("names")
    ap.add_argument("logs", nargs="+")
    ap.add_argument("--band", type=float, default=0.2305)
    ap.add_argument("--cell", default="CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30")
    ap.add_argument("--top", type=int, default=25)
    a = ap.parse_args()
    cb = {k: float(v) for k, v in (kv.split("=") for kv in filter(None, a.cell.split(",")))}
    arcs, launch, setup, ctypes = dyn_sta.parse_sdf(a.sdf, a.band, cb)
    arr = arrivals(arcs, launch)
    nq = collections.Counter()
    seenq = False
    for lg in a.logs:
        for mm in re.finditer(r"^FFMONQ (c_\d+) (\d+)$", open(lg).read(), re.M):
            nq[mm.group(1)] += int(mm.group(2))
            seenq = True
    static = {}
    for (inst, pin), su in setup.items():
        if arr.get((inst, pin)) is not None:
            static[(unesc(inst), pin)] = arr[(inst, pin)] + su
    names = {}
    for line in open(a.names):
        c, bel, cn, q = line.rstrip("\n").split("\t")
        names[c] = (cn, q)
    seen = {}
    for lg in a.logs:
        for mm in re.finditer(r"^FFMON (c_\d+) (\w+) (\d+) (\d+)$", open(lg).read(), re.M):
            c, pin, mx, tsu = mm.group(1), mm.group(2), int(mm.group(3)), int(mm.group(4))
            key = (names[c][0], pin)
            v = mx + tsu if mx > 0 else 0
            seen[key] = max(seen.get(key, 0), v)
    qof = {cn: q for cn, q in names.values()}
    # static arrivals again, launching only from flops whose Q toggled during a call in these runs (FFMONQ): the
    # paths a run COULD exercise; a flop that never toggles while the kernel runs starts no event
    active = {names[c][0] for c, n in nq.items() if n > 0}
    launch_act = {k: v for k, v in launch.items() if unesc(k[0]) in active}
    arr_act = arrivals(arcs, launch_act)
    static_act = {}
    for (inst, pin), su in setup.items():
        if arr_act.get((inst, pin)) is not None:
            static_act[(unesc(inst), pin)] = arr_act[(inst, pin)] + su
    rows = []
    for key, s in static.items():
        if key[0] not in qof:
            continue
        rows.append((s, seen.get(key, 0), key[0], key[1], qof[key[0]], static_act.get(key, 0)))
    rows.sort(reverse=True)
    kern = [r for r in rows if not HOSTFED.match(r[4])]
    if seenq:
        print("flops whose Q toggled during a call: %d of %d; static max launching only from them: %.1f ps" % (
            len(active), len(names), max(r[5] for r in kern)))
        lng2 = [r for r in kern if r[5] > 0.5 * kern[0][0] and r[1] > 0]
        d2 = sorted(r[5] - r[1] for r in lng2)
        print("agreement (active launches): %d pins with static_active > %.0f ps; static_active - seen: min %.1f, "
              "median %.1f, max %.1f ps; the closest:" % (len(lng2), 0.5 * kern[0][0], d2[0], d2[len(d2) // 2], d2[-1]))
        for r in sorted(lng2, key=lambda r: r[5] - r[1])[:a.top]:
            print("  %8.1f %8.1f  %-36s %-3s %s" % (r[5], r[1], r[2][-36:], r[3], r[4]))
        print("top %d by static_active (static_active / seen):" % a.top)
        for r in sorted(kern, key=lambda r: -r[5])[:a.top]:
            print("  %8.1f %8.1f  %-36s %-3s %s" % (r[5], r[1], r[2][-36:], r[3], r[4]))
    host = [r for r in rows if HOSTFED.match(r[4])]
    print("capture pins with a static requirement: %d (%d on flops fed from the PS7, listed apart)" % (len(rows), len(host)))
    print("static max %.1f ps; seen max (all non-host pins) %.1f ps" % (kern[0][0], max(r[1] for r in kern)))
    for thr in (7000, 7500, 8000, 9000, 10000):
        print("  pins with static requirement > %d ps: %d; seen > %d ps: %d" % (
            thr, sum(r[0] > thr for r in kern), thr, sum(r[1] > thr for r in kern)))
    print("top %d by static requirement (static / seen, ps; flop; pin; its Q net):" % a.top)
    for s, v, cn, pin, q, _ in kern[:a.top]:
        print("  %8.1f %8.1f  %-36s %-3s %s" % (s, v, cn[-36:], pin, q))
    print("top %d by seen requirement:" % a.top)
    for s, v, cn, pin, q, _ in sorted(kern, key=lambda r: -r[1])[:a.top]:
        print("  %8.1f %8.1f  %-36s %-3s %s" % (s, v, cn[-36:], pin, q))
    # the check that the GLS and dyn_sta.py time a SENSITIZED path alike: pins whose seen requirement comes closest
    # to (or exceeds) the static one, among pins with a long static requirement
    lng = [r for r in kern if r[0] > 0.5 * kern[0][0] and r[1] > 0]
    print("agreement: %d pins with static > %.0f ps and something seen; static - seen: min %.1f, median %.1f ps; "
          "the %d closest:" % (len(lng), 0.5 * kern[0][0], min(r[0] - r[1] for r in lng),
                               sorted(r[0] - r[1] for r in lng)[len(lng) // 2], min(a.top, len(lng))))
    for s_, v, cn, pin, q, _ in sorted(lng, key=lambda r: r[0] - r[1])[:a.top]:
        print("  %8.1f %8.1f  %-36s %-3s %s" % (s_, v, cn[-36:], pin, q))
    print("host-fed pins (seen = the host's quasi-static timing, not a path):")
    for s, v, cn, pin, q, _ in host[:8]:
        print("  %8.1f %8.1f  %-36s %-3s %s" % (s, v, cn[-36:], pin, q))


if __name__ == "__main__":
    main()
