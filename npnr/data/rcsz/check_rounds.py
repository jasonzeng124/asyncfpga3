#!/usr/bin/env python3
"""check_rounds.py A B [B_PNR_LOG] -- M1b's per-round check of two in-place sizer runs (sizer dirs A, B: r1..rN).

A: the baseline (tc/rc, research's size_step.sh unchanged: xray_delay.py ran each round and the step deleted xray.sdf).
B: the run under test (tc/rcsz: nextpnr wrote xray.sdf / arcs.tsv / xray.log in-process; NEXTPNR_SIZER_XRAY_KEEP=1 kept
   a hard link xray.inproc.sdf; NEXTPNR_SIZER_SDF=1 kept nextpnr.sdf).
Per round: xray_delay.py (v29 = claude/research, unchanged; timed) re-run on A's routed.json + nextpnr.sdf -> A/rN/ref_*
(once; its arcs.tsv must equal the one A's own round wrote); then routed.json / nextpnr.sdf / chains.tsv / status.txt of
A and B (cmp), B's in-process xray.sdf + arcs.tsv against the reference (cmp), the stats lines of B's xray.log against
the reference's; where B's routed.json or nextpnr.sdf differ from A's, xray_delay.py on B's own files as B's reference.
Then summary.txt (seconds excepted) and chains_final.tsv.  B_PNR_LOG: B's nextpnr log, for its per-round in-process
times.  Prints a table and a verdict line.
"""
import filecmp, os, re, subprocess, sys, time

HOME = os.path.expanduser("~")
D = os.path.join(HOME, "dev2/proj/afpga-npnr")
XD = os.path.join(D, "wt/v29/cells/gls/fid/xray_delay.py")
TC = os.path.join(HOME, "dev2/lib/fpgatoolchain")


def xray(routed, sdf, out_sdf, out_arcs, out_log):
    env = dict(os.environ, PYTHONPATH=os.path.join(TC, "openxc7-src/prjxray"))
    t0 = time.time()
    with open(out_log, "w") as lf:
        rc = subprocess.call(["nice", "-n", "10", sys.executable, XD, "--routed", routed, "--sdf", sdf, "--out",
                              out_sdf, "--arcs", out_arcs], stderr=lf, stdout=lf, env=env)
    return rc, time.time() - t0


def stats(fn):
    """xray.log's result lines: the INTERCONNECT line without its time, the stats lines (not the node-model lines)"""
    out = []
    for l in open(fn):
        if "node model" in l or "nodes in" in l:
            continue
        if l.startswith("xray_delay: INTERCONNECT"):
            l = re.sub(r", \d+ s$", ", <t> s", l.rstrip("\n")) + "\n"
        out.append(l)
    return out


def same(a, b):
    return os.path.exists(a) and os.path.exists(b) and filecmp.cmp(a, b, shallow=False)


def rounds(d):
    return sorted(int(x[1:]) for x in os.listdir(d) if re.fullmatch(r"r\d+", x))


def summary(fn):
    return [re.sub(r" seconds [0-9.e+-]+", "", l) for l in open(fn)] if os.path.exists(fn) else None


