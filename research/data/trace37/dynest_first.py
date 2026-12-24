#!/usr/bin/env python3
"""dynest_first.py FIXTURE_DIR KERNEL VEC [args] -- research/tools/suite/dynamatic_est.py with FIXTURE_DIR searched
BEFORE build/frontend (its --fixtures is searched after, so an x4 fixture of a kernel that also has an x2 one in
build/frontend is shadowed). Nothing else changed: the module's own main() runs."""
import sys, os, importlib.util
R = os.path.join(os.environ["SHARED"], "helpers/trace37/wt")
spec = importlib.util.spec_from_file_location("dynamatic_est", os.path.join(R, "research/tools/suite/dynamatic_est.py"))
m = importlib.util.module_from_spec(spec); sys.modules["dynamatic_est"] = m; spec.loader.exec_module(m)
first = os.path.abspath(sys.argv[1]); orig = m.fixture_dirs
m.fixture_dirs = lambda extra: [first] + orig(extra)
sys.argv = [sys.argv[0]] + sys.argv[2:]
m.main()
