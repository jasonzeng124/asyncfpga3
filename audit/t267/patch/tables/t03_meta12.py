# failures only at META 1 / 2: META 0 PASS iff p >= 4600; META 1 iff p >= 4700; META 2 iff p >= 4760 and p != 4815
# (several refinement iterations, each moving EDGE up because of a later META)
def v(p, m, gen):
    if m == 0: return "PASS" if p >= 4600 else "FAIL"
    if m == 1: return "PASS" if p >= 4700 else "FAIL"
    return "PASS" if p >= 4760 and p != 4815 else "FAIL"
