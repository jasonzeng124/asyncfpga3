#!/usr/bin/env python3
# gen_xdump.py ROUTED_JSON NETS_MAP OUT.v -- PS_MON_GEN hook (cells/gls/ps/build_ps.sh): a VCD of tb_ps.dut's top-level nets
# from 0 to XDUMP_PS (default 3300000 ps), then $finish. Diagnosis only (research iterative_sqrt s4 x8 draw 10403, 2026-12-21).
import os, sys
t = int(os.environ.get("XDUMP_PS", "3300000"))
open(sys.argv[3], "w").write("`timescale 1ps/1ps\nmodule xdump;\n  initial begin $dumpfile(\"xdump.vcd\"); $dumpvars(1, tb_ps.dut); #%d $dumpoff; $finish; end\nendmodule\n" % t)
