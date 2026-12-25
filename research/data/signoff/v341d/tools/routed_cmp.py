#!/usr/bin/env python3
"""routed_cmp.py CONTROL_DIR ARM_DIR [LINE ...] -- one routed A/B (a v34 task's OUT directory each: result.txt, auto/).
Prints: the result fields side by side (status, clean, sign-off, kwin, GLS verdicts, area, sdf / fasm md5, codes,
nextpnr), the final sizes that differ (auto/sizes_final.vh) and the named LINEs, the largest lines of each arm, the
sizer's per-round lines (auto/sizer_<it>.txt) with the rounds both arms share byte-for-byte, and the seed files."""
import pathlib, re, sys

ctl, arm = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
want = [w.upper() for w in sys.argv[3:]]


def result(d):
    f = d / "result.txt"
    if not f.exists():
        return {}
    txt = f.read_text()
    main, _, suite = txt.partition("||")
    r = {}
    for tok in main.split():
        k, eq, v = tok.partition("=")
        if eq:
            r.setdefault(k, v)
    for tok in suite.split():
        k, eq, v = tok.partition("=")
        if eq:
            r.setdefault("suite." + k, v)
        elif tok in ("EQUIVALENT", "NOT_EQUIVALENT", "DIFFERENT") or tok.startswith("ffmux"):
            r.setdefault("suite." + tok.split("-")[0], tok)
    for kv in r.get("area", "").split(","):
        k, _, v = kv.partition(":")
        if k:
            r["area." + k] = v
    return r


def sizes(d):
    f = d / "auto" / "sizes_final.vh"
    s = {}
    if f.exists():
        for line in f.read_text().splitlines():
            m = re.match(r"`define BD_SZ_(\S+)\s+(\d+)", line)
            if m:
                s[m.group(1)] = int(m.group(2))
    return s


A, B = result(ctl), result(arm)
print(f"control {ctl}\narm     {arm}\n")
print(f"| field | control | arm |\n|---|---|---|")
for k in ("status", "clean", "rj", "so_slow", "so_fast", "rule", "it", "kwin_smax_ps", "verdict_smax", "kwin_meas_ps",
          "verdict_meas", "area.k_dline_lut", "area.k_lut", "area.k_slices", "area.dline_lut", "suite.P", "suite.bits",
          "suite.ffmux", "sdf", "fasm", "rule_code", "code_dirty", "flow_code", "flow_dirty", "nextpnr", "seed",
          "wall_s"):
    print(f"| {k} | {A.get(k, '-')} | {B.get(k, '-')} |")
for k in ("kwin_smax_ps", "kwin_meas_ps", "area.k_dline_lut"):
    try:
        a, b = int(A[k]), int(B[k])
        print(f"{k}: arm - control = {b - a:+d} ({100.0 * (b - a) / a:+.2f} %)")
    except (KeyError, ValueError, ZeroDivisionError):
        pass
SA, SB = sizes(ctl), sizes(arm)
print(f"\nsizes_final.vh: control {len(SA)} lines, arm {len(SB)} lines")
diff = sorted(k for k in set(SA) | set(SB) if SA.get(k) != SB.get(k))
print(f"lines whose final size differs: {len(diff)}")
for k in diff:
    print(f"  {k:<50} control {SA.get(k, '-'):>6}  arm {SB.get(k, '-'):>6}")
for w in want:
    hit = [k for k in set(SA) | set(SB) if k.endswith(w)]
    for k in hit:
        print(f"LINE {k}: control {SA.get(k, '-')} arm {SB.get(k, '-')}")
for name, S in (("control", SA), ("arm", SB)):
    top = sorted(S.items(), key=lambda kv: -kv[1])[:6]
    print(f"largest ({name}): " + ", ".join(f"{k} {v}" for k, v in top))
for it in range(0, 4):
    fa, fb = ctl / "auto" / f"sizer_{it}.txt", arm / "auto" / f"sizer_{it}.txt"
    if not (fa.exists() or fb.exists()):
        continue
    la = fa.read_text().splitlines() if fa.exists() else []
    lb = fb.read_text().splitlines() if fb.exists() else []
    strip = lambda s: re.sub(r" seconds [0-9.]+", "", s)
    same = 0
    for x, y in zip(la, lb):
        if strip(x) != strip(y):
            break
        same += 1
    print(f"\nsizer_{it}.txt: control {len(la)} rounds, arm {len(lb)} rounds; first {same} round line(s) equal "
          f"(seconds ignored)")
    for i in range(max(len(la), len(lb))):
        print(f"  c: {la[i] if i < len(la) else '-'}")
        print(f"  a: {lb[i] if i < len(lb) else '-'}")
for it in range(0, 4):
    fa, fb = ctl / "auto" / f"seed_{it}.txt", arm / "auto" / f"seed_{it}.txt"
    if fa.exists() or fb.exists():
        ra = fa.read_text().strip() if fa.exists() else "-"
        rb = fb.read_text().strip() if fb.exists() else "-"
        print(f"seed_{it}.txt: control {ra!r} arm {rb!r} {'same' if ra == rb else 'DIFFERENT'}")
