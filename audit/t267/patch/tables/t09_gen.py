# route-dependent: gen 0 = t03_meta12; gen 1 (another route) PASS iff p >= 4700 at every META
def v(p, m, gen):
    if gen == 1: return "PASS" if p >= 4700 else "FAIL"
    if m == 0: return "PASS" if p >= 4600 else "FAIL"
    if m == 1: return "PASS" if p >= 4700 else "FAIL"
    return "PASS" if p >= 4760 and p != 4815 else "FAIL"
