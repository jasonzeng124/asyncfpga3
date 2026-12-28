#!/usr/bin/env python3
"""neg_edit.py MODE IN_SDF IN_JSON OUT_DIR -- two route edits of the if_loop_3 s1 r1 route (control = arm route, md5 14e12a9b):
  ripple: +20000 ps on the divider line udivsi0.udly's chain wire into g[60] (every corner): t_flush grows by ~20 ns, so
          rule F must FAIL udivsi0.udly at both corners, patched as HEAD (the patch must not hide a real unflushed line).
  init:   the INIT of uload1.udone$LUT5 and of umem_controller2_uport.umem0.gplain.ubuf each re-written as f(x ^ bit k)
          for the pin the uco row's HEAD path enters (A5 = I2, A6 = I0): both hops flip polarity, so the request now
          reaches umem0.usetup as a FALL (its tap carries it) and ubuf turns that fall into the RISE the row waits for:
          the patched walk MUST take the tap path again (patched t_back = HEAD's 5817 at SLOW on that row)."""
import sys, json, re, os
mode, isdf, ijson, out = sys.argv[1:5]
os.makedirs(out, exist_ok=True)
if mode == "ripple":
    pat = re.compile(r"\(INTERCONNECT bridge_i\.udut\.udivsi0\.udly\.chain\.g\\\[59\\\]\.u/O6 bridge_i\.udut\.udivsi0\.udly\.chain\.g\\\[60\\\]\.u/A\d ")
    n = 0
    with open(os.path.join(out, "xray.sdf"), "w") as f:
        for ln in open(isdf):
            if pat.search(ln):
                ln = re.sub(r"\((-?\d+):(-?\d+):(-?\d+)\)", lambda m: "(%d:%d:%d)" % tuple(int(x) + 20000 for x in m.groups()), ln)
                ln = re.sub(r"/\* FAST_MAX (-?\d+) \*/", lambda m: "/* FAST_MAX %d */" % (int(m.group(1)) + 20000), ln)
                n += 1
            f.write(ln)
    os.symlink(os.path.abspath(ijson), os.path.join(out, "routed.json"))
    print("edited lines", n)
elif mode == "init":
    j = json.load(open(ijson))
    top = list(j["modules"].values())[0]
    n = 0
    for name, pin in (("bridge_i.udut.uload1.udone$LUT5", "A5"), ("bridge_i.udut.umem_controller2_uport.umem0.gplain.ubuf", "A6")):
        c = top["cells"][name]
        k = int(c["attributes"]["X_ORIG_PORT_" + pin][1:])
        init = c["parameters"]["INIT"]; L = len(init)
        bit = lambda a: init[L - 1 - a]
        new = "".join(bit((L - 1 - i) ^ (1 << k)) for i in range(L))
        print(name, pin, "I%d" % k, init[-16:], "->", new[-16:])
        c["parameters"]["INIT"] = new; n += 1
    json.dump(j, open(os.path.join(out, "routed.json"), "w"))
    os.symlink(os.path.abspath(isdf), os.path.join(out, "xray.sdf"))
    print("edited cells", n)
