import re, sys, glob, os, collections
OUTP = {"z_req", "req_out", "req", "req0", "req1", "o_req"}
def parse(path):
    txt = open(path).read()
    insts = []
    for m in re.finditer(r"^    (\w+)\s*(?:#\((.*?)\))?\s+(u\w+)\s*\((.*?)\);", txt, re.S | re.M):
        mod, inst, body = m.group(1), m.group(3), m.group(4)
        ports = dict(re.findall(r"\.(\w+)\(\s*([^()]*?)\s*\)", body))
        insts.append((mod, inst, ports))
    return insts
def scan(path):
    insts = parse(path)
    alias = dict(re.findall(r"^    assign (\w+_req) = (\w+_req);", open(path).read(), re.M))
    drv = {}
    for mod, inst, ports in insts:
        for p, n in ports.items():
            if p in OUTP or re.fullmatch(r"z\d*_req|out\d+_req|req_out\d*", p):
                drv[n] = (mod, inst, ports)
    rows = []
    for mod, inst, ports in insts:
        if not (mod == "bd_mux" or mod.startswith("bdc_muxn")):
            continue
        reqs = [ports.get("x_req"), ports.get("y_req")] if mod == "bd_mux" else [ports.get(f"in{k}_req") for k in range(64) if f"in{k}_req" in ports]
        longs = []
        for r in reqs:
            hit, n, seen = "", r, 0
            while n and seen < 4:
                while n in alias and n not in drv: n = alias[n]
                d = drv.get(n)
                if not d: break
                if re.match(r"u(div|rem)", d[1]) : hit = d[1]; break
                if re.match(r"umul", d[1]) and not hit: hit = d[1]
                n = d[2].get("req_in") or d[2].get("a_req") or None
                seen += 1
            longs.append(hit or "-")
        rows.append((inst, mod, longs))
    return rows
for f in sorted(glob.glob(sys.argv[1] + "/*/*.v")):
    form = f.split("/")[-2]; k = os.path.basename(f).split(".")[0]
    for inst, mod, longs in scan(f):
        if any(l != "-" for l in longs) and not all(l != "-" for l in longs):
            print(k, form, inst, mod, ",".join(longs))
