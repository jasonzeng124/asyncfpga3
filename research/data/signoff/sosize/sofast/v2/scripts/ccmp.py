#!/usr/bin/env python3
"""ccmp.py CMP_TXT... -- rule C vs the GLS's CAP MIN per load station (from cmp.py's output): static = min over the station's
RAMs (the S row's parts) of C (a) / (b); GLS = CAP min (word stable at the latch pins when the ack reached udone), or
-latemax when LATE > 0 (a bit changed after the ack)."""
import re, sys
for f in sys.argv[1:]:
    t = open(f).read(); C = {}
    for m in re.finditer(r"^  C  \S*\.(umem\d+)\.uco\s+a\s+(-?\d+) b\s+(-?\d+)", t, re.M): C[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    verd = t.splitlines()[0].split("| GLS ")[1][:22]
    for m in re.finditer(r"^  S  (\S+) -> \S+ .*?parts (.*?)  binding.*?\n(?:.*\n)*?     GLS CAP \S+: min=(\S+) .*?late=(\S+) latemax=(\S+)", t, re.M):
        st, parts, mn, late, lm = m.groups()
        rams = [p.split(":")[0] for p in parts.split()]
        a = min(C[r][0] for r in rams); b = min(C[r][1] for r in rams)
        g = -int(lm) if int(late) > 0 else int(mn.split("@")[0])
        print("%-34s %-22s %-7s C(a) %6d C(b) %6d  GLS %6s (min %s late %s latemax %s)  GLS-(a) %6d GLS-(b) %6d %s" % (
            f.split("cmp_")[1][:-4], verd, st, a, b, g, mn, late, lm, g - a, g - b, "OK" if g >= b else ("(b) ABOVE" if g >= a else "(a) ABOVE")))
