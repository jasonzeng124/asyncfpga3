#!/usr/bin/env python3
"""area.py ROUTED_JSON... [--side ours|dyn] [--label L] -- the AREA columns of the static table (owner 22:47 UTC item 2:
"LUTs, FFs, carry, DSP48, RAMB18, slices, from the routed design, with delay-line LUTs counted separately on ours"),
from nextpnr's routed JSON (--write; build38.sh's route/dynsil_top_routed.json or gls/san_routed.json on Dynamatic's
side, the bench route's *_routed.json on ours).  One TSV row per file on stdout:

  whole design: lut (SLICE_LUTX cells = LUT bels used), lut6 / lut5 (by bel), ff (SLICE_FFX, latches included),
    latch (X_ORIG_TYPE LDCE / LDPE), carry4, dsp, ramb18, f7f8 (SELMUX2_1), slices (distinct SLICE sites placed),
    dline_lut (ours: LUTs of delay lines, cell names with '.chain.g[' -- bd_delay's chain; 0 on Dynamatic);
    lut_thru (LUT bels the nextpnr packer filled with a pass-through or constant LUT, names '<net>$LUT$<n>'; they
    are INCLUDED in lut; lut - lut_thru = yosys's LUT1..LUT6 + INV cells (whole-design cross-check, share_test_2 s3
    seed 3, 6e5d route: 1379 - 363 = 1016 = 978 LUT + 38 INV in synth.log's stat; FF 687 = 642 FDRE + 45 FDSE;
    CARRY4 58, DSP 9, RAMB18 2, F7/F8 128 = 102 + 26 all equal);
  kernel only (k_*): the same counts over the cells attributed to the KERNEL, plus k_slices (sites holding a kernel
    cell) and unattr (cells left unattributed).
ATTRIBUTION (heuristic, stated in every row): seeds by name and yosys 'src' file --
  ours: kernel = names under 'bridge_i.udut.' or src in bd_*.v / *_kernel*.v; harness = src *_bench_gen.v (the bench)
    or PS7 / BUFG / IO cells;
  Dynamatic: harness = src dynsil_top.v (wrap38's FSM, PS7, BUFG) except RAMB18E1 (the kernel's arrays, as bd_mem is on
    ours); kernel = any other Verilog source (Dynamatic's components: handshake_*.v, muli.v, mem_controller*.v, ...);
  then cells with no usable src (abc's LUTs, techmap files lut_map.v / arith_map.v / ff_map.v) take the majority label
  of the cells they share nets with, repeated until nothing changes; constants and the rest stay 'unattr'.
Cross-check before quoting kernel-only numbers: a kernel-only yosys `stat` (synthesis counts) must agree within the
unattributed count."""
import argparse
import collections
import json
import re
import sys

TECHMAP = {"lut_map.v", "arith_map.v", "ff_map.v", "cells_map.v", "-"}
TYPES = [("lut", "SLICE_LUTX"), ("ff", "SLICE_FFX"), ("carry4", "CARRY4"), ("dsp", "DSP48E1_DSP48E1"),
         ("ramb18", "RAMB18E1_RAMB18E1"), ("f7f8", "SELMUX2_1")]


def srcfile(c):
    s = c.get("attributes", {}).get("src", "")
    return s.split("|")[0].split(":")[0].split("/")[-1] if s else "-"


def seed(name, c, side):
    t, f = c["type"], srcfile(c)
    if t in ("PS7_PS7", "BUFGCTRL", "PAD", "IOB33_OUTBUF", "IOB33_INBUF_EN"):
        return "h"
    if t in ("PSEUDO_GND", "PSEUDO_VCC"):
        return "c"
    if side == "ours":
        if name.startswith("bridge_i.udut.") or re.match(r"bd_.*\.v$", f) or "_kernel" in f:
            return "k"
        if f.endswith("_bench_gen.v") or "bench" in f:
            return "h"
        return None
    if t == "RAMB18E1_RAMB18E1":
        return "k"
    if f == "dynsil_top.v":
        return "h"
    if f not in TECHMAP:
        return "k"
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("json", nargs="+")
    ap.add_argument("--side", choices=("ours", "dyn"), required=True)
    ap.add_argument("--label", default=None)
    ap.add_argument("--header", action="store_true")
    a = ap.parse_args()
    cols = ["label", "side", "lut", "lut6", "lut5", "ff", "latch", "carry4", "dsp", "ramb18", "f7f8", "slices",
            "dline_lut", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18", "k_f7f8", "k_slices", "k_dline_lut",
            "unattr", "lut_thru", "k_lut_thru", "file"]
    if a.header:
        print("\t".join(cols))
    for path in a.json:
        j = json.load(open(path))
        mods = j["modules"]
        top = mods.get("top") or next(iter(mods.values()))
        cells = top["cells"]
        lab = {n: seed(n, c, a.side) for n, c in cells.items()}
        net_cells = collections.defaultdict(set)
        for n, c in cells.items():
            for p, bits in c.get("connections", {}).items():
                for b in bits:
                    if isinstance(b, int):
                        net_cells[b].add(n)
        big = {b for b, s in net_cells.items() if len(s) > 64}      # clocks, resets, constants: not evidence
        for _ in range(50):
            changed = 0
            for n, c in cells.items():
                if lab[n] is not None:
                    continue
                v = collections.Counter()
                for p, bits in c.get("connections", {}).items():
                    for b in bits:
                        if isinstance(b, int) and b not in big:
                            for m in net_cells[b]:
                                if m != n and lab[m] in ("k", "h"):
                                    v[lab[m]] += 1
                if v:
                    lab[n] = v.most_common(1)[0][0]
                    changed += 1
            if not changed:
                break
        cnt, kcnt = collections.Counter(), collections.Counter()
        sl, ksl = set(), set()
        for n, c in cells.items():
            t = c["type"]
            bel = c.get("attributes", {}).get("NEXTPNR_BEL", "")
            site = bel.split("/")[0]
            k = lab[n] == "k"
            for key, ty in TYPES:
                if t == ty:
                    cnt[key] += 1
                    if k:
                        kcnt[key] += 1
            if t == "SLICE_LUTX":
                cnt["lut6" if bel.endswith("6LUT") else "lut5"] += 1
                if "$LUT$" in n:
                    cnt["lut_thru"] += 1
                    if k:
                        kcnt["lut_thru"] += 1
                if ".chain.g[" in n:
                    cnt["dline_lut"] += 1
                    if k:
                        kcnt["dline_lut"] += 1
            if t == "SLICE_FFX" and c.get("attributes", {}).get("X_ORIG_TYPE") in ("LDCE", "LDPE"):
                cnt["latch"] += 1
            if site.startswith("SLICE_"):
                sl.add(site)
                if k:
                    ksl.add(site)
            if lab[n] is None:
                cnt["unattr"] += 1
        row = [a.label or path, a.side] + [str(cnt[k]) for k in ("lut", "lut6", "lut5", "ff", "latch", "carry4",
                                                                  "dsp", "ramb18", "f7f8")]
        row += [str(len(sl)), str(cnt["dline_lut"])]
        row += [str(kcnt[k]) for k in ("lut", "ff", "carry4", "dsp", "ramb18", "f7f8")]
        row += [str(len(ksl)), str(kcnt["dline_lut"]), str(cnt["unattr"]), str(cnt["lut_thru"]), str(kcnt["lut_thru"]), path]
        print("\t".join(row))


if __name__ == "__main__":
    sys.exit(main())
