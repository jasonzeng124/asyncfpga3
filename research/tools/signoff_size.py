#!/usr/bin/env python3
"""signoff_size.py ROUTE_DIR --corner slow|fast --out DIR [--xray SDF] [corner_audit options] -- THE SIZING RULE at one
corner of the sign-off (PROGRAM 4.1: "measure what sign-off costs our lines, then make it the sizing rule's target: what
ships is what is signed off"; 5 item 2). research/tools/auto/auto_size.sh's rule() and research/tools/inplace/
size_step.sh run it at both corners, SLOW and FAST, and merge the two proposals per line by the max (merge_rules.py), as
they merged the two bands before.

What it is: corner_audit.py's own sizing (CA_SIZERULE: each line as short as its constraints allow, a short constraint
padded on its knob, every proposal re-verified on the route), with every constraint measured as the corner sign-off
(research/tools/signoff_audit.py) measures it -- one computation, not a copy:
  * the walks: install_twin -- every must-be-LATER leg (a shortest walk, a direct arc_later read) on the corner's MIN
    arcs, every must-be-EARLIER leg (a longest walk) on its MAX arcs, by side, never by cell class (corner_audit's
    soak.sdf is the corner's MAX, nothing banded);
  * no residual guard: --guard-lo 1 --guard-hi 1 --a-frac 0 --a-min 0, rule B's BD_RAM_GUARD_PS 0, rule C's clock-to-out
    read at the corner's MAX (signoff_audit.ram_tco);
  * VARIANT (b), formal A113 Q-S2's sound form: every row's margin in every audit run (the base run, each line's
    sensitivity run, each verify) is signoff_audit.b_value() of that run -- the bridge credit (a shared arc every path
    from the launch to both pins crosses) on rule E (skew's divergence point), tighten.check() rows (A / B) and the in-net
    split past a bridge; rule C / Ch / S per start X-relative where a node X dominates both pins (A114 F1), else the
    bridge credit; rule J from arb_fork at the corner's MIN (early) and MAX (late) with its shared-route estimate; every
    other row (F, H, I, K, L, A' / A'm / A'j) credit 0. So the sizer pads a row exactly as far as the verdict needs it,
    and shortens a line only while every row it is on still passes this corner's sign-off (the other corner's run
    checks the other corner; the in-place loop ships a route only when both corners are clean on it as built).
Lines on both legs of a row (rule F's chain, an E row's fork-out line on both sides) need nothing special: their
sensitivity run (the line zeroed) RAISES such a row's margin (it loses MAX - MIN per element), so the row is not on the
line and the line is never padded for it (what CA_PAD_STALL_PS only caught at slope 0).

Every audit run is in one process tree (CA_FAST's base run, every later run a fork of it): the twin, T_CO and the base
run's rule J at MIN and in-net credits are installed once and inherited. --cut / --drop-inst / --osc (subprocess runs)
are refused. ca_fast memoizes rule E's per-gate composite (and some of tighten's measurements): a forked run that
reuses a row did not replay it, so every CRPR record of the base run is inherited by the forks and kept beside theirs --
rule E's keyed by launch, request pin and select pin (checked against the row's tc), check() records counted
once when identical (research/data/signoff/sosize/tests/test_fork_eq.py: a forked scaled run equals a fresh unmemoized
one, row for row). Writes corner_audit's files into DIR plus signoff_rows.tsv (the base run: per row (a), (b), the
credit and how) and signoff.txt (the corner, T_CO, MIN-map misses, in-net pairs)."""
import argparse, collections, contextlib, csv, io, json, os, pathlib, shutil, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(REPO / "cells" / "verify"))
import signoff_audit as SO  # noqa: E402

ST = {"installed": False, "base": False, "arb_min": {}, "arb_max": {}, "ncr": {}, "net_note": "not run", "dip": {}}


