#!/usr/bin/env python3
"""test_verdict_x.py -- bench_gate.sh's verdict code on a run that returned x.

fold64 s1 with UXORI7 at 30 (meas; research/data/trace38/perline64, runs/UXORI7_30_m0.txt) returned x on call 2:
odata=xxxxXaXX sig=xxxxXXXX mism_st=X. Until 2026-12-23 the verdict code raised ValueError on int('X', 16):
edge_task.sh's pass() still counted the run as a failure, but the verdict line lost its n/N and its cycle count.

The verdict code is cut from bench_gate.sh the way gs_task.sh cuts it (the python between <<'PY' and PY). It is run on
BENCHRES lines (the input: that run's own 10 lines) against kernels/fold64/vec.exp (the C's answers, oracle.sh output);
the verdict is the last line of its stdout + stderr, as edge_task.sh's judge() keeps it. Each case's n/N and cycles
are computed here from the input lines, not copied from a run:
  x        the run's own lines: FAIL n/10 (n = the calls whose odata is the C's and that carry no x), the cycle sum,
           "x field(s): batch 2 mism_st=x" and the SIG x note
  mism     batch 2 right (UXORI7_31_m0's line) except mism_st=X: FAIL 9/10, only the x field fails it
  cycx     the x line with cycles=xxxxxxxx too: FAIL, the cycle sum without batch 2, "batch 2 mism_st=x cycles=x"
  stop     mism's batches 0-2 and a BENCHSTOP at batch 2: FAIL 2/10, "stopped at batch 2" (the stop rule's check, not
           GENSIM-FAILED)
  control  batch 2 = UXORI7_31_m0's (passing) line: PASS 10/10
Negative control: argument 1 names another bench_gate.sh (e.g. one from before the fix); there x, mism, cycx and stop
fail (ValueError) and control passes.

    python3 research/tools/eventgraph/test_verdict_x.py [BENCH_GATE_SH]
"""
import os, re, subprocess, sys, tempfile, unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, "..", "..", ".."))
BG = sys.argv.pop(1) if len(sys.argv) > 1 and not sys.argv[1].startswith("-") else os.path.join(HERE, "bench_gate.sh")
EXP = os.path.join(ROOT, "kernels", "fold64", "vec.exp")

# research/data/trace38/perline64/runs/UXORI7_30_m0.txt: its BENCHRES lines
RUN30 = [
    "BENCHRES batch=0 fclk_ps=12000 mode=1 op0=00000000 op1=00000000 n=2 completed=2 cycles=22 prepcyc=32 latmin=6 latmax=6 sig=99999999 odata=88888888 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=3018953 DONE",
    "BENCHRES batch=1 fclk_ps=12000 mode=1 op0=00000001 op1=00000000 n=2 completed=2 cycles=24 prepcyc=32 latmin=7 latmax=7 sig=57f944e5 odata=cd573c5c mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=5586953 DONE",
    "BENCHRES batch=2 fclk_ps=12000 mode=1 op0=ffffffff op1=7fffffff n=2 completed=2 cycles=258 prepcyc=32 latmin=124 latmax=124 sig=xxxxXXXX odata=xxxxXaXX mism_st=X ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=10794953 DONE",
    "BENCHRES batch=3 fclk_ps=12000 mode=1 op0=00000000 op1=80000000 n=2 completed=2 cycles=22 prepcyc=32 latmin=6 latmax=6 sig=99999999 odata=88888888 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=13362953 DONE",
    "BENCHRES batch=4 fclk_ps=12000 mode=1 op0=55667703 op1=11223344 n=2 completed=2 cycles=32 prepcyc=32 latmin=11 latmax=11 sig=55914ba4 odata=3370c69c mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=15930953 DONE",
    "BENCHRES batch=5 fclk_ps=12000 mode=1 op0=deadbe10 op1=cafebabe n=2 completed=2 cycles=36 prepcyc=32 latmin=13 latmax=13 sig=39fd2b6d odata=e8ab1924 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=18498953 DONE",
    "BENCHRES batch=6 fclk_ps=12000 mode=1 op0=00000040 op1=ffffffff n=2 completed=2 cycles=80 prepcyc=32 latmin=35 latmax=35 sig=9d796ac5 odata=8b28d9bc mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=21726953 DONE",
    "BENCHRES batch=7 fclk_ps=12000 mode=1 op0=80000005 op1=00000000 n=2 completed=2 cycles=28 prepcyc=32 latmin=9 latmax=9 sig=f0657e0c odata=50232a04 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=24294953 DONE",
    "BENCHRES batch=8 fclk_ps=12000 mode=1 op0=0000000a op1=00000001 n=2 completed=2 cycles=36 prepcyc=32 latmin=13 latmax=13 sig=aa74de88 odata=662c4a78 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=26862953 DONE",
    "BENCHRES batch=9 fclk_ps=12000 mode=1 op0=00000002 op1=80000000 n=2 completed=2 cycles=30 prepcyc=32 latmin=10 latmax=10 sig=47c217f1 odata=3d41f2af mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=29430953 DONE",
]
# batch 2 of runs/UXORI7_31_m0.txt (the same route with UXORI7 at 31): right
PASS2 = ("BENCHRES batch=2 fclk_ps=12000 mode=1 op0=ffffffff op1=7fffffff n=2 completed=2 cycles=262 prepcyc=32 latmin=126 "
         "latmax=126 sig=2c7f8e06 odata=1bd57a02 mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 "
         "t=10794953 DONE")
