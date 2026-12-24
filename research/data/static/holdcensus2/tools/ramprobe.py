#!/usr/bin/env python3
"""ramprobe.py SDF [dyn_sta args] -- run dyn_sta.main() unchanged, but dump every capture pin's arrival + setup
(RAMB18 pins and the not-analysed pins) to $PROBE_OUT. Read only; imports dyn_sta from $DYN_STA_DIR."""
import os, sys, collections
sys.path.insert(0, os.environ["DYN_STA_DIR"])
import dyn_sta as D
orig = D.sta
def wrapped(arcs, launch, setup, keep=None):
    k = {} if keep is None else keep
    res = orig(arcs, launch, setup, k)
    arr, order = k["arr"], set(k["order"])
    with open(os.environ["PROBE_OUT"], "w") as f:
        for n, su in sorted(setup.items(), key=lambda x: str(x[0])):
            a = arr.get(n)
            st = "ok" if (a is not None and n in order) else ("noarr" if a is None else "unsorted")
            f.write("%s\t%s\t%s\t%s\t%s\n" % (n[0], n[1], st, "-" if a is None else "%.1f" % a,
                                               "-" if a is None else "%.1f" % (a + su)))
    return res
D.sta = wrapped
sys.argv = ["dyn_sta.py"] + sys.argv[1:]
D.main()
