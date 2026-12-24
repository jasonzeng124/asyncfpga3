# mkfixref.py REF RUNGDIR [RUN=VVPDIR ...] > NEWREF
#   REF with each judged rung's trims (RUNGDIR/<rung>.txt, as ladder.py wrote them; mkrung's fasm md5 must still equal
#   the reference's rungmd5) so gs_task.sh runs it without GS_LADDER; RUN=VVPDIR: that run's verdict / benchres taken
#   from a fresh vvp judge (VVPDIR/verdict.txt, VVPDIR/benchres.txt in gs_task.sh's form) instead of the reference's row
import hashlib, os, sys
ref, rd = sys.argv[1], sys.argv[2]
ov = dict(a.split("=", 1) for a in sys.argv[3:])
md5 = lambda p: hashlib.md5(open(p, "rb").read()).hexdigest()
out = []
for l in open(ref).read().splitlines():
    f = l.split(" ")
    if l.startswith("trims ") and f[2] == "NONE" and rd != "-":
        t = [x for x in open(os.path.join(rd, f[1] + ".txt")).read().split("\n") if x]
        out.append("trims %s %d" % (f[1], len(t))); out += ["trim %s %s" % (f[1], x) for x in t]; continue
    if l.startswith("run ") and f[1] in ov:
        d = ov[f[1]]; n = sum(1 for x in open(d + "/benchres.txt") if x.startswith("BENCHRES"))
        out.append("run %s verdict_md5 %s benchres_md5 %s benchres_lines %d" % (f[1], md5(d + "/verdict.txt"), md5(d + "/benchres.txt"), n)); continue
    if l.startswith("verdict ") and f[1] in ov:
        out.append("verdict %s %s" % (f[1], open(ov[f[1]] + "/verdict.txt").readline().rstrip("\n")[:160])); continue
    if l.startswith("# rows only"):
        out.append("# gen_x7: trims added from the source's ladder.txt (mkrung fasm md5 = rows.tsv's decides); runs from a fresh vvp: %s" % (" ".join(sorted(ov)) or "none"))
    out.append(l)
print("\n".join(out))