STOP2 = ("BENCHSTOP batch=2 is the run's first failing batch (+STOPEXP): mism_st x (the batch's runs returned x); "
         "batches 3..9 not run")
X = re.compile(r"[xXzZ]")


def cut(path):
    """bench_gate.sh's verdict code: awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' (gs_task.sh)."""
    out, f = [], False
    with open(path) as fh:
        for l in fh:
            l = l.rstrip("\n")
            if f and l == "PY":
                break
            if f:
                out.append(l)
            if re.search(r"<<.PY.$", l):
                f = True
    return "\n".join(out) + "\n"


def fields(l):
    return dict(re.findall(r"(\w+)=(\S+)", l))


def verdict(lines):
    with tempfile.TemporaryDirectory() as d:
        with open(os.path.join(d, "verdict.py"), "w") as f:
            f.write(cut(BG))
        with open(os.path.join(d, "run.log"), "w") as f:
            f.write("\n".join(lines) + "\n")
        p = subprocess.run([sys.executable, "verdict.py", EXP, "run.log", "VERDICT: EQUIVALENT", "", ""], cwd=d,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
        out = p.stdout.strip().splitlines()
        return p.returncode, (out[-1] if out else "")


def expect(lines):
    """(right calls, calls, cycle sum) from the input lines and the C's answers alone."""
    with open(EXP) as fh:
        exp = fh.read().split()
    res = [fields(l) for l in lines if l.startswith("BENCHRES")]
    ok = sum(1 for d in res if d["odata"] == exp[int(d["batch"])] and d["completed"] == d["n"]
             and not any(X.search(d[k]) for k in ("sig", "mism_st", "cycles", "odata"))
             and not int(d["mism_st"], 16) & 5)
    return ok, len(exp), sum(int(d["cycles"]) for d in res if not X.search(d["cycles"]))


def with2(line):
    return [line if l.startswith("BENCHRES batch=2 ") else l for l in RUN30]


class VerdictX(unittest.TestCase):
    def check(self, lines, word, notes=(), absent=()):
        rc, v = verdict(lines)
        ok, n, cyc = expect(lines)
        print("  %s" % v, file=sys.stderr, flush=True)
        self.assertEqual(rc, 0, v)
        self.assertTrue(v.startswith("%s %d/%d cycles %d VERDICT: EQUIVALENT" % (word, ok, n, cyc)),
                        "want %s %d/%d cycles %d, got: %s" % (word, ok, n, cyc, v))
        for s in notes:
            self.assertIn(s, v)
        for s in absent:
            self.assertNotIn(s, v)
        return v

    def test_x(self):
        self.assertEqual(expect(RUN30)[:2], (9, 10))
        self.check(RUN30, "FAIL", (" | x field(s): batch 2 mism_st=x", " | X in a run's result (SIG) in batch(es) 2"))

    def test_mism(self):
        lines = with2(PASS2.replace("mism_st=2", "mism_st=X"))
        self.assertEqual(expect(lines)[:2], (9, 10))
        self.check(lines, "FAIL", (" | x field(s): batch 2 mism_st=x",), (" | X in a run's result",))

    def test_cycx(self):
        lines = with2(next(l for l in RUN30 if l.startswith("BENCHRES batch=2 ")).replace("cycles=258", "cycles=xxxxxxxx"))
        self.assertNotEqual(lines, RUN30)
        self.check(lines, "FAIL", (" | x field(s): batch 2 mism_st=x cycles=x",))

    def test_stop(self):
        lines = with2(PASS2.replace("mism_st=2", "mism_st=X"))[:3] + [STOP2]
        self.assertEqual(expect(lines)[:2], (2, 10))
        self.check(lines, "FAIL", (" | x field(s): batch 2 mism_st=x", " | stopped at batch 2, its first failing batch"))

    def test_control(self):
        lines = with2(PASS2)
        self.assertEqual(expect(lines)[:2], (10, 10))
        self.check(lines, "PASS", (), (" | x field(s)", " | X in"))


if __name__ == "__main__":
    print("bench_gate.sh: %s" % BG, file=sys.stderr, flush=True)
    unittest.main(verbosity=2)
