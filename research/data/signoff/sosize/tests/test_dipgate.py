#!/usr/bin/env python3
"""test_dipgate.py TREE [--neg] -- the join dip in the sizer's stop rule (formal A117 Q-SOS1b; A114 F2): TREE's
research/tools/signoff_size.py --dip-gate on a round whose signoff_joindip.py result is given (signoff_joindip itself is
replaced by a stub that writes the TSV below; its own tests are research/data/signoff/a114 + a115's), then the next
round's carry (--dip: the row's (b) minus its dip in b_apply).
  row 1  (b) SLOW +50, FAST +80, dip 120 -> gate -70: B rejects the route, so the round must be SHORT by this row
         ("line": the next round pads it), and the next round's sizer must read the row at +50 - 120 = -70;
  row 2  (b) +200 / +210, dip 30 -> gate +170: passes; its dip is still carried (the pad target stays (b) - dip);
  row 3  failed closed (no derivation at FAST) with (b) +40 / +60: short, "unfixable";
  row 4  (b) -5 / +90, dip 0: already short as a sized row of its corner (in negative_sized.tsv): not added twice;
  row 5  (b) +50 / +60, dip 100 -> gate -50, already in negative_sized.tsv (the sizer's row, carried with the previous
         round's dip): not added twice.
PASS iff the round's negative_sized.tsv gains exactly rows 1 and 3 (fix line / unfixable), dip.tsv lists rows 1, 2 and
5, and the carried margin of row 1 is -70. Head has no --dip-gate: FAIL. --neg: the stub reports row 1 without its dip
(what a stop rule on (b) alone sees): must FAIL."""
import pathlib, sys, tempfile, types

HDR = ("key\tdip\ta_slow\ta_fast\tb_slow\tb_fast\ta_dip\tb_dip\tverdict_a\tverdict_b\tpair\tmode\td_capture\td_credit\t"
       "pairs\tmax_pair_dip\tnote\n")
ROWS = ["A'j bridge_i.udut.r1\t120\t50\t80\t50\t80\t-70\t-70\tFAIL\tFAIL\tx > y\tcross\t120.0\t0.0\t1\t120.0\t\n",
        "A'j bridge_i.udut.r2\t30\t200\t210\t200\t210\t170\t170\tpass\tpass\tx > y\tcross\t30.0\t0.0\t1\t30.0\t\n",
        "A'j bridge_i.udut.r3\t\t40\t60\t40\t60\t\t\tFAIL\tFAIL\t\t\t\t\t\t\tno derivation at FAST\n",
        "A'j bridge_i.udut.r4\t0\t-5\t90\t-5\t90\t-5\t-5\tFAIL\tFAIL\tx > y\tlead\t0.0\t0.0\t1\t0.0\t\n",
        "A'j bridge_i.udut.r5\t100\t50\t60\t50\t60\t-50\t-50\tFAIL\tFAIL\tx > y\tcross\t100.0\t0.0\t1\t100.0\t\n"]
NEG_ROW1 = "A'j bridge_i.udut.r1\t0\t50\t80\t50\t80\t50\t50\tpass\tpass\tx > y\tlead\t0.0\t0.0\t1\t0.0\t\n"


def main():
    tree, neg = pathlib.Path(sys.argv[1]).resolve(), "--neg" in sys.argv
    sys.argv = ["tighten"]
    sys.path.insert(0, str(tree / "cells" / "verify"))
    sys.path.insert(0, str(tree / "research" / "tools"))
    import signoff_size as SS
    tag = "test_dipgate%s (%s)" % (" NEG" if neg else "", tree)
    if not hasattr(SS, "dip_gate"):
        print("%s: FAIL -- signoff_size.py has no join dip gate (the stop rule reads (b) only)" % tag)
        return 1
    d = pathlib.Path(tempfile.mkdtemp())
    for c in ("slow", "fast"):
        (d / ("rule_" + c) / "jd" / c).mkdir(parents=True)
        (d / ("rule_" + c) / "jd" / (c + ".tsv")).write_text("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
    neg_tsv = d / "negative_sized.tsv"
    neg_tsv.write_text("rule\tmargin\tkey\tfix\tcorner\nA\t-5\tA'j bridge_i.udut.r4\tline\trule_slow\n"
                       "A\t-50\tA'j bridge_i.udut.r5\tline\trule_slow\n")

    def stub(cmd, **k):         # signoff_joindip.py's output, given
        out = pathlib.Path(cmd[cmd.index("--out") + 1])
        out.write_text(HDR + "".join([NEG_ROW1 if neg else ROWS[0]] + ROWS[1:]))
        return types.SimpleNamespace(returncode=0, stdout="stub joindip", stderr="")
    SS.subprocess = types.SimpleNamespace(run=stub, PIPE=None)
    rc = SS.dip_gate(str(d), str(neg_tsv), str(d / "dip.tsv"))
    added = neg_tsv.read_text().splitlines()[3:]
    dips = dict(ln.split("\t") for ln in (d / "dip.tsv").read_text().splitlines() if ln)
    # the next round: the carried dip in b_apply (a stub b_value returning (b) = the row's margin)
    SS.ST["dip"] = {k: int(v) for k, v in dips.items()}
    SS.SO.b_value = lambda k, c, tc, va, *a: (va, va, 0, "stub")
    SS.SO.CR.update({"check": [], "E": {}, "C": {}})
    out = {"constraints": {"A'j bridge_i.udut.r1": {"rule": "A'j", "margin": 50, "text": ""}}}
    SS.b_apply(out, "bridge_i.udut.")
    carried = out["constraints"]["A'j bridge_i.udut.r1"]["margin"]
    want = ["A'j\t-70\tA'j bridge_i.udut.r1 (join dip 120)\tline\tjoindip",
            "A'j\t-1\tA'j bridge_i.udut.r3 (join dip FAIL closed: no derivation at FAST)\tunfixable\tjoindip"]
    ok = rc == 0 and added == want and dips == {"A'j bridge_i.udut.r1": "120", "A'j bridge_i.udut.r2": "30",
                                                "A'j bridge_i.udut.r5": "100"} \
        and carried == -70
    print("%s: %s -- rows added %s; dips %s; row 1 carried %+d (want -70)" % (tag, "PASS" if ok else "FAIL",
                                                                           added, dips, carried))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
