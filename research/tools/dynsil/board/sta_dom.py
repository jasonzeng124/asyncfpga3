#!/usr/bin/env python3
"""sta_dom.py SDF ROUTED_JSON [--band B] [--cell CT=b,...] [--json OUT] [--paths N] -- research/tools/suite/dyn_sta.py's
static timing (imported, not copied: the same SDF parser, band rule and longest-path method; nextpnr's convention, no
clock-network delay) split by CLOCK DOMAIN for the two-clock board design of research/tools/dynsil/board/board_wrap.py.

A flop's domain is the BUFGCTRL its CK pin's INTERCONNECT comes from (bufg_fclk1 = K, the kernel's FCLK1; bufg_fclk0 =
H, the host's FCLK0). Prints, each as dyn_sta.py's period (clk->Q + arcs + setup of the capturing pin):
  K->K           the kernel domain's period: THE STA the board's sweep is compared with (every kernel-domain flop:
                 Dynamatic's circuit and the wrapper's call FSM / counters / argument and result registers)
  K->K kernel    launch and capture both inside Dynamatic's circuit (routed cells whose src is not dynb_top.v)
  K->K wrapper   launch and capture both in the wrapper (src dynb_top.v): what the bench itself needs
  H->H           the host domain (AXI slave), against its fixed 10 ns
  K->H, H->K     the crossings' longest flop-to-flop delay (for the record: every one of them ends on a synchronizer's
                 first stage or a held register, research/tools/dynsil/board/cdc_check.py; none is a timing constraint)
--json OUT: {"K->K": {...period, crit}, ...}."""
import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../suite"))
import dyn_sta  # noqa: E402

BUFG_DOM = {"bufg_fclk1": "K", "bufg_fclk0": "H"}


def sdf_unesc(tok):
    return re.sub(r"\\(.)", r"\1", tok)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("sdf")
    ap.add_argument("routed")
    ap.add_argument("--band", type=float, default=1.0)
    ap.add_argument("--cell", default="")
    ap.add_argument("--json", default=None)
    ap.add_argument("--paths", type=int, default=1)
    a = ap.parse_args()
    cb = {}
    for kv in filter(None, a.cell.split(",")):
        k, v = kv.split("=")
        cb[k] = float(v)
    arcs, launch, setup, ctypes = dyn_sta.parse_sdf(a.sdf, a.band, cb)
    # domains from the clock INTERCONNECTs (instance tokens kept escaped, as dyn_sta keeps them)
    dom = {}
    for ln in open(a.sdf):
        m = re.match(r"\s*\(INTERCONNECT\s+(\S+)\s+(\S+)\s", ln)
        if not m:
            continue
        si, sp = dyn_sta.split_pin(m.group(1))
        di, dp = dyn_sta.split_pin(m.group(2))
        if sp == "O" and sdf_unesc(si) in BUFG_DOM and dyn_sta.CLOCK_PINS.match(dp):
            dom[di] = BUFG_DOM[sdf_unesc(si)]
    # kernel vs wrapper: the routed JSON's src attribute
    d = json.load(open(a.routed))
    (_, m), = d["modules"].items()
    part = {}
    for cn, c in m["cells"].items():
        src = c.get("attributes", {}).get("src", "")
        part[cn] = "wrapper" if "dynb_top.v" in src.split("|")[0] else "kernel"
    insts = set(i for i, _ in launch) | set(i for i, _ in setup)
    nodom = [i for i in insts if i not in dom]
    res = {}

    def run(tag, lsel, csel):
        L = {n: v for n, v in launch.items() if lsel(n[0])}
        S = {n: v for n, v in setup.items() if csel(n[0])}
        period, path, unsorted, n_cap = dyn_sta.sta(arcs, L, S)
        res[tag] = {"period_ps": period, "n_launch": len(L), "n_capture": n_cap, "n_unsorted": unsorted,
                    "crit": [[i, p, w, k] for (i, p), w, k in path]}
        start = path[0][0][0] if path else "-"
        end = path[-1][0][0] if path else "-"
        print("%-13s period_ps %8.1f  launch %4d  capture %4d  from %s  to %s" % (
            tag, period if period is not None else float("nan"), len(L), n_cap, sdf_unesc(start)[-48:],
            sdf_unesc(end)[-48:]))
        return path

    def isd(x):
        return lambda i: dom.get(i) == x

    def kp(p):
        return lambda i: dom.get(i) == "K" and part.get(sdf_unesc(i), "?") == p
    print("band %.4f cells %s; flops with a clock domain: K %d, H %d; launch/capture instances without one: %d" % (
        a.band, a.cell or "-", sum(1 for v in dom.values() if v == "K"), sum(1 for v in dom.values() if v == "H"),
        len(nodom)))
    pk = run("K->K", isd("K"), isd("K"))
    run("K->K kernel", kp("kernel"), kp("kernel"))
    run("K->K wrapper", kp("wrapper"), kp("wrapper"))
    run("H->H", isd("H"), isd("H"))
    run("K->H", isd("K"), isd("H"))
    run("H->K", isd("H"), isd("K"))
    if a.paths and pk:
        tot = 0.0
        print("critical path K->K:")
        for (inst, pin), w, k in pk:
            tot += w
            print("  %8.1f %8.1f  %-6s %s/%s  [%s, %s]" % (w, tot, k, sdf_unesc(inst)[-70:], pin, ctypes.get(inst, "?"),
                                                         part.get(sdf_unesc(inst), "?")))
    if a.json:
        json.dump(res, open(a.json, "w"), indent=1)
    return 0 if not nodom else 1


if __name__ == "__main__":
    sys.exit(main())
