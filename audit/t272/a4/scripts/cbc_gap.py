# For every MILP arm: each CBC solve's result line, objective and best bound -> the relative gap of time-limited solves
import tarfile, os, re, sys, collections
root = sys.argv[1]
out = open(sys.argv[2], "w")
out.write("kf\tarm\tsolve\tresult\tobjective\tbest_possible\trel_gap\n")
for kf in sorted(os.listdir(root)):
    for f in sorted(os.listdir(os.path.join(root, kf))):
        if not f.endswith(".tar.gz") or f == "om.tar.gz": continue
        a = f[:-7]
        try:
            t = tarfile.open(os.path.join(root, kf, f))
            for m in t.getmembers():
                if "cbc_output" in m.name and m.name.endswith(".log"):
                    s = t.extractfile(m).read().decode(errors="replace")
                    r = re.search(r"Result - (.*)", s)
                    o = re.search(r"Objective value:\s+(\S+)", s)
                    b = re.findall(r"best possible (\S+)", s)
                    lb = re.search(r"Lower bound:\s+(\S+)", s)
                    g = re.search(r"Gap:\s+(\S+)", s)
                    bp = lb.group(1) if lb else (b[-1] if b else "-")
                    out.write("%s\t%s\t%s\t%s\t%s\t%s\t%s\n" % (kf, a, os.path.basename(m.name), r.group(1).strip() if r else "-",
                              o.group(1) if o else "-", bp, g.group(1) if g else "-"))
        except Exception as e:
            out.write("%s\t%s\tERR\t%r\t-\t-\t-\n" % (kf, a, e))
