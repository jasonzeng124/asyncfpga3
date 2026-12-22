# non-monotone (META-independent): PASS iff p >= 4790, plus isolated FAIL at 5190 (a ladder point above the true edge)
# and isolated PASSes below: 4630, 4520, 4300-4400 (passes below FIRST_FAIL)
def v(p, m, gen):
    if p == 5190: return "FAIL"
    if p >= 4790 or p in (4630, 4520) or 4300 <= p <= 4400: return "PASS"
    return "FAIL"
