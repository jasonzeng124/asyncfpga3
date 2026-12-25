#!/usr/bin/env python3
"""negmut.py NEG DIR -- one negative-control mutation of the rule port copy in DIR (check 2).  Each mirrors research's NEG:
  nohopmin  polf's walk: elem_arc only on a chain-forced element's hop on its forced polarity (test_v341d_rule polf_walk)
  nofprime  rule F' gives no rows (audit_fastrise = [])
  excuseall every None excused: reaches() finds nothing
  oldunesc  HEAD's unescape: every backslash dropped
  blind     polf NEG: the walk is shortest_to (no polarity)
  notap     polf NEG: every one-sided tap refused on both polarities
  nobinate  polf NEG: an arc missing from the unate map read as +1
  nomin     polf NEG: the forced element read at its own arc (m15: no hop at elem_arc)"""
import sys
neg, d = sys.argv[1], sys.argv[2]


def sub(f, a, b):
    p = d + "/" + f
    s = open(p).read()
    if s.count(a) != 1:
        sys.exit("%s: %d matches for %r" % (f, s.count(a), a[:80]))
    open(p, "w").write(s.replace(a, b))


HOP = "            ps_t v = t + (through ? elem_arc(d) : W[k]);\n            for (int i = 0; i < no; i++) {\n                bool r2 = outs[i];\n"
if neg == "nohopmin":
    sub("rulec_walk.cc", HOP, """            int fo = -1; // NEG nohopmin: polf's forced map (FASTFALL tap into the element: 1, FASTRISE: 0, which wins)
            if (through) {
                bool ff = false, fr = false;
                for (int q : g.ipins[inst])
                    for (int j = g.ioff[q]; j < g.ioff[q + 1]; j++) {
                        int kk = g.iarc[j];
                        ff |= !(g.amask[kk] & MASK_EARLY);
                        fr |= !(g.amask[kk] & MASK_FALL);
                    }
                fo = fr ? 0 : ff ? 1 : -1;
            }
            for (int i = 0; i < no; i++) {
                bool r2 = outs[i];
                ps_t v = t + ((through && fo == (int)r2) ? elem_arc(d) : W[k]);
""")
elif neg == "nofprime":
    sub("rulec_ctx.h", "    void rule_fprime()\n    {\n", "    void rule_fprime()\n    {\n        return; // NEG nofprime\n")
elif neg == "excuseall":
    sub("rulec_walk.cc", "bool reaches(const Graph &g, int start, int target)\n{\n",
        "bool reaches(const Graph &g, int start, int target)\n{\n    return false; // NEG excuseall\n")
elif neg == "oldunesc":
    sub("rulec_graph.cc", "        if (s[i] == '\\\\' && i + 1 < s.size() && s[i + 1] != '\\n')\n            o += s[++i];\n",
        "        if (s[i] == '\\\\') // NEG oldunesc: every backslash dropped\n            continue;\n")
elif neg == "blind":
    sub("rulec_walk.cc", "    if (limited)\n        *limited = false;\n    // states 2 p + rise;",
        "    return shortest_to(g, W, start, target, limit / 2, limited); // NEG blind\n    if (limited)\n        *limited = false;\n    // states 2 p + rise;")
elif neg == "notap":
    sub("rulec_walk.cc", "            if (!(g.amask[k] & skip))\n                continue;\n",
        "            if (!(g.amask[k] & MASK_EARLY) || !(g.amask[k] & MASK_FALL)) // NEG notap\n                continue;\n            (void)skip;\n")
elif neg == "nobinate":
    sub("rulec_walk.cc", "                else {\n                    outs[no++] = r;\n                    outs[no++] = !r;\n                }\n",
        "                else // NEG nobinate\n                    outs[no++] = r;\n")
elif neg == "nomin":
    sub("rulec_walk.cc", "ps_t v = t + (through ? elem_arc(d) : W[k]);", "ps_t v = t + W[k]; // NEG nomin")
else:
    sys.exit("unknown NEG " + neg)
print("mutated: " + neg)
