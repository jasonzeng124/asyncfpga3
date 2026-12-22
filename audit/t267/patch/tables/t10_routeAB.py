# two routes of one kernel: gen 0 (route A) PASS iff p >= 4790; gen 1 (route B, rebuilt) PASS iff p >= 5000
def v(p, m, gen): return "PASS" if p >= (4790 if gen == 0 else 5000) else "FAIL"
