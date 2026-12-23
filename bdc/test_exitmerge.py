"""Step 4h (bdc/fe_exitmerge.py, run by bdc/frontend.sh): its refusals, its removed knob and its formal A110 fallback.

- Formal A107 Q5's two refusals. No Dynamatic is needed: a refused kernel is written out byte for byte and opt is not run.
  testdata/exitmerge_q5_sw.ll: a switch jumps to the exit E, whose phi has equal H / T constants. Without the refusal
  the loop is rewritten and the switch's phi entry is silently lost (s = 7 returns 5, the C 9).
  testdata/exitmerge_q5_ce.ll: an exit phi with a constant-expression entry. Without the refusal: KeyError.
  (Both from research/data/exitmerge/v2/q5, where v1 without the checks fails as said.)
- FE_EXITMERGE, the candidate's opt-in, is removed: any value but 1 (the A/B arms') is refused, as test_removed_knobs.py.
- The A110 fallback (needs Dynamatic's build at <repo>/dynamatic; skipped without it). Formal's gv1 (a v1-shaped latch)
  and gy7 (a widened latch: add, and, icmp; origin/claude/formal formal/tools-A/exitmerge/out/) at FE_UNROLL_N=1: 4h
  rewrites the loop in form a, --canonicalize folds the exit block X into a cond_br to one block twice, which
  lower-cf-to-handshake miscompiles (bdc RTL: wrong values, then a hang). frontend.sh then compiles the kernel again
  without 4h: rc 0, exitmerge.txt says so, and the handshake is byte for byte the compile that skips 4h from the start.
  With gate (a) alone (no fallback) the compile fails at the check, and this test fails.
"""
import os
import shutil
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
FE = os.path.join(HERE, "fe_exitmerge.py")
DYN = os.path.join(ROOT, "dynamatic")
HAVE_DYN = os.path.isfile(os.path.join(DYN, "build", "bin", "dynamatic-opt"))
FE_ENV = ("FE_EXITMERGE", "FE_EXITMERGE_NEG", "FE_EXITMERGE_A110", "FE_A110_ENTRY", "FE_UNROLL_N", "FE_PRED_K",
          "FE_UNROLL_MEMOK_FALLBACK", "FE_PRED_STORE_FALLBACK")


def env(**kv):
    e = dict(os.environ)
    for k in FE_ENV:
        e.pop(k, None)
    e.update(kv)
    return e


def em(name, tmp_path):
    src = os.path.join(HERE, "testdata", "exitmerge_q5_%s.ll" % name)
    out = tmp_path / "out.ll"
    r = subprocess.run([sys.executable, FE, src, str(out), "/nonexistent/opt", name], capture_output=True, text=True,
                       env=env())
    return r, open(src).read(), out


def test_q5_switch_refused(tmp_path):
    r, src, out = em("sw", tmp_path)
    assert r.returncode == 0, r.stderr[-400:]
    assert "sw nothing rewritten (a terminator succs() cannot read: entry holds switch" in r.stdout
    assert out.read_text() == src


def test_q5_constexpr_phi_refused(tmp_path):
    r, src, out = em("ce", tmp_path)
    assert r.returncode == 0, r.stderr[-400:]
    assert "a phi of E parses to 1 entries for 2 predecessors" in r.stdout
    assert out.read_text() == src


@pytest.mark.parametrize("val,refused", [("0", True), ("no", True), ("", False), ("1", False)])  # bash: empty = unset
def test_removed_knob(val, refused):
    # a kernel that does not exist: frontend.sh stops before it writes anything (the refusal comes first)
    r = subprocess.run(["bash", os.path.join(HERE, "frontend.sh"), "no_such_kernel_4h"], capture_output=True, text=True,
                       env=env(FE_EXITMERGE=val))
    assert ("FE_EXITMERGE=%s: removed" % val in r.stdout) == refused, r.stdout[-300:]
    assert r.returncode == 2


def frontend(t, kernel, **kv):
    r = subprocess.run(["bash", "bdc/frontend.sh", kernel], cwd=t, capture_output=True, text=True, timeout=1200,
                       env=env(**kv))
    return r, t / "build" / "frontend" / kernel / "comp"


@pytest.mark.skipif(not HAVE_DYN, reason="needs Dynamatic's build at <repo>/dynamatic")
@pytest.mark.parametrize("kernel", ["gv1", "gy7"])
def test_a110_fallback(tmp_path, kernel):
    t = tmp_path / "tree"
    shutil.copytree(HERE, t / "bdc", ignore=shutil.ignore_patterns("__pycache__", "testdata"))
    shutil.copytree(os.path.join(HERE, "testdata", "a110_" + kernel), t / "kernels" / kernel)
    os.symlink(os.path.realpath(DYN), t / "dynamatic")
    r, comp = frontend(t, kernel, FE_UNROLL_N="1")
    assert r.returncode == 0, r.stdout[-1500:]
    assert "given one exit" in r.stdout and "both successors are ^bb" in r.stdout, r.stdout[-1500:]
    assert "compiling again without 4h" in r.stdout
    em_txt = (comp / "exitmerge.txt").read_text()
    assert "refused after lowering" in em_txt and "compiled without step 4h (formal A110)" in em_txt
    hs = (comp / "handshake_transformed.mlir").read_bytes()
    r0, comp0 = frontend(t, kernel, FE_UNROLL_N="1", FE_EXITMERGE_A110="no 4h (test control)")
    assert r0.returncode == 0, r0.stdout[-1500:]
    assert "given one exit" not in r0.stdout
    assert hs == (comp0 / "handshake_transformed.mlir").read_bytes()
