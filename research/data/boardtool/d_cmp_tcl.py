# Writes the TCL each script version would hand xsdb for groups 0 and 5 (program True / False), without xsdb.
import importlib.util, pathlib, sys, types
path, outdir, design = sys.argv[1], pathlib.Path(sys.argv[2]), sys.argv[3]
import os
if design != "-":
    os.environ["RO_DESIGN"] = design
spec = importlib.util.spec_from_file_location("rm", path)
m = importlib.util.module_from_spec(spec)
sys.argv = [path]
spec.loader.exec_module(m)
outdir.mkdir(parents=True, exist_ok=True)
m.OUT = outdir; m.RAW = outdir / "raw"; m.BIT = pathlib.Path("/BIT/" + (design if design != "-" else "ro_many_top") + ".bit")
class R: stdout = "stub"; stderr = ""
m.subprocess.run = lambda *a, **k: R()
for g, prog in ((0, True), (5, False)):
    m.run_group(g, prog)
print("wrote", sorted(p.name for p in outdir.glob("*.tcl")))
