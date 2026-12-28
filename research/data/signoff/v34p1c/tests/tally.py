import re, sys
# tally.py unit_TAG.txt -- a block passes when a plain test exits 0 and a NEG test exits non-zero (its defect caught)
blocks, cur = [], None
for ln in open(sys.argv[1]):
    m = re.match(r"^\[(.*)\] \d\d:\d\d:\d\d", ln)
    if m: cur = [m.group(1), None]; blocks.append(cur); continue
    m = re.match(r"^exit (\S+)", ln)
    if m and cur: cur[1] = m.group(1)
ok = 0
for name, rc in blocks:
    neg = re.search(r"\bNEG\b", name) and "(with its NEG)" not in name
    good = (rc not in ("0", None)) if neg else rc == "0"
    ok += good
    print("%-4s %-55s exit %s" % ("ok" if good else "BAD", name, rc))
print("TOTAL %d/%d" % (ok, len(blocks)))
