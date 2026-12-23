# independent extraction of every MILP arm: kf, arm, tar mtime, line.txt, md5(hw.mlir)
import os, sys, tarfile, hashlib, time
root = sys.argv[1]
out = open(sys.argv[2], "w")
for kf in sorted(os.listdir(root)):
    d = os.path.join(root, kf)
    if not os.path.isdir(d):
        continue
    for f in sorted(os.listdir(d)):
        if not f.endswith(".tar.gz"):
            out.write("%s\t%s\tNONTAR\t-\t-\t-\n" % (kf, f)); continue
        a = f[:-7]
        p = os.path.join(d, f)
        mt = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime(os.path.getmtime(p)))
        try:
            t = tarfile.open(p)
            names = set(t.getnames())
            line = t.extractfile(a + "/line.txt").read().decode().strip().replace("\t", " ") if a + "/line.txt" in names else "NO-LINE"
            hw = hashlib.md5(t.extractfile(a + "/hw.mlir").read()).hexdigest() if a + "/hw.mlir" in names else "-"
        except Exception as e:
            line, hw = "TAR-ERROR " + repr(e)[:100], "-"
        out.write("%s\t%s\t%s\t%s\t%s\n" % (kf, a, mt, hw, line))
