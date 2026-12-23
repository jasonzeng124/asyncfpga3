#!/usr/bin/env python3
"""qnames.py ENV ROUTED_JSON -- per netlist flop: nets.map name of its Q net vs the routed json's net names on the routed
cell's Q bit (auditor b3).  Prints flops whose nets.map name is not a logical register name."""
import sys, json, re, os, collections
env, rj = sys.argv[1:3]
m = list(json.load(open(rj))["modules"].values())[0]
bel2 = {c["attributes"].get("NEXTPNR_BEL"): cn for cn, c in m["cells"].items() if c["attributes"].get("NEXTPNR_BEL")}
bitnames = collections.defaultdict(list)
for n, d in m["netnames"].items():
    for b in d["bits"]: bitnames[b].append(n)
names = {}
for ln in open(os.path.join(env, "names.map")):
    if ln.startswith("#"): continue
    a, _, b = ln.strip().partition(" "); names[a] = b
netname = {}
for ln in open(os.path.join(env, "nets.map")):
    if ln.startswith("#"): continue
    a, _, b = ln.strip().partition(" "); netname[a] = b
IRX = re.compile(r"^\s+SLICE_FFX\s+(?:#\((.*)\)\s+)?(\S+)\s+\((.*)\);")
out = []
for ln in open(os.path.join(env, "netlist_baked.v")):
    mm = IRX.match(ln)
    if not mm: continue
    nm = mm.group(2); ports = dict(re.findall(r"\.(\w+)\(([^()]*)\)", mm.group(3)))
    q = ports.get("Q"); nmap = netname.get(q, "?")
    rc = bel2.get(names.get(nm))
    rn = []
    if rc:
        for b in m["cells"][rc]["connections"].get("Q", []):
            rn += bitnames.get(b, [])
    out.append((nm, nmap, rc, rn))
bad = [o for o in out if not re.match(r"^[A-Za-z_][\w.$]*(\[\d+\])?$", o[1]) or "/" in o[1]]
print("flops %d; nets.map Q name not a logical name: %d" % (len(out), len(bad)))
grp = collections.Counter()
for nm, nmap, rc, rn in bad:
    best = [x for x in rn if x.startswith("bridge_i.")] or rn
    grp[re.sub(r"\[\d+\]$", "", best[0]) if best else "?"] += 1
for k, v in grp.most_common(60): print("  %5d %s" % (v, k))
with open(sys.argv[3] if len(sys.argv) > 3 else "/dev/null", "w") as f:
    for nm, nmap, rc, rn in out: f.write("%s\t%s\t%s\t%s\n" % (nm, nmap, rc, ",".join(rn)))
