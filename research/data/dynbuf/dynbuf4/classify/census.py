import re, os, sys, collections
base = "/tmp/bot/tmp/ccg/results"
RE = re.compile(r"RAMB18 (SETUP|HOLD) VIOLATION tb_ps\.dut\.\S+ (\S+) at")
REF = re.compile(r"FF (SETUP|HOLD) VIOLATION")
tab = collections.Counter(); rows = []
for w in sorted(os.listdir(base)):
    for n in sorted(os.listdir(base + "/" + w), key=lambda x: int(x) if x.isdigit() else 0):
        d = "%s/%s/%s" % (base, w, n); sw = d + "/ctl/sweep"
        if not os.path.isdir(sw) or not os.path.exists(d + "/sta_meas.txt"):
            continue
        ps = sorted(int(m.group(1)) for f in os.listdir(sw) for m in [re.match(r"p(\d+)_m0\.log$", f)] if m)
        if not ps:
            continue
        P = ps[-1]
        j = open("%s/p%d_m0.judge" % (sw, P)).read() if os.path.exists("%s/p%d_m0.judge" % (sw, P)) else ""
        vm = re.search(r"VERDICT (\S+)", j); verdict = vm.group(1) if vm else "?"
        sta = open(d + "/sta_meas.txt").read().split("\n")
        end = [l for l in sta if re.search(r"^\s+\S+\s+\S+\s+setup\s", l)]
        et = re.search(r"\[(\S+)\]", end[-1]).group(1) if end else "?"
        ep = end[-1].split()[3].rpartition("/")[2] if end else "?"
        if et.startswith("RAMB"): ep = re.sub(r"\d+$", "", ep)
        L = open("%s/p%d_m0.log" % (sw, P), errors="replace").read()
        cls = sorted(set("%s_%s" % m for m in RE.findall(L)))
        ff = sorted(set(REF.findall(L)))
        hold = open(d + "/hold.txt").read() if os.path.exists(d + "/hold.txt") else ""
        hv = re.search(r"hold_verdict (\S+)", hold); hv = hv.group(1) if hv else "-"
        hw = re.search(r"exact\s+worst slack\s+\S+ ps,.*?\(worst at (\S+?)[,)]", hold); hw = hw.group(1).rpartition("/")[2] if hw else "-"
        hw = re.sub(r"\d+$", "", hw)
        key = (et.split("_")[0] + ":" + ep, verdict, "+".join(cls) or ("FF" + "/".join(ff) if ff else "none"))
        tab[key] += 1
        rows.append((w, n, P, et, ep, verdict, "+".join(cls), "/".join(ff), hv, hw))
for k, c in sorted(tab.items(), key=lambda x: (x[0][0], x[0][1], -x[1])):
    print("%4d  sta_end=%-22s P_verdict=%-5s P_violations=%s" % (c, k[0], k[1], k[2]))
with open("/tmp/bot/tmp/dynbuf4/cls/census_rows.tsv", "w") as f:
    f.write("wave\tn\tP\tsta_end_type\tsta_end_pin\tP_verdict\tram_viol\tff_viol\thold_verdict\thold_worst_pin\n")
    for r in rows: f.write("\t".join(map(str, r)) + "\n")
print(len(rows), "rows with a P run")
