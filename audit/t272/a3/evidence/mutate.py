"""mutate.py SRC DST VARIANT -- a broken copy of research's judge38.py for one NEG (each edit must apply exactly once)."""
import sys
src, dst, v = sys.argv[1:]
s = open(src).read()
E = {
  "real": [],
  # n1-like (research's own NEG): arrays never compared
  "noarrays": [("                if nd:\n", "                if False:  # NEG noarrays\n")],
  # always PASS (prints PASS, exits 0, compares nothing)
  "alwayspass": [("    v = \"PASS\" if not bad and nrun == len(exp) else \"FAIL\"\n", "    bad = []; v = \"PASS\"  # NEG alwayspass\n")],
  # only the FIRST array that has an expected file is compared (the rest silently skipped)
  "firstarray": [("                if not os.path.exists(ef):\n                    continue\n",
                  "                if not os.path.exists(ef):\n                    continue\n                if not first:\n                    continue  # NEG firstarray\n")],
  # arrays compared on call 0 only
  "call0arrays": [("        if dn == \"DONE\" and geo:\n", "        if dn == \"DONE\" and geo and j == 0:  # NEG call0arrays\n")],
  # only the first 2 elements of each array compared
  "prefix2": [("                nd = [i for i in range(len(want)) if", "                nd = [i for i in range(min(2, len(want))) if")],
  # the cycle count never compared
  "nocycles": [("        if dn == \"DONE\" and int(cyc) != estc[j]:\n", "        if False:  # NEG nocycles\n")],
}[v]
for a, b in E:
    assert s.count(a) == 1, (v, a, s.count(a))
    s = s.replace(a, b)
open(dst, "w").write(s)
