#!/usr/bin/env python3
"""dsp_unit_gen.py OUTDIR SEED [NSTEP] -- a unit test of DSP48E1_DSP48E1's output timing: one instance with horner's
delays, its A / B / C bits each behind its own transport delay (a routed skew), driven by NSTEP random changes at
random intervals; tb prints every change of P / PCOUT / ACOUT with its time. Same files for iverilog and CVC
(cvc_prep.py rewrites net.v's instance). Writes OUTDIR/tb.v, OUTDIR/net.v."""
import os, random, sys
out, seed = sys.argv[1], int(sys.argv[2]); nstep = int(sys.argv[3]) if len(sys.argv) > 3 else 400
rnd = random.Random(seed)
os.makedirs(out, exist_ok=True)
prm = ".ZMUX(%d), .ACASC(0), .TA_ACOUT(335), .TA_P(1354), .TA_PCOUT(1416), .TALUMODE_ACOUT(2290), .TALUMODE_P(797), " \
      ".TALUMODE_PCOUT(858), .TB_ACOUT(3850), .TB_P(1282), .TB_PCOUT(1344), .TC_ACOUT(2020), .TC_P(657), .TC_PCOUT(719), " \
      ".TCARRYIN_ACOUT(1610), .TCARRYIN_P(597), .TCARRYIN_PCOUT(660), .TOPMODE_P(872)" % (3 if seed % 2 else 0)
W = {"A": 30, "B": 18, "C": 48}
ports = []
for g, w in W.items():
    ports += [".%s%d(%s_d[%d])" % (g, i, g.lower(), i) for i in range(w)]
for g, w in (("ACIN", 30), ("PCIN", 48), ("D", 25), ("BCIN", 18)):
    ports += [".%s%d(1'b0)" % (g, i) for i in range(w)]
ports += [".OPMODE%d(1'b%d)" % (i, (0b0110101 >> i) & 1) for i in range(7)]
ports += [".ALUMODE%d(1'b0)" % i for i in range(4)] + [".CARRYINSEL%d(1'b0)" % i for i in range(3)]
ports += [".CARRYIN(1'b0)", ".CLK(1'b0)"] + [".%s(1'b0)" % p for p in "CEA1 CEA2 CEB1 CEB2 CEC CEM CEP RSTA RSTB RSTC RSTM RSTP".split()]
ports += [".P%d(p[%d])" % (i, i) for i in range(48)] + [".PCOUT%d(pc[%d])" % (i, i) for i in range(48)]
ports += [".ACOUT%d(ac[%d])" % (i, i) for i in range(30)] + [".BCOUT%d(bc[%d])" % (i, i) for i in range(18)]
net = ["`timescale 1ps/1ps", "module dspw (input wire [29:0] a_d, input wire [17:0] b_d, input wire [47:0] c_d,",
       "    output wire [47:0] p, output wire [47:0] pc, output wire [29:0] ac, output wire [17:0] bc);",
       "  DSP48E1_DSP48E1 #(%s) c_000001 (%s);" % (prm, ", ".join(ports)), "endmodule"]
open(os.path.join(out, "net.v"), "w").write("\n".join(net) + "\n")
tb = ["`timescale 1ps/1ps", "module tb;", "  reg [29:0] a_s = 0, a_d = 0; reg [17:0] b_s = 0, b_d = 0; reg [47:0] c_s = 0, c_d = 0;",
      "  wire [47:0] p, pc; wire [29:0] ac; wire [17:0] bc;", "  dspw u (.a_d(a_d), .b_d(b_d), .c_d(c_d), .p(p), .pc(pc), .ac(ac), .bc(bc));"]
for g, w in W.items():
    for i in range(w):
        tb.append("  always @(%s_s[%d]) %s_d[%d] <= #%d %s_s[%d];" % (g.lower(), i, g.lower(), i, rnd.randint(0, 900), g.lower(), i))
tb += ["  always @(p) $display(\"%0t P %h\", $time, p);", "  always @(pc) $display(\"%0t PC %h\", $time, pc);",
       "  always @(ac) $display(\"%0t AC %h\", $time, ac);", "  initial begin"]
for _ in range(nstep):
    g = rnd.choice("ABCAB")
    w = W[g]
    v = rnd.getrandbits(w) if rnd.random() < 0.6 else (1 << rnd.randrange(w))
    tb.append("    #%d %s_s = %s_s ^ %d'h%x;" % (rnd.choice([rnd.randint(1, 400), rnd.randint(400, 3000)]), g.lower(), g.lower(), w, v))
tb += ["    #20000 $finish;", "  end", "endmodule"]
open(os.path.join(out, "tb.v"), "w").write("\n".join(tb) + "\n")
