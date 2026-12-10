#!/usr/bin/env python3
"""shape.py FRONT_DIR KERNEL -- one kernel's interface as research/tools/dyn38/dynsil38_wrap.py will see it, from
front.sh's outputs: the exported top's channels (data inputs / outputs with widths, control channels), its memories
(research/tools/suite/dynamatic_est.py's Circuit on export.mlir: size and element width per memref, and whether the
circuit has a store on it: a `store` op in export.mlir naming that memref's controller), the calls of est.txt and the
longest call in cycles. Prints key=value lines."""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "../suite"))


def ports_of(vpath, k):
    src = open(vpath).read()
    m = re.search(r"\bmodule\s+" + re.escape(k) + r"\s*\((.*?)\)\s*;", src, re.S)
    ports = {}
    for d, hi, lo, name in re.findall(r"(input|output)\s*(?:wire\s*)?(?:\[\s*(\d+)\s*:\s*(\d+)\s*\])?\s*(\w+)", m.group(1)):
        ports[name] = (d, int(hi) - int(lo) + 1 if hi else 1)
    return ports


def main():
    w, k = sys.argv[1], sys.argv[2]
    ports = ports_of(os.path.join(w, "v", k + ".v"), k)
    mems = sorted(set(p[:-len("_loadData")] for p in ports if p.endswith("_loadData")))
    chans = [n[:-6] for n in ports if n.endswith("_valid")]
    chin = [c for c in chans if ports[c + "_valid"][0] == "input"]
    chout = [c for c in chans if ports[c + "_valid"][0] == "output"]
    din = ["%s:%d" % (c, ports[c][1]) for c in chin if c in ports]
    dout = ["%s:%d" % (c, ports[c][1]) for c in chout if c in ports]
    cyc = [int(x) for x in re.findall(r"^\s*call\s+.*?\s+cycles\s+(\d+)\s+result\s+\S+\s+C\s+\S+\s+ok\s*$",
                                       open(os.path.join(w, "est.txt")).read(), re.M)]
    print("data_in=%s" % (",".join(din) or "-"))
    print("ctrl_in=%s" % (",".join(c for c in chin if c not in ports) or "-"))
    print("data_out=%s" % (",".join(dout) or "-"))
    print("ctrl_out=%s" % (",".join(c for c in chout if c not in ports) or "-"))
    if mems:
        import dynamatic_est as de
        cir = de.Circuit(os.path.join(w, "export.mlir"))
        geo = {n: g for n, kind, c, g in cir.args if kind == "memref"}
        mlir = open(os.path.join(w, "export.mlir")).read()
        out = []
        for m in mems:
            size, ew = geo[m]
            aw = ports.get(m + "_loadAddr", ("", 0))[1]
            # a store port exists on every memory; whether the circuit uses it: a handshake.store / mc_store op
            st = int(bool(re.search(r"\bstore\b", mlir)))
            out.append("%s[%d]x%d/aw%d" % (m, size, ew, aw))
        print("mems=%s" % ",".join(out))
        print("stores=%d" % int(bool(re.search(r"handshake\.(mc_)?store|\bstore\[", mlir))))
        print("mem_words=%d" % sum(geo[m][0] for m in mems))
    else:
        print("mems=-")
    print("calls=%d" % len(cyc))
    print("max_cycles=%d" % (max(cyc) if cyc else 0))
    print("sum_cycles=%d" % sum(cyc))


if __name__ == "__main__":
    main()
