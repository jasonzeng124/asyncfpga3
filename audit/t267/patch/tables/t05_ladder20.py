# (mb 1000) ladder A fails at 1.5 x STA: 2.0 x passes; PASS iff p >= 1880
def v(p, m, gen): return "PASS" if p >= 1880 else "FAIL"
