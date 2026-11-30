#!/usr/bin/env python3
"""nocarry_pick.py YOSYS CELLS_DIR KERNEL_V MODE [DSPOPT] -- which of a kernel's fused regions (bdc_fused_* modules,
kept as their own hierarchy by bdc) cells/hw/build_bench.sh synthesizes without carry chains (BD_NOCARRY=MODE).
Prints the yosys selection for them on one line (empty: none), and one line per region on stderr.

MODE 'auto': each region is synthesized alone, both ways, with build_bench.sh's own script (synth_xilinx to map_luts,
its abc -luts 2:2,3,6:5,10,20, finalize); it is kept as gates when the gate version's worst data path is shorter by
the model below by at least 10 % and 150 ps.  MODE 'all': every region.  Otherwise MODE is a comma list of region
names (bdc_fused_uaddi0,...).

Why: yosys maps every +, -, * and compare to CARRY4 chains (and a multiply's partial products to full-adder LUTs
feeding a chain) before abc sees the logic, and abc cannot collapse across those cells.  test_stdint's uaddi0, an
8-bit e0*e0*e0 + e1, is 5 LUT levels and 2 CARRY4s that way and 3 LUT levels (LUT7 / LUT8 slices) mapped by abc as
gates.  A wide add stays on its chain: collatz's 32-bit 3n+1 is 1 LUT + 8 CARRY4s, 7 LUT levels as gates.  Bundled
data sizes every line to its data path, so a shorter data path is a shorter line and a shorter period.

Model (the judge's units, cells/gls corner_sdf.py's flow column: LUTs and wires at band 0.288, CARRY4 and MUXF7 /
MUXF8 at SLOW_MAX, the rest at 0.288; values from a routed SDF of this chipdb): a LUT 570 ps (a routed hop ~500 + the
LUT's 68), a MUXF7 / MUXF8 350 (slice-local wire + 220-310), a CARRY4 600 entered from a LUT of its slice (S / DI:
230-580 to CO3 / O3 + the local wire) and 160 from the chain below (CIN -> CO 157), a DSP48E1 1460 from A / B (B -> P
571:1310:3656) and 610 from the cascade (PCIN -> P 246:567:1518).  Inputs are the region's *data* ports at 0; the
result is the worst *data* output.  The hop out of the region is the same both ways and not counted.

Cache: BD_NOCARRY_CACHE (default /tmp/bd_nocarry_cache-UID), one file per (region text, yosys binary, DSPOPT, this
script), written by rename."""
import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile

W_LUT, W_MUXF, W_CARRY, W_CARRY_CI, W_DSP, W_DSP_CASC = 570, 350, 600, 160, 1460, 610


def regions(src):
    """(name, text) of each (* keep_hierarchy *) bdc_fused_* module"""
    out = []
    for m in re.finditer(r"\(\*\s*keep_hierarchy\s*\*\)\s*module\s+(bdc_fused_\w+)", src):
        e = src.find("endmodule", m.end())
        if e > 0:
            out.append((m.group(1), src[m.start():e + len("endmodule")]))
    return out


def worst_path(js, top):
    m = None
    for name, mod in js["modules"].items():
        if name == top or name.endswith("\\" + top):
            m = mod
    if m is None:
        return None
    cells = m["cells"]
    drv = {}
    for n, c in cells.items():
        for p, d in c.get("port_directions", {}).items():
            if d == "output":
                for b in c["connections"][p]:
                    if isinstance(b, int):
                        drv[b] = n
    ins = set(b for p, v in m["ports"].items() if v["direction"] == "input" and "data" in p for b in v["bits"])
    memo = {}

    def arr(n):
        if n in memo:
            return memo[n]
        memo[n] = None
        c = cells[n]
        t = c["type"]
        best = None
        for p, d in c.get("port_directions", {}).items():
            if d != "input":
                continue
            for b in c["connections"][p]:
                if not isinstance(b, int):
                    continue
                a = 0 if b in ins else (arr(drv[b]) if b in drv else None)
                if a is None:
                    continue
                if t.startswith("LUT"):
                    w = W_LUT
                elif t in ("MUXF7", "MUXF8"):
                    w = W_MUXF
                elif t == "CARRY4":
                    w = W_CARRY_CI if p in ("CI", "CYINIT") else W_CARRY
                elif t.startswith("DSP48"):
                    w = W_DSP_CASC if p.startswith(("PCIN", "ACIN", "BCIN", "CARRYCASCIN")) else W_DSP
                else:
                    w = 0
                if best is None or a + w > best:
                    best = a + w
        memo[n] = best
        return best

    sys.setrecursionlimit(100000)
    res = [arr(drv[b]) for p, v in m["ports"].items() if v["direction"] == "output" and "data" in p
           for b in v["bits"] if b in drv]
    res = [r for r in res if r is not None]
    luts = sum(1 for c in cells.values() if c["type"].startswith("LUT"))
    car = sum(1 for c in cells.values() if c["type"] == "CARRY4")
    return (max(res) if res else 0, luts, car)