def b_apply(out, prefix):
    """every row's margin in `out` (one corner_audit.worker run under the twin) -> variant (b), in place; the (a) value
    and how the credit was found are kept beside it (so_a, so_how)"""
    chk = collections.defaultdict(list)
    for c in SO.CR["check"]:
        chk[c[3]].append(c)
    ecr = {tuple(k): tuple(v) for k, v in SO.CR["E"].items()}
    for k, c in out["constraints"].items():
        va, vb, cred, how = SO.b_value(k, c, c, c["margin"], ecr, chk, SO.CR["C"], ST["ncr"], ST["arb_min"],
                                       ST["arb_max"], prefix)
        if vb is None:          # rule J not read at both sides of the corner: not measured, so it gates (fail closed)
            c["so_a"], c["so_how"] = va, "J: not resolved at the corner's MIN and MAX (not measured: -1)"
            c["margin"] = -1
            continue
        c["so_a"], c["so_b"], c["so_how"] = va, int(vb), how
        c["margin"] = int(vb) - ST["dip"].get(k, 0)
        if k in ST["dip"]:          # the join dip (--dip, the previous round's): B gates on (b) - dip, so the sizer pads
            c["so_how"] = how + "; minus the join dip %d ps (previous round)" % ST["dip"][k]     # for it


def net_credits(rj, out_dir, prjxray):
    """signoff_audit main()'s in-net split, on the base run's candidate pairs -> {key: {corner: ps}} (or {} + why)"""
    allc = set()
    for k, e in SO.CR["E"].items():
        if e[3] and e[4] and e[5] and e[4] != e[5]:
            allc.add((e[3], e[4], e[5]))
    for c in SO.CR["check"]:                # every replayed pair's too (A117: b_value takes the pair minimum)
        allc.update(SO.check_triples(c))
    if not allc:
        return {}, "no candidate pair"
    cp, op = out_dir / "netsplit_cands.json", out_dir / "netsplit.json"
    cp.write_text(json.dumps(sorted(allc)))
    r = subprocess.run([sys.executable, str(HERE / "signoff_netsplit.py"), str(rj), str(cp), str(op)],
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                       env={**os.environ, "PYTHONPATH": prjxray})
    if r.returncode != 0:       # no in-net credit (the pessimistic split): stricter than the verdict, never looser
        return {}, "FAILED (credit 0): " + (r.stderr.strip().splitlines() or ["?"])[-1][:160]
    return json.loads(op.read_text()), "%d pair(s)" % len(allc)


VARIANT = "b"       # the A/B arm's define: "a" sizes on variant (a), no CRPR credit (the NEG of tests/test_target.sh)


