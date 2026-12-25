#!/usr/bin/env python3
# rev_lines.py RULEC_ROUND_CC RESEARCH_TREE -- m15pre check 5: the REV / REV34 entries compiled into npnr-m15's
# rulec_round.cc (read only) against RESEARCH_TREE's files (fnv1a64 as rulec_round.cc's, md5[:8] for the comment): which
# entries move, and the C++ lines to paste for REV[] and REV34[] at the landing (REV34_D keeps m14's values: the m14
# tree's refusal).  Reads only.
import hashlib, re, sys
src, tree = sys.argv[1], sys.argv[2]
def fnv(b):
    h = 0xcbf29ce484222325
    for c in b:
        h ^= c; h = (h * 0x100000001b3) & 0xffffffffffffffff
    return h
s = open(src).read()
def table(name):
    m = re.search(r"const RevFile %s\[\] = \{(.*?)\n\};" % re.escape(name), s, re.S)
    return re.findall(r'\{"([^"]+)", (0x[0-9a-f]+)ull\},\s*//\s*(\S+)', m.group(1)) if m else []
for name in ("REV", "REV34"):
    ent = table(name)
    print("## %s (%d entries in %s)" % (name, len(ent), src.split("/xilinx/")[-1]))
    moved = 0; out = []
    for p, h, md in ent:
        try:
            b = open(tree + "/" + p, "rb").read(); nh = "0x%016x" % fnv(b); nm = hashlib.md5(b).hexdigest()[:8]
        except OSError:
            nh, nm = "MISSING", "-"
        st = "same" if nh == h else "MOVES"
        moved += st == "MOVES"
        print("  %-42s %s (%s) -> %s (%s)  %s" % (p, h, md, nh, nm, st))
        ln = '    {"%s", %sull},' % (p, nh)
        out.append(ln.ljust(70) + "// %s%s" % (nm, " (moved: v34.1d)" if st == "MOVES" else ""))
    print("  %d of %d move.  C++ lines for %s[] at this tree:" % (moved, len(ent), name))
    print("\n".join(out))
