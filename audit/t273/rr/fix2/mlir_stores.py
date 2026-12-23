"""mlir_stores.py RS SHARED SCOPE -- per kernel/front: memref.store count in the fixture cf.mlir (the C lowered, before
handshake) and handshake store ops in the staged on-merges hw.mlir. Independent of pick.py / rtl_scan."""
import os, re, sys
rs, sh, scope = sys.argv[1:4]
for l in open(scope):
    if l.startswith("#") or not l.strip():
        continue
    kf, k, form, front, fx = l.rstrip("\n").split("\t")[:5]
    if fx.startswith("SHARED:"):
        cf = os.path.join(sh, "dyn38", fx[7:], "comp", "cf.mlir")
        if not os.path.exists(cf):
            cf = os.path.join(sh, "dyn38", fx[7:], k, "comp", "cf.mlir")
    else:
        cf = os.path.join(rs, fx, k, "comp", "cf.mlir")
    ncf = len(re.findall(r"memref\.store", open(cf).read())) if os.path.exists(cf) else -1
    hw = os.path.join(sh, "dyn38", front, k, "hw.mlir")
    if os.path.exists(hw):
        s = open(hw).read()
        nhw = len(re.findall(r'hw\.instance "store\d*"', s)) or len(re.findall(r"handshake\.store|store_op|\bstore\d+\b", s))
    else:
        nhw = -1
    print("%s\tcf_memref_store=%d\thw_store_inst=%d\t%s" % (kf, ncf, nhw, cf if ncf < 0 else ""))
