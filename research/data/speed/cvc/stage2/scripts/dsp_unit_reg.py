#!/usr/bin/env python3
"""dsp_unit_reg.py OUTDIR SEED NSTEP ZMUX REGS -- dsp_unit_gen2.py's netlist-shaped DSP48E1 test for REGISTERED
configurations (Dynamatic's: A1,Ac1,B1,Bc1[,P1], gen_cover's census): REGS e.g. "AREG=1,ACASCREG=1,BREG=1,BCASCREG=1,PREG=1";
CE* = 1, RST* = 0, CLK from a free-running tb clock through its own ICBUF. Every A / B / C (and PCIN for ZMUX 1 / 5) bit
through its own ICBUF; random changes at random times (collisions allowed; collisions.txt lists them, CLK included).
tb prints every change of P / PCOUT / ACOUT / BCOUT. Same files for iverilog and CVC (dsp_unit_run.sh)."""
import os, random, sys
out, seed, nstep, zmux, regs = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
rnd = random.Random(seed)
os.makedirs(out, exist_ok=True)
rp = ", ".join(".%s(%s)" % tuple(kv.split("=")) for kv in regs.split(",") if kv)
prm = (".ZMUX(%d), .ACASC(0), %s, .TA_ACOUT(335), .TA_P(1354), .TA_PCOUT(1416), .TALUMODE_ACOUT(2290), .TALUMODE_P(797), "
       ".TALUMODE_PCOUT(858), .TB_ACOUT(3850), .TB_P(1282), .TB_PCOUT(1344), .TC_ACOUT(2020), .TC_P(657), .TC_PCOUT(719), "
       ".TPCIN_P(1101), .TPCIN_PCOUT(1163), .TCARRYIN_ACOUT(1610), .TCARRYIN_P(597), .TCARRYIN_PCOUT(660), .TOPMODE_P(872), "
       ".TCLK_P(1611), .TCLK_PCOUT(1673), .TCLK_ACOUT(512)") % (zmux, rp)
W = {"A": 30, "B": 18, "C": 48, "PCIN": 48}
drv = ["A", "B", "C"] + (["PCIN"] if zmux in (1, 5) else [])
dly = {(g, i): rnd.randint(0, 900) for g in drv for i in range(W[g])}
ports, icb = [], ["  wire CLK_w; ICBUF #(.D(%d)) ib_CLK (.I(clk_s), .O(CLK_w));" % rnd.randint(100, 600)]
for g in W:
    for i in range(W[g]):
        if g in drv:
            icb.append("  wire %s_w%d; ICBUF #(.D(%d)) ib_%s%d (.I(%s_s[%d]), .O(%s_w%d));" % (g, i, dly[(g, i)], g, i, g.lower(), i, g, i))
            ports.append(".%s%d(%s_w%d)" % (g, i, g, i))
        else:
            ports.append(".%s%d(1'b0)" % (g, i))
for g, w in (("D", 25), ("ACIN", 30), ("BCIN", 18)):
    ports += [".%s%d(1'b0)" % (g, i) for i in range(w)]
ports += [".OPMODE%d(1'b%d)" % (i, (0b0110101 >> i) & 1) for i in range(7)]
ports += [".ALUMODE%d(1'b0)" % i for i in range(4)] + [".CARRYINSEL%d(1'b0)" % i for i in range(3)]
ports += [".CARRYIN(1'b0)", ".CLK(CLK_w)"] + [".%s(1'b1)" % p for p in "CEA1 CEA2 CEB1 CEB2 CEC CEM CEP".split()]
ports += [".%s(1'b0)" % p for p in "RSTA RSTB RSTC RSTM RSTP".split()]
ports += [".P%d(p[%d])" % (i, i) for i in range(48)] + [".PCOUT%d(pc[%d])" % (i, i) for i in range(48)]
ports += [".ACOUT%d(ac[%d])" % (i, i) for i in range(30)] + [".BCOUT%d(bc[%d])" % (i, i) for i in range(18)]
net = ["`timescale 1ps/1ps", "module dspw (input wire clk_s, input wire [29:0] a_s, input wire [17:0] b_s, input wire [47:0] c_s, input wire [47:0] pcin_s,",
       "    output wire [47:0] p, output wire [47:0] pc, output wire [29:0] ac, output wire [17:0] bc);"] + icb + \
      ["  DSP48E1_DSP48E1 #(%s) c_000001 (%s);" % (prm, ", ".join(ports)), "endmodule"]
open(os.path.join(out, "net.v"), "w").write("\n".join(net) + "\n")
half = rnd.randint(900, 2500)
tb = ["`timescale 1ps/1ps", "module tb;", "  reg clk_s = 0; reg [29:0] a_s = 0; reg [17:0] b_s = 0; reg [47:0] c_s = 0, pcin_s = 0;",
      "  wire [47:0] p, pc; wire [29:0] ac; wire [17:0] bc;",
      "  always #%d clk_s = ~clk_s;" % half,
      "  dspw u (.clk_s(clk_s), .a_s(a_s), .b_s(b_s), .c_s(c_s), .pcin_s(pcin_s), .p(p), .pc(pc), .ac(ac), .bc(bc));",
      "  always @(p) $display(\"%0t P %h\", $time, p);", "  always @(pc) $display(\"%0t PC %h\", $time, pc);",
      "  always @(ac) $display(\"%0t AC %h\", $time, ac);", "  always @(bc) $display(\"%0t BC %h\", $time, bc);", "  initial begin"]
t = 0
for _ in range(nstep):
    g = rnd.choice(drv)
    v = rnd.getrandbits(W[g]) if rnd.random() < 0.6 else (1 << rnd.randrange(W[g]))
    st = rnd.choice([rnd.randint(1, 400), rnd.randint(400, 3000)])
    t += st
    tb.append("    #%d %s_s = %s_s ^ %d'h%x;" % (st, g.lower(), g.lower(), W[g], v))
tb += ["    #20000 $finish;", "  end", "endmodule"]
open(os.path.join(out, "tb.v"), "w").write("\n".join(tb) + "\n")
print("dsp_unit_reg: seed %d zmux %d steps %d regs %s half-period %d" % (seed, zmux, nstep, regs, half))