def install(rd, corner, out_dir, xsdf, prjxray, pre):
    """corner_audit with the sign-off's walks and (b) margins in every run (see the docstring) -> the corner_audit
    module, its worker wrapped; corner_audit.main() (the sizer) or corner_audit.run_worker() (one run) may follow"""
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    out_dir.mkdir(parents=True, exist_ok=True)
    lo, hi = SO.CORNERS[corner]
    smin, smax = out_dir / "signoff_min.sdf", out_dir / "signoff_max.sdf"
    nw = SO.write_corner(xsdf, smin, lo, lo) + SO.write_corner(xsdf, smax, hi, hi)
    ST["swapped"] = sum(v for k, v in nw.items() if k.startswith("swapped_")) // 2     # (counted in each of the 2 SDFs)
    t_co = SO.ram_tco(smax)
    jm = out_dir / "signoff_min_routed.json"        # arb_fork reads <sdf stem>_routed.json beside the SDF it is given
    if jm.is_symlink() or jm.exists():
        jm.unlink()
    jm.symlink_to(pnr / "soak_routed.json")
    os.environ["CA_FAST"] = "1"         # one process tree: the base run here, every later run a fork (see the docstring)
    import corner_sdf
    corner_sdf.main = lambda cargs: shutil.copyfile(smax, cargs[2])    # soak.sdf = the corner's MAX, nothing banded
    import corner_audit as CA
    CA.FAST = True
    o_worker = CA.worker

    def bset(out):
        if VARIANT == "b":
            b_apply(out, pre)

    def worker(sdf, spec):
        sys.path.insert(0, str(REPO / "cells" / "verify"))
        if not ST["installed"]:
            sys.argv = [sys.argv[0], str(sdf)]
            import skew                                          # (as worker imports it: tighten with this argv)
            import tighten as T
            SO.install_twin(T, skew, CA, str(smin), str(sdf), False, None, e_hooks=False)
            if t_co is not None:
                T.T_CO = t_co
            T.RAM_GUARD = 0
            import ca_fast
            ca_fast.install(T, skew, CA)        # before rule E's hooks: they must see ca_fast's level_item
            SO.install_twin.hook_e()
            ST["installed"] = True
        # check() records are kept beside the base run's (a forked run inherits them): a call ca_fast serves from its
        # memo is the base run's call, so its record is the base run's; b_value counts identical records once. Rule
        # C's c_pair is never memoized: its records are this run's only (b_value takes (b) relative to their best d)
        SO.CR["C"] = {}
        out = o_worker(sdf, spec)
        if spec.get("chains") and not ST["base"]:   # the base run: rule J's early side at MIN; the in-net split
            import arb_fork
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
                try:
                    arb_fork.main([str(smin)])
                except SystemExit:
                    pass
                except Exception as e:          # noqa: BLE001 -- rule J then stays at the twin's reading; the
                    print("arb_fork raised %s: %s" % (type(e).__name__, e))     # verdict's X row says it did not run
            ST["arb_min"], ST["arb_max"] = SO.arb_rows(buf.getvalue()), SO.arb_rows(out.get("arb_log", ""))
            net, ST["net_note"] = net_credits(pnr / "soak_routed.json", out_dir, prjxray)
            ST["ncr"] = {k: v[corner] for k, v in net.items() if v.get(corner)}
            ST["base"] = True
            out["twin_miss"] = SO.CR["miss"]        # > 0 gates (corner_audit.verdict_rows' X row: npnr review2 #4)
            bset(out)
            jd = out_dir / "jd"
            (jd / corner / "twin").mkdir(parents=True, exist_ok=True)
            (jd / corner / "twin" / "result.json").write_text(json.dumps({"r": {"aj_dip": out.get("aj_dip", {})}}))
            sup = set(getattr(CA, "SUPERSEDED", {"D": 0, "a": 0, "j": 0}))
            gr = set(CA.SIZED_RULES) | set(getattr(CA, "GATE_ONLY", {"J", "Ch"}))
            with open(jd / (corner + ".tsv"), "w") as f:      # as signoff_audit main writes it (the columns joindip reads)
                f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
                for k, c in sorted(out["constraints"].items()):
                    st = "superseded" if c["rule"] in sup else "gate" if c["rule"] in gr else "other"
                    f.write("%s\t%s\t%s\t%s\t%s\n" % (k, c["rule"], st, c.get("so_a", c["margin"]),
                                                         c.get("so_b", c["margin"])))
            with open(out_dir / "signoff_rows.tsv", "w") as f:
                f.write("key\trule\ta_nocrpr\tb_crpr\tknob\thow\n")
                for k, c in sorted(out["constraints"].items(), key=lambda kv: kv[1]["margin"]):
                    f.write("%s\t%s\t%s\t%s\t%s\t%s\n" % (k, c["rule"], c.get("so_a", c["margin"]), c["margin"],
                                                          c.get("knob"), c.get("so_how", "")))
            (out_dir / "signoff.txt").write_text(
                "corner %s: walks must-be-later at %s, must-be-earlier at %s; guards 0; variant (%s) (A113 Q-S2 sound "
                "form, A114 F1); T_CO %s; rule B guard 0; twin arcs not in the MIN map %d; in-net split: %s; rule J at "
                "MIN %d row(s), at MAX %d; arcs with MIN > MAX read as [min, max] %d (twin clamped %d)\n"
                % (corner, lo.upper(), hi.upper(), VARIANT, t_co, SO.CR["miss"], ST["net_note"], len(ST["arb_min"]),
                   len(ST["arb_max"]), ST.get("swapped", 0), SO.CR.get("inverted", 0)))
            return out
        bset(out)
        return out
    CA.worker = worker
    return CA


