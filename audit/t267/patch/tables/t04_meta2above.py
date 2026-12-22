# failures above the edge only at META 2: META 0/1 PASS iff p >= 4790; META 2 also FAILs at 6070, 5080 (ladder points, never
# run at META 2) and 4840 (inside a refinement window)
def v(p, m, gen):
    if m == 2 and p in (6070, 5080, 4840): return "FAIL"
    return "PASS" if p >= 4790 else "FAIL"
