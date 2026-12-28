"""Flow v29 removed four knobs (BDC_TRIP_FUSE, BDC_TRIP_SPLIT, BD_SKEW_GATE_LAPS_OFF, X4_ALWAYS).  Audit T265 (2026-12-15):
set to the value that used to switch v29's code OFF, they were ignored, so a "v28 control" run at HEAD built v29 silently.
They are now refused; the v29 A/B arms' own values (1 / 3 / 1 / 1) still pass, so older specs rebuild as before.
Each case fails on the code before the refusal (the import / script exits 0 there)."""
import os
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)


def run(cmd, **env):
    e = dict(os.environ)
    for k in ("BDC_TRIP_FUSE", "BDC_TRIP_SPLIT", "BD_SKEW_GATE_LAPS_OFF", "X4_ALWAYS"):
        e.pop(k, None)
    e.update(env)
    return subprocess.run(cmd, cwd=HERE, env=e, capture_output=True, text=True)


@pytest.mark.parametrize("name,val,refused", [
    ("BDC_TRIP_FUSE", "0", True), ("BDC_TRIP_FUSE", "", True), ("BDC_TRIP_FUSE", "1", False),
    ("BDC_TRIP_SPLIT", "1", True), ("BDC_TRIP_SPLIT", "2", True), ("BDC_TRIP_SPLIT", "0", True),
    ("BDC_TRIP_SPLIT", "3", False),
])
def test_emit_refuses(name, val, refused):
    r = run([sys.executable, "-c", "import emit; print('imported')"], **{name: val})
    if refused:
        assert r.returncode != 0 and "removed in flow v29" in r.stderr, (r.returncode, r.stderr[-300:])
    else:
        assert r.returncode == 0 and "imported" in r.stdout, r.stderr[-300:]


def test_emit_unset_imports():
    r = run([sys.executable, "-c", "import emit; print('imported')"])
    assert r.returncode == 0 and "imported" in r.stdout


@pytest.mark.parametrize("val,refused", [("0", True), ("", True), ("yes", True), ("1", False)])
def test_skew_refuses(val, refused):
    r = run([sys.executable, os.path.join(ROOT, "cells/verify/skew.py")], BD_SKEW_GATE_LAPS_OFF=val)
    out = r.stdout + r.stderr
    assert ("removed in flow v29" in out) == refused, out[-300:]
    if refused:
        assert r.returncode != 0


@pytest.mark.parametrize("val,refused", [("0", True), ("no", True), ("", False), ("1", False)])  # bash: empty = unset
def test_suite_x4_refuses(tmp_path, val, refused):
    # suite_x4.sh checks X4_ALWAYS before it runs anything; with SUITE_TAG set it stops at its first check instead, so the
    # refusal must come first: run it with a RUNS of its own and a kernel that does not exist
    r = run(["bash", os.path.join(ROOT, "research/tools/suite/suite_x4.sh"), "no_such_kernel", "1"],
            X4_ALWAYS=val, RUNS=str(tmp_path), SUITE_TAG="")
    bad = "BAD-ENV (X4_ALWAYS" in r.stdout
    assert bad == refused, r.stdout[-300:]
