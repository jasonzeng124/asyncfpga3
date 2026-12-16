#!/usr/bin/env python3
"""sanitize_names.py ROUTED_JSON NEXTPNR_SDF OUT_JSON OUT_SDF -- rename the routed cells whose names carry a backslash
or a '/' (yosys's techmapped $lt/$gt/$le/$ge carry chains keep `$flatten\\dut.\\cmpiN.$lt$/abs/path/handshake_cmpi_N.v:33$..`)
to the same name with every '\\' and '/' replaced by '_', identically in the routed JSON and in nextpnr's SDF, so the
SAME route goes through cells/gls/fid/xray_delay.py and fasm2net.py with every cell found.

Why: nextpnr writes a literal backslash in a name as `\\\\` in the SDF; both tools unescape SDF names by deleting EVERY
backslash (`s.replace("\\\\", "")`), so `$flatten\\dut...` becomes `$flattendut...` and never matches the JSON's cell.
xray_delay.py then keeps nextpnr's single number for every arc into it (`ic_kept_nextpnr_nocell`: no band scaling, no
prjxray) and fasm2net.py drops its cell arcs ("cell arcs for a bel this netlist does not have", "DRIVER MISMATCH"), so
the GLS has those LUTs and CARRY4s at ZERO delay. (Checked on xorshift seed 1: renaming only the backslashes clears all
119 nocell arcs; renaming only the '/' clears none. The '/' is renamed too because both tools split pin references at
the last '/'.) The correct unescape is re.sub(r"\\\\(.)", r"\\1", s); the tools are not edited here (task rule).

Only cells are renamed (nets keep their names: neither tool matches a net name against the SDF). Fails on a collision
or if any SDF INSTANCE / pin reference still names a renamed cell. Prints the count."""
import json
import re
import sys

BAD = re.compile(r"[\\/]")


def sdf_esc(name):
    # nextpnr's SDF escaping: a backslash before every character other than [A-Za-z0-9_.]
    return re.sub(r"([^A-Za-z0-9_.])", r"\\\1", name)


def sdf_unesc(tok):
    return re.sub(r"\\(.)", r"\1", tok)


def main():
    ji, si, jo, so = sys.argv[1:5]
    d = json.load(open(ji))
    (mname, m), = d["modules"].items()
    ren = {}
    for cn in m["cells"]:
        if BAD.search(cn):
            ren[cn] = BAD.sub("_", cn)
    new = set(ren.values())
    clash = [n for n in new if n in m["cells"]] + ([1] if len(new) != len(ren) else [])
    if clash:
        sys.exit("sanitize_names: collision %r" % clash[:3])
    m["cells"] = {ren.get(k, k): v for k, v in m["cells"].items()}
    json.dump(d, open(jo, "w"))

    n_inst = n_ic = 0

    def fix_inst(tok):
        nonlocal n_inst
        u = sdf_unesc(tok)
        if u in ren:
            n_inst += 1
            return sdf_esc(ren[u])
        return tok

    def fix_pin(tok):
        # "<instance>/<pin>": the pin is after the LAST unescaped '/'
        nonlocal n_ic
        i = tok.rfind("/")
        if i < 0:
            return tok
        u = sdf_unesc(tok[:i])
        if u in ren:
            n_ic += 1
            return sdf_esc(ren[u]) + tok[i:]
        return tok

    out = []
    for line in open(si):
        mm = re.match(r"(\s*\(INSTANCE\s+)(\S*?)(\).*)$", line, re.S)
        if mm:
            line = mm.group(1) + fix_inst(mm.group(2)) + mm.group(3)
        else:
            mm = re.match(r"(\s*\(INTERCONNECT\s+)(\S+)(\s+)(\S+)(\s.*)$", line, re.S)
            if mm:
                line = mm.group(1) + fix_pin(mm.group(2)) + mm.group(3) + fix_pin(mm.group(4)) + mm.group(5)
        out.append(line)
    left = 0     # re-read what was written: no INSTANCE / pin reference may still name an old cell
    for line in out:
        for tok in re.findall(r"\(INSTANCE\s+(\S*?)\)", line):
            left += sdf_unesc(tok) in ren
        mm = re.match(r"\s*\(INTERCONNECT\s+(\S+)\s+(\S+)", line)
        if mm:
            left += sum(sdf_unesc(t[:t.rfind("/")]) in ren for t in mm.groups() if "/" in t)
    if left:
        sys.exit("sanitize_names: %d references to renamed cells still in the SDF" % left)
    open(so, "w").write("".join(out))
    print("sanitize_names: %d cells renamed; SDF: %d INSTANCE, %d INTERCONNECT pin references rewritten"
          % (len(ren), n_inst, n_ic))


if __name__ == "__main__":
    main()
