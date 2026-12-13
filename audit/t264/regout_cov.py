#!/usr/bin/env python3
"""T264: per emitted netlist, every fused region's result channel(s) (z_req / z_data of each bdc_fused_* instance, or its
zdata bus) and where its data goes next: a bd_link (named ..._folink or not), or straight into another unit.  Counts
which region-output links research/tools/regionmon/gen_region_mon.py's pattern (ulink_*_folink with data_in(<r>_zdata[..]))
would watch.  usage: regout_cov.py DUT.v..."""
import re, sys
for path in sys.argv[1:]:
    t = open(path).read()
    insts = re.findall(r"^\s*(bdc_fused_\w+)\s*#\([^;]*?\)\s*(\w+)\s*\((.*?)\);", t, re.S | re.M)
    links = re.findall(r"(bd_link|bd_pipe)\s*#\([^;]*?\)\s*(ulink_\w+)\s*\(\s*\.rst\(rst\),\s*\.req_in\((\w+)\),\s*\.ack_in\(\w+\),\s*\.data_in\(([^)]*)\)", t, re.S)
    by_data = {}
    for cell, name, req, d in links:
        name = cell + ":" + name
        base = re.sub(r"\[.*", "", d.strip())
        by_data.setdefault(base, []).append((name, req, d))
    tot = fo = nonfo = direct = 0; miss = []
    for mod, inst, conn in insts:
        outs = re.findall(r"\.z_data\((\w+)\)", conn) + re.findall(r"\.(?:z\d*_)?data\w*\((\w+_zdata)\)", conn)
        zd = re.findall(r"\.zdata\((\w+)\)", conn)
        for o in set(outs + zd):
            tot += 1
            ls = by_data.get(o, [])
            if not ls:
                direct += 1; continue
            for name, req, d in ls:
                if name.startswith("bd_link:") and name.endswith("_folink") and "_zdata[" in d: fo += 1
                else: nonfo += 1; miss.append(name)
    print("%s regions=%d region_out_buses=%d links_watched_by_regionmon_pattern=%d region_out_links_NOT_watched=%d out_without_link=%d %s"
          % (path, len(insts), tot, fo, nonfo, direct, " ".join(miss[:8])))
