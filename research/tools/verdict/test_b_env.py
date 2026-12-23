#!/usr/bin/env python3
"""test_b_env.py TREE [--neg] -- LANDING item 2: B's audits run in the sizer's environment. The knob assignments (NAME=VALUE,
defaults included) that research/tools/verdict/signoff_verdict.sh gives research/tools/signoff_audit.py must be exactly
the ones research/tools/auto/auto_size.sh's rule() and research/tools/inplace/size_step.sh give research/tools/
signoff_size.py (test_equal is PASS only with matching knobs; the flow's own CA_* / BD_* pass through all three), and
signoff_verdict.sh must not set BD_RAM_GUARD_PS (inert for signoff_audit, whose runs set rule B's guard to 0: it would
read as live). PASS / FAIL; exit 0 / 1. --neg: signoff_verdict.sh with one default changed (CA_JOINAWARE 1 -> 0, made
here): must FAIL."""
import pathlib, re, sys, tempfile

KNOB = re.compile(r"(?<![\w$])([A-Z][A-Z0-9_]*)=(\$\{[^}]*\}|[^\s\\]*)")


def knobs(path, cmd):
    """the NAME=VALUE words of the (backslash-continued) command line(s) that run `cmd` in `path` -> [set per command]"""
    lines, out = path.read_text().splitlines(), []
    for i, ln in enumerate(lines):
        if cmd not in ln or ln.lstrip().startswith("#"):
            continue
        j, words = i, []
        while j > 0 and lines[j - 1].rstrip().endswith("\\"):
            j -= 1
        block = " ".join(l.rstrip().rstrip("\\") for l in lines[j:i + 1])
        block = block.split(cmd)[0]
        words = KNOB.findall(block)
        out.append(frozenset("%s=%s" % w for w in words))
    return out


def main():
    tree, neg = pathlib.Path(sys.argv[1]).resolve(), "--neg" in sys.argv
    sv = tree / "research/tools/verdict/signoff_verdict.sh"
    if not sv.exists():
        print("test_b_env (%s): FAIL -- no signoff_verdict.sh" % tree)
        return 1
    svt = sv.read_text()
    if neg:
        svt = svt.replace("CA_JOINAWARE=${CA_JOINAWARE:-1}", "CA_JOINAWARE=${CA_JOINAWARE:-0}")
        sv = pathlib.Path(tempfile.mkstemp(suffix=".sh")[1])
        sv.write_text(svt)
    rule = knobs(tree / "research/tools/auto/auto_size.sh", "research/tools/signoff_size.py\" \"$CA/seed1\"")
    step = knobs(tree / "research/tools/inplace/size_step.sh", "research/tools/signoff_size.py\" \"$CA/seed1\"")
    ver = knobs(sv, "research/tools/signoff_audit.py\"")
    if neg:
        sv.unlink()
    bad = []
    if len(rule) != 1 or len(step) != 1 or len(ver) != 1:
        bad.append("expected one call each: rule() %d, size_step %d, signoff_verdict %d" % (len(rule), len(step), len(ver)))
    else:
        r, s, v = rule[0], step[0], ver[0]
        if r != s:
            bad.append("rule() vs size_step.sh differ: %s" % sorted(r ^ s))
        if v != r:
            bad.append("signoff_verdict.sh vs rule(): only in the verdict %s, only in rule() %s" % (sorted(v - r), sorted(r - v)))
    if re.search(r"(?<![\w$])BD_RAM_GUARD_PS=", svt):
        bad.append("signoff_verdict.sh sets BD_RAM_GUARD_PS")
    print("test_b_env%s (%s): %s%s" % (" NEG" if neg else "", tree, "PASS" if not bad else "FAIL",
                                       " -- " + "; ".join(bad) if bad else " -- %d knobs, identical in all three" % len(rule[0])))
    return 0 if not bad else 1


if __name__ == "__main__":
    sys.exit(main())
