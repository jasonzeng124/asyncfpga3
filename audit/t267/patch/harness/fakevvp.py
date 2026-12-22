import os, sys, runpy
p, m, mo = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
vt = runpy.run_path(os.environ["HK_VT"])
v = vt["v"](p, m, int(os.environ.get("HK_GEN", "0")))
exp = open("../vec.exp").read().split()
n = len(exp)
out = []
for j in range(n):
    res = exp[j]
    dn = "DONE"
    if v == "FAIL" and j == 0:
        res = "%08x" % (int(exp[j], 16) ^ 1)
    if v == "HANG" and j == 1:
        dn = "HANG"
    out.append("DYNRES call=%d fclk_ps=%d args=%d result=%s cycles=%d status=0 echo=ok %s" % (j, p, j, res, 10 + j, dn))
    if dn == "HANG":
        break
ab = 1 if v == "HANG" else 0
out.append("DYNSUMMARY calls=%d hang=%d echo_bad=0 fclk_ps=%d t_end=1 aborted=%d ran=%d" % (len(out), ab, p, ab, len(out)))
print("\n".join(out))
os.makedirs(mo, exist_ok=True)
