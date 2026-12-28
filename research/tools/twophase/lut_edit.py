#!/usr/bin/env python3
"""lut_edit.py ROUTED_JSON FASM_IN OUT_JSON OUT_FASM CELL_REGEX FROM_INIT TO_INIT -- on a ROUTED design, every LUT cell
whose name matches CELL_REGEX and whose INIT (yosys binary string) is FROM_INIT gets TO_INIT, in the routed JSON and in
the FASM (each touched LUT site's INIT recomputed from its cells with cells/verify/fasm_audit.py's expected_lut_bits,
exactly as research/tools/auto/trim_lines.py writes it; same placement and routing).  For the two-phase negative
control (research/tools/twophase/route.sh CUT=fall): the matched delay's elements 1010 (O = I0) -> 1000 (I0 & I1).
Prints how many cells and FASM lines changed; exit 1 if none matched."""
import json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(REPO, "cells", "verify"))
import fasm_audit as FA  # noqa: E402


def main():
    rj, fin, oj, of, rx, frm, to = sys.argv[1:8]
    d = json.load(open(rj))
    top = [m for m in d["modules"].values() if any("NEXTPNR_BEL" in c.get("attributes", {}) for c in m.get("cells", {}).values())][0]
    cells = top["cells"]
    touched = set()
    for n, c in cells.items():
        if re.match(rx, n) and c["parameters"].get("INIT") == frm:
            c["parameters"]["INIT"] = to
            touched.add(n)
    if not touched:
        sys.exit("lut_edit: no cell matched %s with INIT %s" % (rx, frm))
    sites = FA.load_sites()
    slots = {}
    for cn, c in cells.items():
        m = FA.RE_BEL.match(c["attributes"].get("NEXTPNR_BEL", "")) if c["type"] == "SLICE_LUTX" else None
        if m:
            slots.setdefault((m.group(1), m.group(2)), {})[m.group(3)] = (cn, c)
    repl = {}
    for (site, letter), slot in slots.items():
        if any(cn in touched for cn, _ in slot.values()):
            feat = "%s.%sLUT.INIT[63:0]" % (FA.slice_prefix(site, sites), letter)
            repl[feat] = FA.expected_lut_bits(slot.get("6", (None, None))[1], slot.get("5", (None, None))[1])
    out, changed, seen = [], 0, set()
    for ln in open(fin).read().splitlines():
        name = ln.split("=", 1)[0].strip()
        if name in repl:
            new = "%s = 64'b%s" % (name, format(repl[name], "064b"))
            changed += new != ln
            ln = new
            seen.add(name)
        out.append(ln)
    for name in sorted(set(repl) - seen):
        if repl[name]:
            out.append("%s = 64'b%s" % (name, format(repl[name], "064b")))
            changed += 1
    open(of, "w").write("\n".join(out) + "\n")
    json.dump(d, open(oj, "w"), indent=None)
    print("lut_edit: %d cell(s) %s -> %s (%s), %d FASM LUT INIT line(s) changed" % (len(touched), frm, to, rx, changed))


if __name__ == "__main__":
    main()
