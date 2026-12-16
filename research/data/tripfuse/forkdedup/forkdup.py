# forkdup.py KERNEL.V... -- per fused region instance: inputs that are outputs of the same fork (nX__k)
import re, sys
for f in sys.argv[1:]:
    t = open(f).read()
    tot = dup = regs = dregs = 0
    for m in re.finditer(r"bdc_fused_(\w+) #\(\.DELAY\(\w+\)\) \w+ \((.*?)\);", t, re.S):
        ins = re.findall(r"\.e\d+_req\((\w+)_req\)", m.group(2))
        bases = [re.sub(r"__\d+$", "", n) for n in ins]
        d = len(bases) - len(set(bases))
        regs += 1; tot += len(ins); dup += d; dregs += d > 0
    print("%-90s regions %3d with-dup %3d inputs %4d dup %4d" % (f[-90:], regs, dregs, tot, dup))
