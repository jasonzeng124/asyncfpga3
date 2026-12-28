"""bdc/frontend.sh refuses, before --lower-cf-to-handshake, a cf.cond_br whose two successors are the same block
(bdc/samecond_check.py; formal A110). Dynamatic's lowering wires such a block's differing arguments from the TRUE outputs
on both sides, so the false edge gets the true edge's values: gy7 (step 4h v2) gives wrong values, then a hang.

testdata/a110_gy7_cf_transformed.mlir is formal's gy7 cf_transformed.mlir (origin/claude/formal
formal/tools-A/exitmerge/out/gy7/, made by frontend.sh at e16fce0a4e + fe_exitmerge_v2.patch, FE_UNROLL_N=1 FE_EXITMERGE=1).
The fixtures' cf_mem_interface_marked.mlir (cloud/fixtures/frontend) hold no such branch: the check passes them all.
"""
import glob
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
CHECK = os.path.join(HERE, "samecond_check.py")


def run(path):
    r = subprocess.run([sys.executable, CHECK, path], capture_output=True, text=True)
    return r.returncode, r.stdout


def test_gy7_is_refused():
    rc, out = run(os.path.join(HERE, "testdata", "a110_gy7_cf_transformed.mlir"))
    assert rc == 1
    assert ":29: both successors are ^bb3:" in out


def test_fixtures_pass():
    fx = sorted(glob.glob(os.path.join(HERE, "..", "cloud", "fixtures", "frontend", "*", "comp",
                                       "cf_mem_interface_marked.mlir")))
    assert len(fx) >= 100
    bad = [(f, run(f)) for f in fx]
    bad = [(f, r) for f, r in bad if r[0] != 0]
    assert not bad, bad


def test_two_different_targets_pass_and_unreadable_is_not_vouched(tmp_path):
    ok = tmp_path / "ok.mlir"
    ok.write_text("    cf.cond_br %5, ^bb3(%a : i32), ^bb4(%b : i32) {handshake.name = \"cond_br2\"}\n")
    assert run(str(ok)) == (0, "")
    same = tmp_path / "same.mlir"
    same.write_text("    cf.cond_br %5, ^bb12(%a : i32), ^bb12(%b : i32)\n    cf.cond_br %6, ^bb1, ^bb12\n")
    rc, out = run(str(same))
    assert rc == 1 and out.count("both successors") == 1 and "^bb12" in out
    odd = tmp_path / "odd.mlir"
    odd.write_text("    cf.cond_br %5, ^bb3(%a : i32),\n")
    assert run(str(odd))[0] == 2
