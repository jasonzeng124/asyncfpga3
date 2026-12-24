#!/usr/bin/env python3
# syn_gen.py N OUT [kind] -- synthetic netlist for CVC memory scaling: N SLICE_LUTX (OUSE 6/5 mixed, some with
# FB6/META6/TLOOP6 state loops), each input through its own ICBUF, as gen.py writes them.
import random, sys
n = int(sys.argv[1]); out = open(sys.argv[2], "w"); r = random.Random(1)
out.write("`timescale 1ps/1ps\nmodule top();\n")
out.write("  reg clk = 0; always #5000 clk = ~clk;\n  wire n0 = clk;\n")
for i in range(1, n + 1): out.write("  wire n%d;\n" % i)
for i in range(1, n + 1):
    ws = []
    for k in range(6):
        src = r.randrange(0, i)
        out.write("  wire w%d_%d;\n  ICBUF #(.D(%d)) ic_%d_%d (.I(n%d), .O(w%d_%d));\n" % (i, k, r.randrange(50, 3000), i, k, src, i, k))
        ws.append("w%d_%d" % (i, k))
    ou = 6 if r.random() < 0.65 else 5
    extra = ""
    if r.random() < 0.25:
        extra = ", .META%d(1), .TLOOP%d(%d), .FB%d(%d)" % (ou, ou, r.randrange(300, 900), ou, 1 << r.randrange(0, 5))
    out.write("  SLICE_LUTX #(.INIT(64'h%016x), .TA%dO%d(%d), .SEED(%d), .OUSE(%d)%s) c_%d (%s, .O%d(n%d));\n" % (
        r.getrandbits(64), r.randrange(1, 6), ou, r.randrange(50, 150), i, ou, extra, i,
        ", ".join(".A%d(%s)" % (k + 1, w) for k, w in enumerate(ws)), ou, i))
out.write("  initial begin #200000; $display(\"SYN n%d=%%b\", n%d); $finish; end\nendmodule\n" % (n, n))
