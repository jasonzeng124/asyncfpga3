# (mb 1000) 1.5 and 2.0 x STA fail, 3.0 x passes; PASS iff p >= 2930, META 1 also FAILs at 2955
def v(p, m, gen):
    if m == 1 and p == 2955: return "FAIL"
    return "PASS" if p >= 2930 else "FAIL"