def main():
    A, B = sys.argv[1], sys.argv[2]
    plog = sys.argv[3] if len(sys.argv) > 3 else None
    inproc = {}
    if plog and os.path.exists(plog):
        for l in open(plog, errors="replace"):
            m = re.search(r"sizer: round (\d+): xray in-process \(([^)]*)\): .*RC trees: (\d+) rebuilt, (\d+) reused\); "
                          r"pass ([0-9.]+)s \(CPU ([0-9.]+)s\), files ([0-9.]+)s, total ([0-9.]+)s", l)
            if m:
                inproc[int(m.group(1))] = m.groups()[1:]
            m = re.search(r"sizer: round (\d+): xray check: (.*)", l)
            if m:
                inproc.setdefault("check", {})[int(m.group(1))] = m.group(2)
    ok = True
    ra, rb = rounds(A), rounds(B)
    print(f"A {A}\nB {B}\nrounds A {ra} B {rb}")
    if ra != rb:
        ok = False
        print("ROUNDS DIFFER")
    hdr = ("round", "routed.json", "nextpnr.sdf", "A arcs==ref", "B xray.sdf==ref", "B arcs==ref", "B stats==ref",
           "chains", "status", "py s", "C++ s (trees rebuilt/reused)", "check")
    print("\t".join(hdr))
    tot_py = tot_c = 0.0
    for r in sorted(set(ra) | set(rb)):
        a, b = os.path.join(A, f"r{r}"), os.path.join(B, f"r{r}")
        row = [str(r)]
        ref = os.path.join(a, "ref_xray.sdf")
        if not os.path.exists(os.path.join(a, "ref.done")):
            rc, t = xray(os.path.join(a, "routed.json"), os.path.join(a, "nextpnr.sdf"), ref,
                         os.path.join(a, "ref_arcs.tsv"), os.path.join(a, "ref_xray.log"))
            open(os.path.join(a, "ref.done"), "w").write(f"rc {rc} seconds {t:.2f}\n")
        rc, t = open(os.path.join(a, "ref.done")).read().split()[1::2]
        t = float(t)
        rj = same(os.path.join(a, "routed.json"), os.path.join(b, "routed.json"))
        ns = os.path.join(b, "nextpnr.sdf")
        nsd = same(os.path.join(a, "nextpnr.sdf"), ns) if os.path.exists(ns) else None
        row += ["==" if rj else "DIFF", "-" if nsd is None else ("==" if nsd else "DIFF")]
        rref, rarcs, rlog = ref, os.path.join(a, "ref_arcs.tsv"), os.path.join(a, "ref_xray.log")
        a_own = same(os.path.join(a, "arcs.tsv"), rarcs)
        row.append("==" if a_own else "DIFF")
        if not rj or nsd is False:
            # B's route differs: B's own reference
            rref, rarcs, rlog = (os.path.join(b, x) for x in ("ref_xray.sdf", "ref_arcs.tsv", "ref_xray.log"))
            if os.path.exists(ns):
                xray(os.path.join(b, "routed.json"), ns, rref, rarcs, rlog)
        bx = os.path.join(b, "xray.inproc.sdf")
        if not os.path.exists(bx):
            bx = os.path.join(b, "xray.sdf")
        bs, ba = same(bx, rref), same(os.path.join(b, "arcs.tsv"), rarcs)
        bl = os.path.exists(os.path.join(b, "xray.log")) and os.path.exists(rlog) and \
            stats(os.path.join(b, "xray.log")) == stats(rlog)
        ch = same(os.path.join(a, "chains.tsv"), os.path.join(b, "chains.tsv"))
        st = same(os.path.join(a, "status.txt"), os.path.join(b, "status.txt"))
        row += ["==" if x else "DIFF" for x in (bs, ba, bl, ch, st)]
        ip = inproc.get(r)
        row += [f"{t:.1f}", f"{float(ip[6]):.2f} ({ip[1]}/{ip[2]})" if ip else "-"]
        chk = inproc.get("check", {}).get(r)
        row.append("all ==" if chk and "DIFFERS" not in chk else (chk or "-"))
        print("\t".join(row))
        ok = ok and rj and a_own and bs and ba and bl and ch and st and nsd is not False and \
            not (chk and "DIFFERS" in chk)
        tot_py += t
        tot_c += float(ip[6]) if ip else 0
    sa, sb = summary(os.path.join(A, "summary.txt")), summary(os.path.join(B, "summary.txt"))
    print("summary.txt (seconds excepted):", "==" if sa == sb else "DIFF")
    cf = same(os.path.join(A, "chains_final.tsv"), os.path.join(B, "chains_final.tsv"))
    print("chains_final.tsv:", "==" if cf else "DIFF")
    ok = ok and sa == sb and cf
    print(f"xray per build: xray_delay.py {tot_py:.1f} s (re-run, load {os.getloadavg()[0]:.1f}), in-process {tot_c:.2f} s")
    print("VERDICT:", "SAME" if ok else "DIFFERS")


if __name__ == "__main__":
    main()
