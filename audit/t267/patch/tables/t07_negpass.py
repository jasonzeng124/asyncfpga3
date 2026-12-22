# negative control passes: PASS iff p >= 4790 or p <= 2800 (0.5 x STA = 2760)
def v(p, m, gen): return "PASS" if p >= 4790 or p <= 2800 else "FAIL"
