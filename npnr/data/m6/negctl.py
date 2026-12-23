#!/usr/bin/env python3
"""negctl.py [BIN_DIR] -- M6's negative controls on a real round (m5 cl_c r3: 26 races, 4 short at z, 12 short at
kappa): each case plants one fault in a copy of the round's inputs and runs the race check three ways (research's
Python at f095e385ee via race_lines_f095.sh; race_cli_compat check; race_cli check).  A case passes when its gating row
(regex) is in ca/rule/negative_sized.tsv of all three, except where the Python itself has the hole (sd0).  Also
reports which files differ between compat and the Python (the failure cases' texts are a traceback in the Python and
a C++ message in the port).  Bulk: runs/m6/negctl/<case>/{py,cc,cf}/r3."""
import os
import re
import shutil
import subprocess
import sys

H = os.path.expanduser("~/dev2/proj/afpga-npnr")
SRC = os.path.join(H, "runs/m5/cl_c/lane/sizer/bq_countloop_1/r3")
OUT = os.path.join(H, "runs/m6/negctl")
RES = os.path.join(H, "runs/m6/res_f095")
BIN = sys.argv[1] if len(sys.argv) > 1 else os.path.join(H, "runs/m6/npnr/xilinx/rulec")
ENV = dict(os.environ, AUTO_RACE_Z="4.5", AUTO_RACE_KAPPA="0.13", AUTO_RACE_KEEP="1", CA_JOBS="1")
U = "bridge_i.udut."
N81 = U + "ulink_n81_folink"
CTL81 = N81 + ".ctl.u.u$LUT6/O6"


def arcs_edit(rows, case):
    hdr, body = rows[0], rows[1:]
    h = hdr.rstrip("\n").split("\t")
    ix = {k: i for i, k in enumerate(h)}

    def row(kind, src, dst, d=(100, 120, 200, 240)):
        f = ["0"] * len(h)
        f[ix["kind"]], f[ix["src"]], f[ix["dst"]] = kind, src, dst
        for k, v in zip(("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps"), d):
            f[ix[k]] = str(v)
        return "\t".join(f) + "\n"

    def fld(r, k):
        return r.rstrip("\n").split("\t")[ix[k]]
    if case == "skipped":          # a second enable pin on n81's latch: its races skip (enable pins 2)
        body.append(row("IC", CTL81, N81 + ".lat.odd.u/A1"))
    elif case == "mc_failed":      # n81's latch IO arc gone: race_mc finds 0 arcs for 'S IO ...' (race_find reads IC only)
        body = [r for r in body if not (fld(r, "kind") == "IO" and fld(r, "src") == N81 + ".lat.odd.u/A4")]
    elif case == "all_skipped":    # every ctl -> rdly g[0] arc gone: every race skips (request-line entries 0)
        body = [r for r in body if not (fld(r, "kind") == "IC" and re.search(r"\.rdly\.chain\.g\[0\]\.u/A\d$", fld(r, "dst"))
                                        and fld(r, "src").endswith((".ctl.u.u/O6", ".ctl.u.u$LUT6/O6")))]
    elif case == "kappa_missing":  # a second request pin A6 on ucond_br14.u$LUT5 from the same join: two races, one spec
        st = U + "ucond_br14.u$LUT5"
        body.append(row("IC", U + "ucond_br14_j.u.genblk1.g2.u.u/O6", st + "/A6"))
        body.append(row("IO", st + "/A6", st + "/O5"))
    elif case == "sd0":            # every arc of the ucond_br14.u$LUT5 / A3 race at 0 ps: margin 0 at every model point
        spec = open(os.path.join(SRC, "specs/ucond_br145_A3.txt")).read()
        keys = set()
        for ln in spec.splitlines():
            w = ln.split()
            if w and w[0] in "SF":
                keys.add((w[1], re.sub(r"\\(.)", r"\1", w[2]), re.sub(r"\\(.)", r"\1", w[3])))
        out = []
        for r in body:
            if (fld(r, "kind"), fld(r, "src"), fld(r, "dst")) in keys:
                f = r.rstrip("\n").split("\t")
                for k in ("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps"):
                    f[ix[k]] = "0"
                r = "\t".join(f) + "\n"
            out.append(r)
        body = out
    return [hdr] + body


