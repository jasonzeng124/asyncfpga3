# (mb 1000) 2.0 x STA passes at META 0 (PASS iff p >= 1880 at META 0); every META 1 run FAILs:
# "no period passed at every META_SEED" exit
def v(p, m, gen):
    if m >= 1: return "FAIL"
    return "PASS" if p >= 1880 else "FAIL"
