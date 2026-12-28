"""gen.py RESEARCH_CHECKOUT OUTDIR NxW... -- bdc_muxn{N}_{W} modules from the (patched) research checkout's own
bdc/emit.py emit_muxn, one file each (formal A121)."""
import sys, os
sys.path.insert(0, os.path.abspath(sys.argv[1]))
os.environ.setdefault("BDC_LINK_FASTFALL", "1")
from bdc import emit
for spec in sys.argv[3:]:
    n, w = map(int, spec.split("x"))
    open(os.path.join(sys.argv[2], f"m{n}_{w}.v"), "w").write(emit.emit_muxn(w, n))
