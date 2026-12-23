#!/usr/bin/env python3
"""run_variant.py VARIANT ARGS... -- research/tools/signoff_size.py's main() with its A/B define VARIANT set ("a": no CRPR
credit, the NEG of test_equal.py; "b": the flow's). A TEST TOOL."""
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[5] / "research" / "tools"))
import signoff_size as SS  # noqa: E402
SS.VARIANT = sys.argv[1]
sys.argv = [SS.__file__] + sys.argv[2:]
sys.exit(SS.main())
