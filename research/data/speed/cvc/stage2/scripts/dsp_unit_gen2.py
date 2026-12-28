#!/usr/bin/env python3
"""dsp_unit_gen2.py OUTDIR SEED NSTEP ZMUX [UNIQUE] -- DSP48E1 output-timing unit test shaped like the netlist: every A / B / C
(and PCIN when ZMUX is 1 or 5) bit reaches the DSP through its own ICBUF (prims.v, transport NBA, a routed delay) on a
scalar wire. Stimulus: NSTEP random changes at random times. UNIQUE=1: the delays and times are chosen so no two DSP
input bits ever change at the same ps (writes OUTDIR/collisions.txt either way: the times where two or more did).
tb prints every change of P / PCOUT / ACOUT. Same files for iverilog and CVC (cvc_prep.py rewrites net.v)."""
import os, random, sys
out, seed, nstep, zmux = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
uniq = len(sys.argv) > 5 and sys.argv[5] == "1"
rnd = random.Random(seed)
os.makedirs(out, exist_ok=True)
prm = ".ZMUX(%d), .ACASC(0), .TA_ACOUT(335), .TA_P(1354), .TA_PCOUT(1416), .TALUMODE_ACOUT(2290), .TALUMODE_P(797), " \
      ".TALUMODE_PCOUT(858), .TB_ACOUT(3850), .TB_P(1282), .TB_PCOUT(1344), .TC_ACOUT(2020), .TC_P(657), .TC_PCOUT(719), " \
      ".TPCIN_P(1101), .TPCIN_PCOUT(1163), .TCARRYIN_ACOUT(1610), .TCARRYIN_P(597), .TCARRYIN_PCOUT(660), .TOPMODE_P(872)" % zmux
W = {"A": 30, "B": 18, "C": 48, "PCIN": 48}
drv = ["A", "B", "C"] + (["PCIN"] if zmux in (1, 5) else [])
used = set()
dly = {}
for g in drv:
    for i in range(W[g]):
        while True:
            d = rnd.randint(0, 900) * (7 if uniq else 1) + (rnd.randint(0, 6) if uniq else 0)
            if not uniq or d not in used:
                break
        used.add(d)
        dly[(g, i)] = d
ports, icb = [], []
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
ports += [".CARRYIN(1'b0)", ".CLK(1'b0)"] + [".%s(1'b0)" % p for p in "CEA1 CEA2 CEB1 CEB2 CEC CEM CEP RSTA RSTB RSTC RSTM RSTP".split()]
ports += [".P%d(p[%d])" % (i, i) for i in range(48)] + [".PCOUT%d(pc[%d])" % (i, i) for i in range(48)]
ports += [".ACOUT%d(ac[%d])" % (i, i) for i in range(30)] + [".BCOUT%d(bc[%d])" % (i, i) for i in range(18)]
net = ["`timescale 1ps/1ps", "module dspw (input wire [29:0] a_s, input wire [17:0] b_s, input wire [47:0] c_s, input wire [47:0] pcin_s,",
       "    output wire [47:0] p, output wire [47:0] pc, output wire [29:0] ac, output wire [17:0] bc);"] + icb + \
      ["  DSP48E1_DSP48E1 #(%s) c_000001 (%s);" % (prm, ", ".join(ports)), "endmodule"]
open(os.path.join(out, "net.v"), "w").write("\n".join(net) + "\n")
tb = ["`timescale 1ps/1ps", "module tb;", "  reg [29:0] a_s = 0; reg [17:0] b_s = 0; reg [47:0] c_s = 0, pcin_s = 0;",
      "  wire [47:0] p, pc; wire [29:0] ac; wire [17:0] bc;",
      "  dspw u (.a_s(a_s), .b_s(b_s), .c_s(c_s), .pcin_s(pcin_s), .p(p), .pc(pc), .ac(ac), .bc(bc));",
      "  always @(p) $display(\"%0t P %h\", $time, p);", "  always @(pc) $display(\"%0t PC %h\", $time, pc);",
      "  always @(ac) $display(\"%0t AC %h\", $time, ac);", "  initial begin"]
t, arr, cur = 0, {}, {g: 0 for g in drv}
for _ in range(nstep):
    g = rnd.choice(drv)
    v = rnd.getrandbits(W[g]) if rnd.random() < 0.6 else (1 << rnd.randrange(W[g]))
    st = rnd.choice([rnd.randint(1, 400), rnd.randint(400, 3000)]) * (7 * 7000 if uniq else 1)
    t += st
    tb.append("    #%d %s_s = %s_s ^ %d'h%x;" % (st, g.lower(), g.lower(), W[g], v))
    for i in range(W[g]):
        if v >> i & 1:
            arr.setdefault(t + dly[(g, i)], []).append("%s%d" % (g, i))
tb += ["    #20000 $finish;", "  end", "endmodule"]
open(os.path.join(out, "tb.v"), "w").write("\n".join(tb) + "\n")
col = sorted(k for k, v in arr.items() if len(v) > 1)
open(os.path.join(out, "collisions.txt"), "w").write("".join("%d %s\n" % (k, " ".join(arr[k])) for k in col))
print("dsp_unit_gen2: seed %d zmux %d steps %d, %d input-change times with >1 bit" % (seed, zmux, nstep, len(col)))
