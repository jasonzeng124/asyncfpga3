"""bdc/fe_intrin.py (bdc/frontend.sh step 4i): the kernel's integer intrinsic calls as plain integer operations
(research/data/intrin/README.md). A kernel with nothing to rewrite comes out byte for byte; each rewritten form is
checked natively against LLVM's own lowering of the intrinsic (research/data/intrin/diff_intrin.py), and a wrong form
(FE_INTRIN_NEG) must fail that check."""
import os
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
FE = os.path.join(HERE, "fe_intrin.py")
LLVM = os.path.join(REPO, "dynamatic", "build", "llvm-project", "bin")
OPT = os.path.join(LLVM, "opt")
HAVE_LLVM = os.access(OPT, os.X_OK) and os.access(os.path.join(LLVM, "clang"), os.X_OK)


def run(tmp_path, text, kern="k", env=None, opt=True):
    src, dst = tmp_path / "in.ll", tmp_path / "out.ll"
    src.write_bytes(text.encode())
    args = [sys.executable, FE, str(src), str(dst), kern] + ([OPT] if opt and HAVE_LLVM else [])
    r = subprocess.run(args, capture_output=True, text=True, env=dict(os.environ, **(env or {})))
    out = dst.read_bytes().decode() if dst.exists() else None
    return r.returncode, r.stdout + r.stderr, out


MAIN = """define dso_local i32 @main() #0 {
  %1 = call i32 @llvm.abs.i32(i32 -7, i1 true)
  call void @llvm.memcpy.p0.p0.i64(ptr null, ptr null, i64 0, i1 false)
  ret i32 %1
}
declare i32 @llvm.abs.i32(i32, i1 immarg) #1
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1 immarg)
"""


def test_nothing_to_do_is_byte_identical(tmp_path):
    # no intrinsic in the kernel (main's calls are not the kernel's), odd spacing and no final newline kept
    text = "; x\ndefine dso_local i32 @k(i32 noundef %0) #0 {\n  %2 = add  nsw i32 %0, 1\n  ret i32 %2\n}\n\n" + MAIN + "!0 = !{}"
    rc, msg, out = run(tmp_path, text)
    assert rc == 0 and out == text
    assert "no intrinsic call rewritten" in msg and "unchanged" in msg


def test_minmax_and_vectors_are_left(tmp_path):
    text = ("define i32 @k(i32 %a, i32 %b, <4 x i32> %v) {\n  %1 = call i32 @llvm.smax.i32(i32 %a, i32 %b)\n"
            "  %2 = call <4 x i32> @llvm.abs.v4i32(<4 x i32> %v, i1 false)\n  ret i32 %1\n}\n"
            "declare i32 @llvm.smax.i32(i32, i32)\ndeclare <4 x i32> @llvm.abs.v4i32(<4 x i32>, i1)\n")
    rc, msg, out = run(tmp_path, text)
    assert rc == 0 and out == text
    assert "smax.i32 x1" in msg and "abs.v4i32 x1" in msg


def test_external_call_named(tmp_path):
    text = ("define i32 @k(i32 %a) {\n  %1 = call i32 @port_A(i32 noundef %a) #2\n  ret i32 %a\n}\n"
            "declare i32 @port_A(i32 noundef) #1\n")
    rc, msg, out = run(tmp_path, text)
    assert rc == 0 and out == text and "@port_A (no body) x1" in msg


def test_abs_form(tmp_path):
    text = ("define i32 @k(i32 %a) {\n  %1 = call i32 @llvm.abs.i32(i32 %a, i1 true)\n  ret i32 %1\n}\n"
            "declare i32 @llvm.abs.i32(i32, i1 immarg)\n")
    rc, msg, out = run(tmp_path, text)
    assert rc == 0, msg
    assert ("  %bdc.in.1.1 = sub i32 0, %a\n  %bdc.in.1.2 = icmp slt i32 %a, 0\n"
            "  %1 = select i1 %bdc.in.1.2, i32 %bdc.in.1.1, i32 %a\n") in out
    assert "@llvm.abs.i32(i32 %a" not in out and "rewrote abs.i32 x1" in msg


def test_fshl_constant_and_variable(tmp_path):
    text = ("define i64 @k(i64 %a, i64 %b, i64 %s) {\n  %1 = tail call i64 @llvm.fshl.i64(i64 %a, i64 %b, i64 1)\n"
            "  %2 = call i64 @llvm.fshl.i64(i64 %1, i64 %b, i64 %s)\n  %3 = call i64 @llvm.fshl.i64(i64 %2, i64 %b, i64 128)\n"
            "  ret i64 %3\n}\ndeclare i64 @llvm.fshl.i64(i64, i64, i64)\n")
    rc, msg, out = run(tmp_path, text)
    assert rc == 0, msg
    assert "%bdc.in.1.1 = shl i64 %a, 1\n  %bdc.in.1.2 = lshr i64 %b, 63\n  %1 = or i64 %bdc.in.1.1, %bdc.in.1.2" in out
    assert "%bdc.in.2.1 = and i64 %s, 63" in out           # the amount modulo 64, which Dynamatic's import omits
    assert "%3 = or i64 %2, 0" in out                       # 128 mod 64 = 0: fshl is its first operand
    assert "call" not in out.split("define")[1].split("}")[0]


def test_unexpected_shape_stops(tmp_path):
    text = ("define i32 @k(i32 %a) {\n  %1 = call i32 @llvm.abs.i32(i32 %a, i1 true), !dbg !5\n  ret i32 %1\n}\n"
            "declare i32 @llvm.abs.i32(i32, i1 immarg)\n")
    rc, msg, out = run(tmp_path, text)
    assert rc != 0 and "unexpected shape" in msg


def test_frontend_runs_it_before_ifconv():
    fe = open(os.path.join(HERE, "frontend.sh")).read()
    i, j = fe.find("python3 bdc/fe_intrin.py"), fe.find("python3 bdc/fe_ifconv.py")
    assert 0 < i < j


@pytest.mark.skipif(not HAVE_LLVM, reason="dynamatic's clang / opt not present")
def test_native_differential_and_its_negative_control(tmp_path):
    d = os.path.join(REPO, "research", "data", "intrin", "diff_intrin.py")
    sel = ["abs", "fshl", "ctpop", "usub.sat"]
    r = subprocess.run([sys.executable, d, str(tmp_path / "pos")] + sel, capture_output=True, text=True)
    assert r.returncode == 0 and "DIFF PASS" in r.stdout, r.stdout[-2000:]
    for f in sel:
        r = subprocess.run([sys.executable, d, str(tmp_path / ("neg_" + f)), f], capture_output=True, text=True,
                           env=dict(os.environ, FE_INTRIN_NEG=f))
        assert r.returncode != 0 and "DIFF FAIL" in r.stdout, (f, r.stdout[-2000:])
