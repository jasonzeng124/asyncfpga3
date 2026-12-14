#!/usr/bin/env python3
"""T264 (replaces regout_cov.py's mixed counts): per emitted netlist, every fused region's result bus (z_data / zdata of
each bdc_fused_* instance) and the storage it reaches with no unit in between (data_in = the bus, a slice of it, or an
`assign` alias chain of it, as a fork's outputs are).  Units counted:
  links:  region-output storage stages, split into those research/tools/regionmon/gen_region_mon.py's pattern matches
          (bd_link named ulink_*_folink with .data_in(<r>_zdata[..]), literally) and the rest (bd_pipe; a bd_link fed by
          a single-result region's z_data net or by an alias);
  buses:  region result buses with at least one pattern link / with links but none in the pattern / with no storage
          reached directly (they go into a steer, mux, op or another region first).
usage: regout_cov2.py DUT.v...   (prints one line per file and a TOTAL line)"""
import re, sys
T = dict(links_pat=0, links_other=0, bus_pat=0, bus_other_only=0, bus_nostore=0, buses=0)
for path in sys.argv[1:]:
    t = open(path).read()
    alias = {}
    for l, r in re.findall(r"^\s*assign\s+(\w+)\s*=\s*(\w+)(?:\[[^\]]*\])?\s*;", t, re.M):
        alias[l] = r
    def root(x):
        for _ in range(20):
            if x not in alias: break
            x = alias[x]
        return x
    outs = set()
    for body in re.findall(r"^\s*bdc_fused_\w+\s*#\((?:[^()]|\([^()]*\))*\)\s*\w+\s*\((.*?)\);", t, re.S | re.M):
        outs.update(re.findall(r"\.z_data\((\w+)\)", body)); outs.update(re.findall(r"\.zdata\((\w+)\)", body))
    links = re.findall(r"\b(bd_link|bd_pipe)\s*#\((?:[^()]|\([^()]*\))*\)\s*(\w+)\s*\(.*?\.data_in\(([^)]*)\)", t, re.S)
    per = {o: [0, 0] for o in outs}; other = []
    for cell, name, d in links:
        b = root(re.sub(r"\[.*", "", d.strip()))
        if b not in per: continue
        if cell == "bd_link" and name.startswith("ulink_") and name.endswith("_folink") and re.search(r"_zdata\[", d):
            per[b][0] += 1
        else:
            per[b][1] += 1; other.append(f"{cell}:{name}")
    lp = sum(v[0] for v in per.values()); lo = sum(v[1] for v in per.values())
    bp = sum(1 for v in per.values() if v[0]); bo = sum(1 for v in per.values() if not v[0] and v[1]); bn = sum(1 for v in per.values() if not any(v))
    for k, v in zip(["links_pat", "links_other", "bus_pat", "bus_other_only", "bus_nostore", "buses"], [lp, lo, bp, bo, bn, len(per)]):
        T[k] += v
    print(f"{path} buses={len(per)} links_pattern={lp} links_other={lo} buses_with_pattern_link={bp} buses_other_links_only={bo} buses_no_direct_storage={bn} | {' '.join(other[:6])}")
print("TOTAL " + " ".join(f"{k}={v}" for k, v in T.items()))
