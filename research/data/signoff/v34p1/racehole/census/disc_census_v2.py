#!/usr/bin/env python3
"""disc_census.py SDF [LABEL] -- race_find.py's discovery (HEAD 2b6b4b70f0, lines 44-70, copied verbatim) on the IC arcs
of a route (the SDF's INTERCONNECT lines = xray_delay.py --arcs IC rows, names unescaped as xray_delay's unesc), and
every latch-fed steer pin it drops (no race appended), with what drives the steer's other pins."""
import re, sys
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(")
sdf = sys.argv[1]; label = sys.argv[2] if len(sys.argv) > 2 else sdf
ic = {}
for ln in open(sdf):
    if "INTERCONNECT" not in ln:
        continue
    m = RE_IC.search(ln)
    if m:
        s, d = m.group(1).replace("\\", ""), m.group(2).replace("\\", "")
        ic.setdefault(d, []).append(s)
re_steer = re.compile(r"^(?P<p>.*\.)(?P<st>ucond_br\d+)\.u\$LUT(?P<h>[56])/(?P<pin>A\d)$")
races = []; cands = []
for dst, srcs in ic.items():
    m = re_steer.match(dst)
    if not m:
        continue
    for src in srcs:
        ml = re.match(r"^(?P<L>.+)\.lat\.odd\.u/O6$", src)
        if not ml:
            continue
        L = ml.group("L")
        steer = dst.rpartition("/")[0]
        out_pin = "O6" if m.group("h") == "6" else "O5"
        n0 = len(races)
        sp, rl = steer + "/", re.compile(re.escape(L) + r"\.rdly\.chain\.g\[\d+\]\.u/O6$")
        for dst2, srcs2 in ic.items():
            if not dst2.startswith(sp) or dst2 == dst:
                continue
            for s2 in srcs2:
                j = s2.rpartition("/")[0]
                if "_j." not in j:
                    continue
                jp = j + "/"
                gl = [s3 for d3, ss in ic.items() if d3.startswith(jp) for s3 in ss if rl.match(s3)]
                if not gl:
                    continue
                races.append((steer, m.group("pin"), dst2.rpartition("/")[2], out_pin, L, j, gl[0]))
        cands.append((steer, m.group("pin"), L, len(races) - n0))
# other latch-fed LUT pins that are not ucond_br steers (the steer regex's reach)
other = {}
for dst, srcs in ic.items():
    for src in srcs:
        if re.match(r"^.+\.lat\.odd\.u/O6$", src) and "ucond_br" in dst and not re_steer.match(dst):
            other[dst] = src
drop = [c for c in cands if c[3] == 0]
print("ROUTE %s ic_dst %d steer_pins_latchfed %d races %d dropped %d steers_dropped %d other_condbr_pins %d" % (
    label, len(ic), len(cands), len(races), len(drop), len(set(c[0] for c in drop)), len(other)))
short = lambda s: s.replace("bridge_i.udut.", "")
for steer, cpin, L, _ in drop:
    sp = steer + "/"
    pins = sorted((d.rpartition("/")[2], [short(x) for x in ss]) for d, ss in ic.items() if d.startswith(sp))
    desc = []
    for p, ss in pins:
        if p == cpin:
            continue
        for s in ss:
            j = s.rpartition("/")[0]
            if "_j." in j:
                jin = sorted(short(x) for d3, xs in ic.items() if d3.startswith("bridge_i.udut." + j + "/") or d3.startswith(j + "/") for x in xs)
                desc.append("%s<-%s[join ins: %s]" % (p, s, ", ".join(jin)))
            else:
                desc.append("%s<-%s" % (p, s))
    hasline = any(d.startswith(L + ".rdly.chain.g[") for d in ic)
    print("DROP %s cond %s latch %s L_has_rdly_chain=%d | %s" % (short(steer), cpin, short(L), hasline, " ; ".join(desc)))
for d, s in sorted(other.items())[:20]:
    print("OTHER %s <- %s" % (short(d), short(s)))
# steers (ucond_br LUT5/LUT6 halves) with NO latch-fed pin: their condition reaches them some other way
cells = {}
for dst, srcs in ic.items():
    m = re_steer.match(dst)
    if m:
        cells.setdefault(dst.rpartition("/")[0], []).append((m.group("pin"), srcs))
nolat = {c: ps for c, ps in cells.items() if not any(re.match(r"^.+\.lat\.odd\.u/O6$", s) for _, ss in ps for s in ss)}
print("STEERS %s halves %d latchfed %d nolatch %d" % (label, len(cells), len(cells) - len(nolat), len(nolat)))
for c, ps in sorted(nolat.items()):
    print("NOLAT %s | %s" % (short(c), " ; ".join("%s<-%s" % (p, ",".join(short(s) for s in ss)) for p, ss in sorted(ps))))
