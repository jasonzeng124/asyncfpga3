# verdicts from a sweep_sorted.tsv (env HK_TSV): v(p, m) = that row's verdict; a (p, m) the file lacks is logged to
# $HK_DIR/unknown and answered HK_UNKNOWN (default PASS)
import os
_t = {}
for l in open(os.environ["HK_TSV"]):
    f = l.rstrip("\n").split("\t")
    if len(f) > 2: _t[(int(f[0]), int(f[1]))] = f[2]
def v(p, m, gen):
    if (p, m) in _t: return _t[(p, m)] if _t[(p, m)] in ("PASS", "FAIL", "HANG") else "FAIL"
    open(os.path.join(os.environ["HK_DIR"], "unknown"), "a").write("%d %d\n" % (p, m))
    return os.environ.get("HK_UNKNOWN", "PASS")
