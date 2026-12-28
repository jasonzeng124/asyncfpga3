"""mscheck.py OLD_RACE_MC NEW_RACE_MC ROUTED ARCS N SPEC... -- every margin (ms before the sort) of OLD and NEW, bit for bit,
and their stdout and sys.exit message, per spec (each race_mc.py's main() run here, its margins captured at ms.sort());
prints one line per spec and a total (diff=0: every spec SAME). A spec both reject with the same message is SAME.
(research/data/speed/unseen/racefind/: race_find in-process, helper racefind 2026-12-22)"""
import contextlib, io, struct, sys, time
old_src, new_src = open(sys.argv[1]).read(), open(sys.argv[2]).read()
hook = "    ms.sort()\n"
assert old_src.count(hook) == 1 and new_src.count(hook) == 1
def mod(src, name):
    g = {"__name__": name}
    exec(compile(src.replace(hook, "    MS_OUT.append(list(ms))\n" + hook), name, "exec"), g)
    g["MS_OUT"] = []
    return g
O, Nw = mod(old_src, "old"), mod(new_src, "new")
rj, tsv, n = sys.argv[3], sys.argv[4], sys.argv[5]; SPECS = sys.argv[6:]
bad = 0; to = tn = 0.0; npts = 0
for spec in SPECS:
    outs = []
    for g in (O, Nw):
        g["MS_OUT"].clear(); buf = io.StringIO(); t0 = time.process_time()
        sys.argv = ["race_mc.py", rj, tsv, spec, n]
        try:
            with contextlib.redirect_stdout(buf):
                g["main"]()
            err = ""
        except SystemExit as e:
            err = str(e.code)
        dt = time.process_time() - t0
        outs.append((buf.getvalue(), err, [struct.pack("<d", x) for x in (g["MS_OUT"][0] if g["MS_OUT"] else [])], dt))
    (so, eo, mo, dto), (sn, en, mn, dtn) = outs
    ok = so == sn and eo == en and mo == mn and (len(mo) == int(n) or (eo != "" and not mo))
    bad += not ok; to += dto; tn += dtn; npts += len(mo)
    print("%s %s points=%d old %.2fs new %.2fs" % ("SAME" if ok else "DIFF", spec.rsplit("/", 1)[-1], len(mo), dto, dtn))
print("TOTAL specs=%d diff=%d points=%d cpu old %.1f new %.1f ratio %.3f" % (len(SPECS), bad, npts, to, tn, tn / to if to else 0))
