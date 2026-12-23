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
  # T273 rr: the judge skips the check past the array (exp38.py's canary) -- a judge defect no coverage re-judge targets
  "nocanary": [("                    if hasin:   #", "                    if False:   # NEG nocanary")],
  # T273 rr: the judge ignores call 0 entirely (a warm-up off-by-one)
  "skipcall0": [("        e = exp[j]\n", "        if j == 0:\n            continue  # NEG skipcall0\n        e = exp[j]\n")],
  # T273 rr: the judge compares only the last call
  "lastcall": [("        e = exp[j]\n", "        if j != len(rows) - 1:\n            continue  # NEG lastcall\n        e = exp[j]\n")],
  # T273 rr: the judge compares a call's result on bits 15:0 only
  "res16": [("        if dn == \"DONE\" and e is not None and r != e:\n",
             "        if dn == \"DONE\" and e is not None and (r is None or (r ^ e) & 0xFFFF):  # NEG res16\n")],
  # T273 rr: the judge compares array words on bits 15:0 only (slice 1 never read)
  "lo16": [("                for k in range((int(ew) + 15) // 16):\n", "                for k in range(1):  # NEG lo16\n")],
}[v]
for a, b in E:
    assert s.count(a) == 1, (v, a, s.count(a))
    s = s.replace(a, b)
open(dst, "w").write(s)
