#!/usr/bin/env python3
"""T262 Q3: summary of steer_mon.v's lines in a run.log: per exit steer the join rises, the least time the select had
been stable at a join rise, which join input rose last (the select's own request vs the data's), RISK lines (the
select moving while the join is high); the least time the exit bit was stable before n77's controller / the region's
request rose; the bench's verdict lines and any runt lines."""
import sys, collections
J = collections.defaultdict(list); C = []; Z = []; risk = collections.Counter(); bench = []; runt = []
for l in open(sys.argv[1]):
    p = l.split()
    if l.startswith("SM J"):
        J[int(p[2])].append((int(p[3]), int(p[4]), int(p[5]), int(p[6])))
    elif l.startswith("SM C"): C.append(int(p[3]))
    elif l.startswith("SM Z"): Z.append(int(p[3]))
    elif l.startswith("STEERMON RISK"): risk[p[2]] += 1
    elif l.startswith("BENCHRES"): bench.append(l)
    elif "RUNT" in l: runt.append(l.strip())
for k in sorted(J):
    r = J[k][1:] if len(J[k]) > 1 else J[k]          # the first rise is out of reset
    own = sum(1 for _, s, o, d in r if o <= d); dat = len(r) - own
    print(f"br{k}: join rises {len(J[k])}, min select-stable {min(s for _, s, _, _ in r)} ps, own request last {own}, "
          f"data request last {dat}, min(own lag behind data) {min(d - o for _, s, o, d in r)} ps, RISK {risk['br%d' % k]}")
print(f"n77.c rises {len(C)} min exit-bit stable before {min(C) if C else '-'} ps; region req rises {len(Z)} min {min(Z) if Z else '-'} ps")
ok = [l for l in bench if "odata" in l]
print("BENCHRES lines", len(ok), "| odata", " ".join(x.split("odata=")[1].split()[0] for x in ok), "| mism_st", " ".join(x.split("mism_st=")[1].split()[0] for x in ok))
for l in runt[:6]: print(l[:200])