CASES = [  # name, NEG regex (all three), the Python's own expectation if different
    ("control", None),
    ("skipped", r"^R!\t-1\tR! unparsed race_find line: .*ucond_br\d+\.u\$LUT\d bridge_i\.udut\.ulink_n81_folink: "
                r"skipped \(enable pins 2, request-line entries 1\)"),
    ("mc_failed", r"^R!\t-1\tR! unparsed race_find line: .*link ulink_n81_folink: corners \| race_mc\.py: 0 arcs match"),
    ("all_skipped", r"^R!\t-1\tR! unparsed race_find line: .*skipped \(enable pins 1, request-line entries 0\)"),
    ("find_failed", r"^R!\t-1\tR! race_find failed \(the race check did not run to the end\)"),
    ("kappa_failed", r"^R!\t-1\tR! race_kappa failed \(the race check did not run to the end\)"),
    ("kappa_missing", r"^R!\t-1\tR! race_kappa gave 26 line\(s\) for 27 race\(s\)"),
    ("no_line", r"^R!\t-?\d+\tR! ucond_br18\.u\$LUT5 \(latch ulink_n81_folink: 2\.82 sd, below 4\.5\) has no line "
                r"BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK to pad"),
    ("sd0", r"^R!\t-1\tR! race_mc failed after its distribution line"),
    ("planted", None),
]


def setup(case, v):
    st = os.path.join(OUT, case, v)
    rd = os.path.join(st, "r3")
    shutil.rmtree(st, ignore_errors=True)
    os.makedirs(rd)
    os.symlink(os.path.join(SRC, "routed.json"), os.path.join(rd, "routed.json"))
    rows = open(os.path.join(SRC, "arcs.tsv")).readlines()
    open(os.path.join(rd, "arcs.tsv"), "w").writelines(arcs_edit(rows, case))
    cur = open(os.path.join(SRC, "sizes.vh")).read()
    if case == "no_line":
        cur = "".join(l for l in cur.splitlines(True) if "BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK " not in l)
    open(os.path.join(rd, "sizes.vh"), "w").write(cur)
    subprocess.run(["python3", os.path.join(RES, "research/tools/auto/merge_rules.py"), os.path.join(rd, "ca/rule"),
                    os.path.join(SRC, "ca/rule_0.20"), os.path.join(SRC, "ca/rule_0.31")], check=True,
                   stdout=subprocess.DEVNULL)
    if case == "find_failed":
        open(os.path.join(rd, "specs"), "w").write("a file where race_find makes its spec dir\n")
    if case == "kappa_failed":
        os.makedirs(os.path.join(rd, "specs/zz.txt"))
    return st, rd


def main():
    bad = 0
    for case, rx in CASES:
        res = {}
        for v in ("py", "cc", "cf"):
            st, rd = setup(case, v)
            env = dict(ENV)
            if case == "planted" and v != "py":
                env["NEXTPNR_SIZER_INPROC_RACE_NEGCTL"] = "BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1"
            cmd = (["bash", os.path.join(H, "scratch/m6/race_lines_f095.sh"), rd, RES] if v == "py" else
                   [os.path.join(BIN, "race_cli_compat" if v == "cc" else "race_cli"), "check", rd])
            with open(os.path.join(st, "run.log"), "w") as lg:
                rc = subprocess.run(cmd, env=env, stdout=lg, stderr=subprocess.STDOUT).returncode
            neg = open(os.path.join(rd, "ca/rule/negative_sized.tsv")).read()
            rows = [l for l in neg.splitlines() if l.startswith("R")]
            hit = [l for l in rows if rx and re.search(rx, l)]
            res[v] = (rc, rows, hit, rd, st)
        diff = []
        for f in ("race.txt", "racek.txt", "race_pad.txt", "ca/rule/sizes.vh", "ca/rule/negative_sized.tsv"):
            a, b = os.path.join(res["py"][3], f), os.path.join(res["cc"][3], f)
            if (open(a, "rb").read() if os.path.exists(a) else None) != (open(b, "rb").read() if os.path.exists(b) else None):
                diff.append(f)
        sa, sb = os.path.join(res["py"][4], "race_lines.txt"), os.path.join(res["cc"][4], "race_lines.txt")
        if open(sa).read() != open(sb).read():
            diff.append("race_lines.txt")
        if rx is None:
            ok = case != "control" or all(not any(l.startswith("R!") for l in res[v][1]) for v in res)
            verdict = "PASS" if ok else "FAIL"
        else:
            need = ("cc", "cf") if case == "sd0" else ("py", "cc", "cf")
            verdict = "PASS" if all(res[v][2] for v in need) else "FAIL"
        if case == "planted":
            verdict = "PASS (caught)" if "ca/rule/sizes.vh" in diff else "FAIL (not caught)"
        if verdict.startswith("FAIL"):
            bad = 1
        print("%-14s %-16s rows py/cc/cf %d/%d/%d R! %d/%d/%d; gating row: py %s cc %s cf %s; compat vs py: %s" % (
            case, verdict, len(res["py"][1]), len(res["cc"][1]), len(res["cf"][1]),
            *[sum(l.startswith("R!") for l in res[v][1]) for v in ("py", "cc", "cf")],
            *["yes" if res[v][2] else ("-" if rx is None else "NO") for v in ("py", "cc", "cf")],
            ",".join(diff) or "SAME"))
        for v in ("py", "cc"):
            for l in res[v][2][:1]:
                print("    %s: %s" % (v, l[:220]))
    sys.exit(bad)


if __name__ == "__main__":
    main()
