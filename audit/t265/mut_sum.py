#!/usr/bin/env python3
"""T265: per mutant: research's bdc tests (failed names), cells/verify tests (skew mutant), and how many of the 47 suite
forms' emission (dut md5) differ from the unmutated code's (res_fx.txt's pair:flow new side).  usage: mut_sum.py T265_DIR"""
import glob, os, re, sys
T = sys.argv[1]
ref = {}
for line in open(f"{T}/res_fx.txt"):
    p = [x.strip() for x in line.split(" | ")]
    if len(p) > 3 and p[0].endswith("|flow|new"):
        ref[p[0].split("|")[0]] = (p[1].split()[0], p[3])
for d in sorted(glob.glob(f"{T}/mut/m*")):
    m = os.path.basename(d)
    t = open(f"{d}/tests.txt").read() if os.path.exists(f"{d}/tests.txt") else ""
    fails = sorted(set(re.findall(r"^FAILED (\S+?)(?: - |$)", t, re.M)))
    tail = (re.findall(r"^\d+ (?:failed|passed).*$", t, re.M) or ["?"])[-1]
    new_fails = [f for f in fails if not re.search(r"test_const_data_only|test_fir_has_four|test_gcd_has_ten", f)]
    v = ""
    if os.path.exists(f"{d}/verify.txt"):
        vt = open(f"{d}/verify.txt").read(); v = " verify: " + ((re.findall(r"^\d+ (?:failed|passed).*$", vt, re.M) or ["?"])[-1])
    em = ""
    if os.path.exists(f"{d}/emit.txt"):
        n = ch = st = 0
        for line in open(f"{d}/emit.txt"):
            p = [x.strip() for x in line.split(" | ")]
            if len(p) < 4: continue
            n += 1; f = p[0].split("|")[0]; r = ref.get(f)
            if r is None: continue
            if p[1].split()[0] != r[0]: st += 1
            elif p[3] != r[1]: ch += 1
        em = f" | suite forms: {n} emitted, dut differs {ch}, status differs {st}"
    print(f"{m:16s} tests: {tail}; caught by: {', '.join(x.split('::')[-1] for x in new_fails) or 'NONE'}{v}{em}")
