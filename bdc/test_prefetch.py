"""Step 4g (bdc/fe_prefetch.py, run by bdc/frontend.sh): its rewrite, its refusals and its removed knob.

testdata/prefetch_ns_search.ll is ns_search's IR as step 4g receives it (research/data/validation/fixtures/frontend/
ns_search/comp/clang.opt.ll at flow v32: 4d / 4e / 4f leave it as clang made it, and it has no urem); the C declaration
the bound check B reads is kernels/ns_search/ns_search.c (keys[5][5][5][5]).
- The rewrite (needs opt from Dynamatic's LLVM build; skipped without it): the inner loop l in [0, 5) of a row of 5 is
  prefetched under the bound guard and the found path's reload is reused; the negative controls FE_PREFETCH_NEG=1 /
  =noguard give other IR.
- The refusals formal A109 relies on (no opt is needed: a refused kernel is written out byte for byte): C0 >= N (A109's
  correction: C0 < N is REQUIRED), a bound printed negative (N < 1), N > the row's extent (B), and a store (K0).
- A CSRC without a directory part (os.listdir('') raised FileNotFoundError before the landing's guard).
- FE_PREFETCH, the candidate's opt-in, is removed: any value but 1 (the pf_ab arm's) is refused, as test_exitmerge.py.
"""
import os
import shutil
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
FE = os.path.join(HERE, "fe_prefetch.py")
IR = os.path.join(HERE, "testdata", "prefetch_ns_search.ll")
CSRC = os.path.join(ROOT, "kernels", "ns_search", "ns_search.c")
OPT = os.path.join(ROOT, "dynamatic", "build", "llvm-project", "bin", "opt")
HAVE_OPT = os.path.isfile(OPT)
FE_ENV = ("FE_PREFETCH", "FE_PREFETCH_NEG", "FE_EXITMERGE", "FE_EXITMERGE_NEG", "FE_EXITMERGE_A110", "FE_A110_ENTRY")
INNER_PHI = "%.019 = phi i32 [ 0, %8 ], [ %30, %29 ]"
INNER_TEST = "%31 = icmp ult i32 %30, 5"


def env(**kv):
    e = dict(os.environ)
    for k in FE_ENV:
        e.pop(k, None)
    e.update(kv)
    return e


def pf(tmp_path, text=None, csrc=CSRC, cwd=None, opt="/nonexistent/opt", **kv):
    src = tmp_path / "in.ll"
    src.write_text(open(IR).read() if text is None else text)
    out = tmp_path / "out.ll"
    r = subprocess.run([sys.executable, FE, str(src), str(out), opt, "ns_search", csrc], capture_output=True, text=True,
                       env=env(**kv), cwd=cwd)
    return r, src.read_text(), out


def variant(old, new):
    t = open(IR).read()
    assert t.count(old) == 1, old
    return t.replace(old, new)


@pytest.mark.skipif(not HAVE_OPT, reason="needs opt at <repo>/dynamatic/build/llvm-project/bin")
def test_rewrites_ns_search(tmp_path):
    r, src, out = pf(tmp_path, opt=OPT)
    assert r.returncode == 0, r.stderr[-600:]
    assert "ns_search 1 loop(s) rewritten" in r.stdout, r.stdout
    assert "l in [0, 5) ult, row 5" in r.stdout and "1 found-path reload(s) reused" in r.stdout, r.stdout
    o = out.read_text()
    assert o != src and "%bdcpf0.i = select i1" in o and "%bdcpf0.v = phi i32" in o
    # NEG=1 (off by one) and NEG=noguard (no bound guard): other IR, and they say so
    for neg, mark in (("1", "[NEG=1: off by one"), ("noguard", "[NEG=noguard: no bound guard")):
        d = tmp_path / neg
        d.mkdir()
        rn, _, on = pf(d, opt=OPT, FE_PREFETCH_NEG=neg)
        assert rn.returncode == 0 and mark in rn.stdout, rn.stdout + rn.stderr[-300:]
        assert on.read_text() != o


@pytest.mark.parametrize("old,new,why", [
    (INNER_PHI, INNER_PHI.replace("[ 0, %8 ]", "[ 5, %8 ]"), "C0 = 5 >= N = 5"),
    (INNER_TEST, INNER_TEST.replace(", 5", ", -3"), "the latch bound N = -3 is not a positive constant"),
    (INNER_TEST, INNER_TEST.replace(", 5", ", 6"), "N = 6 > the row's extent 5"),
    ("  %28 = add nsw i32 %21, %27\n", "  %28 = add nsw i32 %21, %27\n  store i32 %28, ptr %2, align 4\n",
     "K0: the kernel writes memory or calls (store i32 %bdcp.28"),
])
def test_refusals(tmp_path, old, new, why):
    r, src, out = pf(tmp_path, variant(old, new))
    assert r.returncode == 0, r.stderr[-600:]
    assert "ns_search nothing rewritten" in r.stdout and why in r.stdout, r.stdout
    assert out.read_text() == src


def test_csrc_without_directory(tmp_path):
    for f in ("ns_search.c", "ns_search.h"):
        shutil.copy(os.path.join(ROOT, "kernels", "ns_search", f), tmp_path / f)
    r, src, out = pf(tmp_path, variant(INNER_TEST, INNER_TEST.replace(", 5", ", -3")), csrc="ns_search.c",
                     cwd=str(tmp_path))
    assert r.returncode == 0, r.stderr[-600:]
    assert "the latch bound N = -3 is not a positive constant" in r.stdout, r.stdout
    assert out.read_text() == src


@pytest.mark.parametrize("val,refused", [("0", True), ("no", True), ("", False), ("1", False)])  # bash: empty = unset
def test_removed_knob(val, refused):
    # a kernel that does not exist: frontend.sh stops before it writes anything (the refusal comes first)
    r = subprocess.run(["bash", os.path.join(HERE, "frontend.sh"), "no_such_kernel_4g"], capture_output=True, text=True,
                       env=env(FE_PREFETCH=val))
    assert ("FE_PREFETCH=%s: removed" % val in r.stdout) == refused, r.stdout[-300:]
    assert r.returncode == 2