def dip_gate(ca, neg_tsv, dip_out):
    """THE JOIN DIP IN THE STOP RULE (formal A114 F2; A117 Q-SOS1b: B gates on (b) - dip, so a sizer that stops at (b) = 0
    ships routes B rejects). CA: a round's dir with rule_slow/ and rule_fast/ (each corner's base run wrote jd/<corner>/
    twin/result.json and jd/<corner>.tsv). Runs research/tools/signoff_joindip.py on the pair; every A'j row whose gate
    value ((b) at the worse corner minus the dip) is below 0, or that fails closed, is appended to NEG_TSV (the merged
    negative_sized.tsv: the round is then short) unless NEG_TSV has the row already (a corner's sized row below slack,
    or the row carried with the previous round's dip); every row's dip > 0 goes to DIP_OUT (key, ps),
    which the next round's sizer subtracts from the row (--dip) so that it pads for it. -> exit 0, or 1 if joindip
    did not run (the caller gates)."""
    ca = pathlib.Path(ca).resolve()
    jd = ca / "jd"
    jd.mkdir(exist_ok=True)
    for c in ("slow", "fast"):
        for name in (c, c + ".tsv"):
            if (jd / name).is_symlink() or (jd / name).exists():
                (jd / name).unlink()
            (jd / name).symlink_to(ca / ("rule_" + c) / "jd" / name)
    r = subprocess.run([sys.executable, str(HERE / "signoff_joindip.py"), str(jd), "--out", str(jd / "joindip.tsv")],
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    print(r.stdout.strip() or r.stderr.strip()[-500:])
    if r.returncode != 0 or not (jd / "joindip.tsv").exists():
        return 1
    iv = lambda x: None if x in (None, "", "None") else int(x)
    have = {ln.split("\t")[2] for ln in open(neg_tsv) if ln.count("\t") >= 2 and not ln.startswith("rule\t")}
    dips, rows = {}, []
    for row in csv.DictReader(open(jd / "joindip.tsv"), delimiter="\t"):
        if iv(row["dip"]):
            dips[row["key"]] = iv(row["dip"])
        if row["verdict_b"] == "FAIL" and row["key"] not in have:     # (one row per key: counted once)
            g = iv(row["b_dip"])
            rows.append("A'j\t%d\t%s (join dip %s)\t%s\tjoindip\n" % (
                g if g is not None else -1, row["key"], row["dip"] or "FAIL closed: " + row["note"][:80],
                "line" if g is not None else "unfixable"))
    with open(neg_tsv, "a") as f:
        f.writelines(rows)
    pathlib.Path(dip_out).write_text("".join("%s\t%d\n" % kv for kv in sorted(dips.items())))
    print("join dip gate: %d row(s) with a dip > 0, %d short by it" % (len(dips), len(rows)))
    return 0


def main():
    if len(sys.argv) > 1 and sys.argv[1] == "--dip-gate":
        return dip_gate(*sys.argv[2:5])
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--corner", choices=sorted(SO.CORNERS), required=True)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    ap.add_argument("--xray", type=pathlib.Path, help="the four-value prjxray SDF (default ROUTE_DIR/pnr/soak_xray.sdf)")
    ap.add_argument("--prjxray", default=os.path.join(os.environ.get("TC", os.path.expanduser(
        "~/dev2/lib/fpgatoolchain")), "openxc7-src", "prjxray"), help="prjxray's python package dir (in-net split)")
    ap.add_argument("--dip", type=pathlib.Path, help="the previous round's join dips (key TAB ps; size_step.sh's "
                    "dip.tsv): subtracted from those rows' (b) so that the sizer pads for them")
    a, rest = ap.parse_known_args()
    if a.dip and a.dip.exists():
        ST["dip"] = {k: int(v) for k, v in (ln.split("\t") for ln in a.dip.read_text().splitlines() if ln.strip())}
    if any(x.split("=")[0] in ("--cut", "--drop-inst", "--osc") for x in rest):
        sys.exit("signoff_size: --cut / --drop-inst / --osc run audits in subprocesses, outside the sign-off's twin")
    pre = next((rest[i + 1] for i, x in enumerate(rest[:-1]) if x == "--prefix"), "uut.")
    rd = a.route_dir.resolve()
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    CA = install(rd, a.corner, a.out, a.xray or pnr / "soak_xray.sdf", a.prjxray, pre)
    sys.argv = [str(HERE / "corner_audit.py"), str(rd), "--out", str(a.out), "--uniform", "1"] + rest + [
        "--guard-lo", "1", "--guard-hi", "1", "--a-frac", "0", "--a-min", "0"]
    return CA.main()


if __name__ == "__main__":
    sys.exit(main())
