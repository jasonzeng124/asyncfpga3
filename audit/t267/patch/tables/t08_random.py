# random but deterministic per (p, m, RSEED): P(PASS) rises from 0 at 4500 to 1 at 5000, META 1 / 2 shifted up 40 / 80 ps;
# HANG for some failures. RSEED from the file name suffix (t08_random_<k>.py symlinks) or env HK_RSEED.
import hashlib, os
_s = os.environ.get("HK_RSEED", "0")
def v(p, m, gen):
    x = (p - 4500 - 40 * m) / 500.0
    h = int(hashlib.sha256(("%s/%d/%d/%d" % (_s, p, m, gen)).encode()).hexdigest()[:8], 16) / 2.0 ** 32
    if x >= 1 or (x > 0 and h < x): return "PASS"
    return "HANG" if h > 0.8 else "FAIL"
