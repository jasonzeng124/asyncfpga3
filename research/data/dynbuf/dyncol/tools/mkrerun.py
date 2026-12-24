#!/usr/bin/env python3
"""mkrerun.py REQDIR OUTDIR NAME SRC_REQ ARRAY MEM TIME WHY -- a rerun part of dynrj341b rows with no result.txt (helper dyncol 12-24):
the SRC_REQ request's file, byte for byte from 'NAME=' down except NAME (same body, same RT=, same guards); a new #CLUSTER line
(array = the rows' tasks, mem, time) and a header saying why. Refuses if SRC's body (lines after NAME=) differs from the other
sources named in --same (all dynrj341b parts of one routes file share the body)."""
import sys, re, os
reqdir, outdir, name, src, arr, mem, tim, why = sys.argv[1:9]
same = sys.argv[9:]
L = open(os.path.join(reqdir, src + ".sh")).read().split("\n")
i = next(k for k, l in enumerate(L) if l.startswith("NAME="))
body = L[i + 1:]
for s in same:
    M = open(os.path.join(reqdir, s + ".sh")).read().split("\n")
    j = next(k for k, l in enumerate(M) if l.startswith("NAME="))
    if M[j + 1:] != body: sys.exit("body of %s differs from %s" % (s, src))
cl = L[1]; assert cl.startswith("#CLUSTER ")
m = re.match(r"#CLUSTER array=\S+ cores=(\d+) mem=\S+ time=\d+$", cl); assert m, cl
hdr = ["#!/bin/bash", "#CLUSTER array=%s cores=%s mem=%s time=%s" % (arr, m.group(1), mem, tim)]
hdr += ["# " + l for l in why.split("\n")]
hdr += ["# BODY: %s's lines from NAME= down, byte for byte except NAME (same RT=, LC_ALL, guards, patch loop)%s." % (src, (" = " + ", ".join(same) + "'s") if same else "")]
out = "\n".join(hdr + ["NAME=" + name] + body)
open(os.path.join(outdir, name + ".sh"), "w").write(out)
print(name, "array=" + arr, "mem=" + mem, "time=" + tim, "src=" + src)
