# port B rows of the filed routes files vs rtl_scan.tsv decisions
import sys, collections
D = sys.argv[1]
scan = {}
for l in open(D + "/rtl_scan.tsv"):
    if l.startswith("#") or not l.strip(): continue
    x = l.rstrip("\n").split("\t")
    scan[(x[0], x[2])] = x
rows = []
for w in ("f20", "f22", "alt"):
    for l in open("%s/routes_%s.tsv" % (D, w)):
        if l.startswith("#") or not l.strip(): continue
        x = l.rstrip("\n").split("\t")
        rows.append((w, x[1], x[4], x[6]))
c = collections.Counter()
bad = []
seen = set()
for w, k, fr, env in rows:
    pb = "WRAP38_PORTB=1" in env
    s = scan.get((k, fr))
    seen.add((k, fr))
    if s is None:
        c["unscanned", pb] += 1
        if pb: bad.append(("portb-without-scan", w, k, fr, env))
        continue
    dec = s[8]
    c[dec, pb] += 1
    if (dec == "portb") != pb:
        bad.append(("mismatch", w, k, fr, env, dec))
    if dec == "portb" and not (s[4].startswith("VERDICT") and "PASS" not in s[4]):
        pass
    # check the scan's own consistency: portb decision needs default != PASS and portb PASS
    if dec == "portb" and ("PASS" in s[4] or "PASS" not in s[6]):
        bad.append(("scan-inconsistent", k, fr, s[4], s[6]))
    if dec == "default" and "PASS" not in s[4]:
        bad.append(("scan-default-not-pass", k, fr, s[4]))
print("counts (decision, has_portb_env):", dict(c))
print("scan rows not in any routes file:", [k for k in scan if k not in seen])
for b in bad: print("BAD", b)
# per kernel: scanned vs unscanned rows
ks = collections.defaultdict(lambda: [0, 0])
for w, k, fr, env in rows:
    ks[k][0 if (k, fr) in scan else 1] += 1
print("kernels with some scanned and some unscanned rows:", {k: v for k, v in ks.items() if v[0] and v[1]})
print("scanned kernels:", sorted(k for k, v in ks.items() if v[0]))