def synth(yosys, cells_dir, share, kv, top, nocarry, dspopt, tmp):
    nc = " -nocarry" if nocarry else ""
    sx = "synth_xilinx -family xc7 -flatten%s %s -nosrl -nolutram -nobram -noclkbuf -top %s" % (nc, dspopt, top)
    out = os.path.join(tmp, "%s_%d.json" % (top, nocarry))
    script = "\n".join([
        "read_verilog -lib -specify %s/cells_sim.v" % share,
        "read_verilog -lib %s/cells_xtra.v" % share,
        "read_verilog -lib %s" % " ".join(sorted(os.path.join(cells_dir, "rtl", f) for f in os.listdir(
            os.path.join(cells_dir, "rtl")) if f.endswith(".v"))),
        "read_verilog %s" % kv,
        sx + " -run begin:map_luts",
        "opt_expr -mux_undef -noclkinv",
        "abc -luts 2:2,3,6:5,10,20",
        "clean",
        "techmap -map +/xilinx/ff_map.v",
        "techmap -map +/xilinx/lut_map.v -map +/xilinx/cells_map.v -D LUT_WIDTH=6",
        "opt_lut_ins -tech xilinx",
        sx + " -run finalize:",
        "write_json %s" % out])
    r = subprocess.run([yosys, "-q", "-p", script], capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError("yosys failed on %s (nocarry=%d): %s" % (top, nocarry, (r.stderr or r.stdout)[-400:]))
    return worst_path(json.load(open(out)), top)


def main():
    yosys, cells_dir, kv, mode = sys.argv[1:5]
    dspopt = sys.argv[5] if len(sys.argv) > 5 else ""
    src = open(kv).read()
    regs = regions(src)
    if mode == "all":
        pick = [n for n, _ in regs]
    elif mode != "auto":
        want = [x for x in mode.split(",") if x]
        have = set(n for n, _ in regs)
        pick = [x for x in want if x in have]
        for x in want:
            if x not in have:
                print("nocarry_pick: %s is not a fused region of this kernel" % x, file=sys.stderr)
    else:
        share = os.path.join(os.path.dirname(os.path.dirname(os.path.realpath(yosys))), "share", "yosys", "xilinx")
        cache = os.environ.get("BD_NOCARRY_CACHE") or "/tmp/bd_nocarry_cache-%d" % os.getuid()
        os.makedirs(cache, exist_ok=True)
        ysha = hashlib.sha256(open(os.path.realpath(yosys), "rb").read()).hexdigest()[:16]
        me = hashlib.sha256(open(os.path.abspath(__file__), "rb").read()).hexdigest()[:16]
        pick = []
        with tempfile.TemporaryDirectory(prefix="nocarry_") as tmp:
            for name, text in regs:
                # the region's own text (its DELAY default is the line, not the data path) is the key
                key_text = re.sub(r"parameter\s+DELAY\s*=\s*\d+", "parameter DELAY = 0", text)
                key = hashlib.sha256(("%s|%s|%s|%s" % (key_text, ysha, dspopt, me)).encode()).hexdigest()[:24]
                cf = os.path.join(cache, key + ".json")
                if os.path.exists(cf):
                    d = json.load(open(cf))
                else:
                    kvr = os.path.join(tmp, name + ".v")
                    open(kvr, "w").write("`default_nettype none\n" + text + "\n`default_nettype wire\n")
                    a = synth(yosys, cells_dir, share, kvr, name, 0, dspopt, tmp)
                    b = synth(yosys, cells_dir, share, kvr, name, 1, dspopt, tmp)
                    d = {"carry": a, "gates": b}
                    fd, tp = tempfile.mkstemp(dir=cache)
                    with os.fdopen(fd, "w") as f:
                        json.dump(d, f)
                    os.replace(tp, cf)
                (da, la, ca), (db, lb, cb) = d["carry"], d["gates"]
                take = db <= 0.9 * da and da - db >= 150
                print("nocarry_pick: %s: carry chains %d ps (%d LUTs, %d CARRY4) | gates %d ps (%d LUTs) -> %s" % (
                    name, da, la, ca, db, lb, "gates" if take else "carry"), file=sys.stderr)
                if take:
                    pick.append(name)
    # the region as its own module, or as the parametrized copy hierarchy makes of it
    print(" ".join("%s $paramod\\%s\\*" % (n, n) for n in pick))


if __name__ == "__main__":
    main()
