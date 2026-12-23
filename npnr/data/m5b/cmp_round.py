#!/usr/bin/env python3
"""cmp_round.py A_SIZER B_SIZER [--final A_HW B_HW] -- M5 (M5b: + ca/rule_<b>/verdict.tsv, research f095e385ee's verdict): the in-place sizer's rounds of two runs compared file by file.
A_SIZER / B_SIZER: NEXTPNR_SIZER_DIR of each run (r1, r2, ... and race_lines.txt).  Per round, byte for byte (each run's
own round dir in text replaced by "<RD>", as corner_audit names its route dir in sizes.vh headers): the step's outputs the
sizer and the flow read (chains.tsv, status.txt, sizes.vh, ca/rule/{sizes.vh,negative_sized.tsv}), the per-band proposal
files (ca/rule_<b>/{sizes.vh,negative_sized.tsv,lines.tsv}), the race files where either ran (race.txt, racek.txt,
race_pad.txt, specs/*), sizer.log, routed.json and arcs.tsv; then race_lines.txt and summary.txt (seconds stripped).
Not compared byte for byte (rulec's texts differ by design): report.txt, verify.txt (their rows: the 'verify rows' line).
Exit 0: all SAME; 1: a difference."""
import os, re, sys

A, B = sys.argv[1], sys.argv[2]
fin = sys.argv[sys.argv.index("--final") + 1:sys.argv.index("--final") + 3] if "--final" in sys.argv else None


def rd(p):
    return os.path.realpath(p)


def text(p, root):
    try:
        b = open(p, "rb").read()
    except FileNotFoundError:
        return None
    if root:
        b = b.replace(root.encode(), b"<RD>")
    if p.endswith(".json"):  # nextpnr's version string (git describe of the build): not the route
        b = re.sub(rb'\n  "creator": "[^"\n]*",\n', b'\n  "creator": "<nextpnr>",\n', b, count=1)
    return b


rounds = sorted({d for d in os.listdir(A) if re.fullmatch(r"r\d+", d)} | {d for d in os.listdir(B) if re.fullmatch(r"r\d+", d)},
                key=lambda d: int(d[1:]))
bad = 0
FILES = ["chains.tsv", "status.txt", "sizes.vh", "sizer.log", "ca/rule/sizes.vh", "ca/rule/negative_sized.tsv"] + \
        ["ca/rule_%s/%s" % (b, f) for b in ("0.20", "0.31") for f in ("sizes.vh", "negative_sized.tsv", "lines.tsv", "verdict.tsv")] + \
        ["race.txt", "racek.txt", "race_pad.txt", "routed.json", "arcs.tsv"]
order = 0
# routed.json is compared without its "creator" line (the nextpnr build's version string)
for r in rounds:
    ra, rb = os.path.join(A, r), os.path.join(B, r)
    out = []
    for f in FILES:
        ta, tb = text(os.path.join(ra, f), rd(ra)), text(os.path.join(rb, f), rd(rb))
        if ta is None and tb is None:
            continue
        if f == "arcs.tsv" and (ta is None or tb is None):
            ta = ta or text(os.path.join(ra, "ref_arcs.tsv"), None)
        if ta == tb:
            out.append("%s ==" % f)
        elif ta is not None and tb is not None and sorted(ta.splitlines()) == sorted(tb.splitlines()):
            out.append("%s DIFFERS (row order only)" % f)  # canonical vs CPython line order (the flow build)
            bad += 1
            order += 1
        elif (f.endswith("lines.tsv") and ta is not None and tb is not None and
              sorted(l.split(b"\t")[:3] for l in ta.splitlines()) == sorted(l.split(b"\t")[:3] for l in tb.splitlines())):
            # the flow build: canonical order, and its margins ('NN ps left') unrounded; macro / size / proposed the same
            out.append("%s DIFFERS (order / margins only; sizes and proposals same)" % f)
            bad += 1
            order += 1
        else:
            out.append("%s DIFFERS%s" % (f, "" if ta is not None and tb is not None else
                                          " (only in %s)" % ("A" if tb is None else "B")))
            bad += 1
    sa = sorted(os.listdir(os.path.join(ra, "specs"))) if os.path.isdir(os.path.join(ra, "specs")) else []
    sb = sorted(os.listdir(os.path.join(rb, "specs"))) if os.path.isdir(os.path.join(rb, "specs")) else []
    if sa or sb:
        same = sa == sb and all(text(os.path.join(ra, "specs", s), None) == text(os.path.join(rb, "specs", s), None) for s in sa)
        out.append("specs/ (%d) %s" % (len(sa), "==" if same else "DIFFERS"))
        bad += not same
    print("%s: %s" % (r, "; ".join(out)))
for f in ("race_lines.txt",):
    ta, tb = text(os.path.join(A, f), None), text(os.path.join(B, f), None)
    print("%s %s" % (f, "==" if ta == tb else "DIFFERS"))
    bad += ta != tb
sa, sb = [text(os.path.join(x, "summary.txt"), None) for x in (A, B)]
if sb is None and not os.path.exists(os.path.join(B, "r1", "sizer.log")) or (sb is None and sa is not None and
                                                                             os.path.exists(os.path.join(B, "r1", "rulec_round.out"))):
    print("summary.txt: not compared (an offline run: no nextpnr)")
else:
    sa, sb = [re.sub(rb" seconds \S+", b"", x or b"") for x in (sa, sb)]
    print("summary.txt (seconds stripped) %s" % ("==" if sa == sb else "DIFFERS"))
    bad += sa != sb
print("VERDICT %s (%d difference(s)%s)" % ("SAME" if bad == 0 else "DIFFERS", bad,
                                          ", %d of them lines.tsv order / margins only" % order if order else ""))
sys.exit(1 if bad else 0)
