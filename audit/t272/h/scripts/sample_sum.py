#!/usr/bin/env python3
"""sample_sum.py JUDGE_TXT PINS_DIR TAGS... -- per row: my worst exact / nfail vs the farm's; over all failing D pins:
class x (dyn_sta, DS187 per-pin, lead 225) counts and slack ranges"""
import collections, csv, re, sys
judge = open(sys.argv[1]).read()
pd = sys.argv[2]
tot = collections.Counter(); rng = collections.defaultdict(list); rows_by = collections.Counter()
print("tag\tfarm_hold_exact\tmine\tfarm_nfail\tmine_nfail(D+other)\tsame_route\tD_pins\tLUT\tbypass\tother\tds187_pass\tlead225_pass\tds187B_pass\trow_ds187B")
for tag in sys.argv[3:]:
    m = re.search(r"^%s farm=\S+ (\S+) (\S+) (\S+) farm:(.*)\n   hold_mine: \S+ worst exact (\S+) at \S+; fail by pin: (\{[^}]*\})" % re.escape(tag), judge, re.M)
    if not m:
        print(tag, "missing"); continue
    farm = dict(re.findall(r"(\S+?)=(\S*)", m.group(4)))
    fp = eval(m.group(6))
    pins = list(csv.DictReader(open("%s/%s.tsv" % (pd, tag)), delimiter="\t"))
    d = [p for p in pins if p["class"] != "non-FF"]
    c = collections.Counter(p["class"] for p in d)
    dsp = sum(1 for p in d if p["slack_ds187"] not in ("-",) and float(p["slack_ds187"]) >= 0)
    dbp = sum(1 for p in d if p.get("slack_ds187_B", "-") != "-" and float(p["slack_ds187_B"]) >= 0)
    tot["ds187B_pass"] += dbp
    rowB = "PASS" if all(p.get("slack_ds187_B", "-") != "-" and float(p["slack_ds187_B"]) >= 0 for p in d) and len(d) == len(pins) else "FAIL"
    lp = sum(1 for p in d if float(p["slack_lead225"]) >= 0)
    for p in d:
        tot[p["class"]] += 1
        rng[(p["class"], "dynsta")].append(float(p["slack_exact"]))
        if p["slack_ds187"] != "-":
            rng[(p["class"], "ds187")].append(float(p["slack_ds187"]))
        rng[(p["class"], "lead225")].append(float(p["slack_lead225"]))
        if p.get("slack_ds187_B", "-") != "-":
            rng[(p["class"], "ds187_B")].append(float(p["slack_ds187_B"]))
        tot[p["class"] + ":" + p["site_type"] + ":" + p["bel"].split("/")[1][1:]] += 1
    tot["ds187_pass"] += dsp; tot["lead_pass"] += lp
    print("\t".join(map(str, [tag, farm.get("hold_exact_ps", "start-test -137.0"), m.group(5), farm.get("hold_nfail_exact", "start-test 22"),
                              sum(fp.values()), m.group(1) == m.group(2).replace("farm_", "rebuild_") or m.group(3), len(d), c["LUT"], c["bypass"],
                              len(d) - c["LUT"] - c["bypass"], dsp, lp, dbp, rowB])))
print()
print("failing D pins by class:", dict(tot))
for k, v in sorted(rng.items()):
    print("  %-22s n=%3d  min %6.0f  max %6.0f  pass %d" % ("%s %s" % k, len(v), min(v), max(v), sum(1 for x in v if x >= 0)))
