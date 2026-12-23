#!/usr/bin/env python3
"""mutate_v2.py STACK OUTDIR -- auditor helper b1 (T273 B1-4): my own mutants of v2's chain check (corner_audit.py as
patched by ixrow_v2.patch c9c2969f, in the stack copy STACK), each written into a minimal tree copy OUTDIR/<id>/
(cells/verify, research/tools, research/data/signoff/tests), then research's ix_onedge_test.py and my own NEG test
(own_neg_test.py) run on it.  A mutant that PASSES ix_onedge_test survives research's test (a coverage gap)."""
import os, shutil, subprocess, sys

STACK, OUT = sys.argv[1], sys.argv[2]
CA = "research/tools/corner_audit.py"
src = open(os.path.join(STACK, CA)).read()

MUT = {
    "X1 bd_mux select pin s not side (steer only)": (
        '        side.update((q, "%s %s\'s select pin s" % (kind, par)) for q in sels)\n',
        '        side.update((q, "%s %s\'s select pin s" % (kind, par)) for q in sels if kind == "bd_steer")\n'),
    "X2 arbiter q / A0 nets not side": (
        '                    side_nets[b] = "the net of arbiter %s\'s %s" % (cn.rsplit(".", 1)[0], what)\n',
        '                    pass\n'),
    "X3 bdc_muxn index pins not side": (
        '        side.update((q, "bdc_muxn %s\'s index pin" % par) for q in idx)\n',
        '        pass\n'),
    "X4 OR rise accepted (rise checked as fall for 4'hE)": (
        '        old = 0 if rising else 1\n',
        '        old = 0 if rising else 1\n'
        '        if rising and c.get("parameters", {}).get("INIT", "").lstrip("0") == "1110":\n'
        '            old = 1\n'),
    "X5 _leg_pins equality with the walk dropped": (
        '        if b not in pred or best[b] != tab_of(a).get(b):\n',
        '        if b not in pred:\n'),
    "X6 ignored pin accepted": (
        '        if k is None or k in fixed or k in state or k not in dep:\n',
        '        if k is None or k in fixed or k in state:\n'),
    "X7 fall leg checked with rise polarity": (
        '        why = waits(p, o, not falls)\n',
        '        why = waits(p, o, True)\n'),
    "X8 chain-AND fall fact on any AND LUT (not only .chain.g)": (
        '        if not rising and (pin in fall_ok or (T.RE_LINK.match(inst) and conj)):\n',
        '        if not rising and (pin in fall_ok or conj):\n'),
    "X9 state pin held at the NEW value": (
        '               and all((a >> j) & 1 == old for j in state)):\n',
        '               and all((a >> j) & 1 != old for j in state)):\n'),
    "X10 latch stops not in skip (link C only)": (
        '    skip = {c for c in lat_ctl.values() if RE_LINK_C.search(c)} | {s for s in stops if T.pin_split(s)[0] in lat_ctl}\n',
        '    skip = {c for c in lat_ctl.values() if RE_LINK_C.search(c)}\n'),
    "X11 steer / mux request-pin fall fact dropped (stricter)": (
        '        fall_ok.update(reqs)\n',
        '        pass\n'),
    "X12 LUT-exit check dropped": (
        '        if T.pin_split(out)[0] != inst:\n',
        '        if False:\n'),
}


def tree(d, body):
    if os.path.exists(d):
        shutil.rmtree(d)
    os.makedirs(os.path.join(d, "research/tools"))
    os.makedirs(os.path.join(d, "research/data/signoff"))
    shutil.copytree(os.path.join(STACK, "cells"), os.path.join(d, "cells"))
    for f in os.listdir(os.path.join(STACK, "research/tools")):
        p = os.path.join(STACK, "research/tools", f)
        if os.path.isfile(p):
            shutil.copy(p, os.path.join(d, "research/tools", f))
    shutil.copytree(os.path.join(STACK, "research/data/signoff/tests"), os.path.join(d, "research/data/signoff/tests"))
    open(os.path.join(d, CA), "w").write(body)


def run(d, script):
    r = subprocess.run([sys.executable, script, d], capture_output=True, text=True, timeout=600)
    tail = [l.split()[0] + " MISS" if " MISS " in l else l for l in r.stdout.splitlines()
            if "FAIL" in l or " MISS " in l or l in ("PASS", "FAIL")]
    return r.returncode, tail


def main():
    own = os.path.join(os.path.dirname(os.path.abspath(__file__)), "own_neg_test.py")
    ixt = "research/data/signoff/tests/ix_onedge_test.py"
    rows = []
    for name, (a, b) in [("X0 unmutated v2", ("", ""))] + list(MUT.items()):
        if a and src.count(a) != 1:
            rows.append("%s: site not found exactly once (%d)" % (name, src.count(a)))
            continue
        d = os.path.join(OUT, name.split()[0])
        tree(d, src.replace(a, b) if a else src)
        rc1, t1 = run(d, os.path.join(d, ixt))
        rc2, t2 = run(d, own) if os.path.exists(own) else (None, ["(no own test)"])
        rows.append("%-62s ix_onedge_test %-4s %-70s | own_neg_test %-4s %s" % (
            name, "PASS" if rc1 == 0 else "FAIL", "; ".join(t1)[:70], "PASS" if rc2 == 0 else "FAIL",
            "; ".join(t2)[:300]))
        print(rows[-1], flush=True)
        shutil.rmtree(os.path.join(d, "cells"))   # keep the dir small
    open(os.path.join(OUT, "MUTANTS.txt"), "w").write("\n".join(rows) + "\n")


if __name__ == "__main__":
    main()
