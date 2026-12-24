#!/usr/bin/env python3
"""rp_cmp.py RPDIR ROUND [LANE_ROUND_DIR ...] -- lfsr helper: compare one replayed round (scratch/lfsr/rp.sh's output) file by
file: (a) step = research's size_step.sh, (a) ref = its commands through so_dump.py, (b) rnd_c = rulec_round_compat,
(c) rnd_F = rulec_round, and any lane round dirs given (the in-process round's own files), on: status.txt, chains.tsv,
per corner verdict.tsv / sizes.vh (defines) / negative_sized.tsv / lines.tsv (the proposal per line), the merge
(rule/sizes.vh defines, rule/negative_sized.tsv), the dip gate (round-common dip.tsv after the round), race files.
Then per corner the standalone sign-off (cx_a = compat semantics, cx_F = flow) against ref: lines.tsv, verdict.tsv,
sizes.vh, negative_sized.tsv.  Prints SAME / DIFFER and the first differing lines."""
import os, re, sys, hashlib

rp, I = sys.argv[1], sys.argv[2]
lanes = sys.argv[3:]


def rd(p):
    try:
        return open(p, encoding="utf-8", errors="replace").read()
    except OSError:
        return None


def defines(t):
    if t is None:
        return None
    out = []
    for l in t.splitlines():
        if l.startswith("`define"):
            f = l.split()
            out.append(" ".join(f[:3]))
    return "\n".join(sorted(out))


def merged_defines(t):
    # rule/sizes.vh: names may carry a rule_ prefix in comments; compare macro and value only
    return defines(t)


# each "way": name -> (round dir, ca dir, round-common dir)
ways = {
    "step": (f"{rp}/step/ST/r{I}", f"{rp}/step/ST/r{I}/ca", f"{rp}/step/ST"),
    "ref": (f"{rp}/ref", f"{rp}/ref", f"{rp}/ref"),
    "rnd_c": (f"{rp}/rnd_c/ST/r{I}", f"{rp}/rnd_c/ST/r{I}/ca", f"{rp}/rnd_c/ST"),
    "rnd_F": (f"{rp}/rnd_F/ST/r{I}", f"{rp}/rnd_F/ST/r{I}/ca", f"{rp}/rnd_F/ST"),
}
for k, l in enumerate(lanes):
    ways["lane%d" % k if len(lanes) > 1 else "lane"] = (l, f"{l}/ca", os.path.dirname(l.rstrip("/")))

items = [("status.txt", lambda w: rd(f"{w[0]}/status.txt")),
         ("chains.tsv", lambda w: rd(f"{w[0]}/chains.tsv"))]
for c in ("slow", "fast"):
    items += [(f"rule_{c}/verdict.tsv", lambda w, c=c: rd(f"{w[1]}/rule_{c}/verdict.tsv")),
              (f"rule_{c}/sizes.vh", lambda w, c=c: defines(rd(f"{w[1]}/rule_{c}/sizes.vh"))),
              (f"rule_{c}/negative_sized.tsv", lambda w, c=c: rd(f"{w[1]}/rule_{c}/negative_sized.tsv")),
              (f"rule_{c}/lines.tsv", lambda w, c=c: rd(f"{w[1]}/rule_{c}/lines.tsv"))]
items += [("rule/sizes.vh (merged)", lambda w: merged_defines(rd(f"{w[1]}/rule/sizes.vh"))),
          ("rule/negative_sized.tsv (final)", lambda w: rd(f"{w[1]}/rule/negative_sized.tsv")),
          ("dip.tsv (after)", lambda w: rd(f"{w[2]}/dip.tsv")),
          ("race_lines.txt (after)", lambda w: rd(f"{w[2]}/race_lines.txt"))]


def show_diff(a, b, n=8):
    al, bl = (a or "").splitlines(), (b or "").splitlines()
    sa, sb = set(al), set(bl)
    out = [" - " + l for l in al if l not in sb][:n] + [" + " + l for l in bl if l not in sa][:n]
    return out


base = "ref"
print(f"== {rp} round {I}: every way against ref ({base} = research's commands through so_dump.py)")
for name, f in items:
    vals = {w: f(p) for w, p in ways.items()}
    b = vals[base]
    row = []
    for w, v in vals.items():
        if w == base:
            continue
        if v is None and b is None:
            row.append(f"{w} -")
        elif v is None:
            row.append(f"{w} MISSING")
        elif b is None:
            row.append(f"{w} (ref missing)")
        else:
            row.append(f"{w} {'SAME' if v == b else 'DIFFER'}")
    h = hashlib.md5((b or "").encode()).hexdigest()[:8] if b is not None else "-"
    extra = ""
    if name == "status.txt":
        extra = " | " + "; ".join(f"{w}: {(v or '-').strip()}" for w, v in vals.items())
    print(f"  {name:34s} ref {h}  " + "  ".join(row) + extra)
    for w, v in vals.items():
        if w != base and v is not None and b is not None and v != b and name not in ("status.txt",):
            for l in show_diff(b, v):
                print(f"      [{w}] {l[:300]}")

print(f"== {rp} round {I}: the standalone sign-off per corner (cx_a compat semantics, cx_F flow) against ref")
for c in ("slow", "fast"):
    for fn in ("verdict.tsv", "sizes.vh", "negative_sized.tsv", "lines.tsv"):
        b = rd(f"{rp}/ref/rule_{c}/{fn}")
        if fn == "sizes.vh":
            b = defines(b)
        row = []
        for tag in ("a", "F"):
            v = rd(f"{rp}/cx_{tag}_{c}/{fn}")
            if fn == "sizes.vh":
                v = defines(v)
            row.append(f"cx_{tag} {'MISSING' if v is None else ('SAME' if v == b else 'DIFFER')}")
        print(f"  {c} {fn:20s} " + "  ".join(row))
        for tag in ("a", "F"):
            v = rd(f"{rp}/cx_{tag}_{c}/{fn}")
            if fn == "sizes.vh":
                v = defines(v)
            if v is not None and b is not None and v != b:
                for l in show_diff(b, v):
                    print(f"      [cx_{tag}] {l[:300]}")
