// tb_toggle.v -- event-driven GLS of ONE group of toggle_ro_top on the netlist
// decoded from the bitstream (cells/gls/fid/fasm2net.py -> gen.py), with the
// prjxray delays re-keyed onto it.  Every group holds one ring of every kind
// (KIND[(g+b)%8]: L8 B1 T1 B2 T4 L16 B4 T8), each at its own placement.
//
//   vvp ... +GROUP=g [+TEND=ns] [+WARM=ns]      (g = 0..7, default 0)
//
// BSCAN is prims.v's passive stub, so nothing on the netlist changes hold; the
// bench forces hold[9:6] (the group select) the way the board's JTAG sets it.
// Every ring LUT starts X, and ~X is X, so the rings are first PARKED: hold[9:6]
// = 8 (no ring) for 40 ns -- en = 0 everywhere, each NAND drives 1 and the chain
// fills with defined values -- then hold[9:6] = g, which is exactly the board's
// "select the group" step.  Nothing else is touched.  (Until 2026-11-29 this
// bench ran group 0 only, by releasing hold[9]: claude/audit T201 found a T1 ring
// of group 5 dead that it never ran.)
//
// Reports, per slot b, the mean period of ring_fb[g*8+b] (the NAND output, the
// node the slot mux taps) over the rising edges after WARM ns, as
//     RING <g> <b> <period_ps> <edges>        or      RING <g> <b> DEAD <edges>
`timescale 1ps/1ps
module tb_toggle;
    top dut ();
    `include "toggle_signals.vh"   // `HOLD6..`HOLD9, `FB0..`FB63 (toggle_gls.sh writes it)

    integer tend, warm, grp;
    integer n [0:7];
    time t0 [0:7];
    time t1 [0:7];
    reg [3:0] gsel;
    wire [63:0] fball = {`FB63, `FB62, `FB61, `FB60, `FB59, `FB58, `FB57, `FB56,
                         `FB55, `FB54, `FB53, `FB52, `FB51, `FB50, `FB49, `FB48,
                         `FB47, `FB46, `FB45, `FB44, `FB43, `FB42, `FB41, `FB40,
                         `FB39, `FB38, `FB37, `FB36, `FB35, `FB34, `FB33, `FB32,
                         `FB31, `FB30, `FB29, `FB28, `FB27, `FB26, `FB25, `FB24,
                         `FB23, `FB22, `FB21, `FB20, `FB19, `FB18, `FB17, `FB16,
                         `FB15, `FB14, `FB13, `FB12, `FB11, `FB10, `FB9,  `FB8,
                         `FB7,  `FB6,  `FB5,  `FB4,  `FB3,  `FB2,  `FB1,  `FB0};
    wire [7:0] fb = fball[grp * 8 +: 8];
    integer k;

    initial begin
        tend = 3000; warm = 200; grp = 0;
        if ($value$plusargs("TEND=%d", tend)) ;
        if ($value$plusargs("WARM=%d", warm)) ;
        if ($value$plusargs("GROUP=%d", grp)) ;
        for (k = 0; k < 8; k = k + 1) begin n[k] = 0; t0[k] = 0; t1[k] = 0; end
        // constant forces, re-issued: iverilog does not follow a force whose right side is a reg's bit
        force `HOLD9 = 1'b1; force `HOLD8 = 1'b0; force `HOLD7 = 1'b0; force `HOLD6 = 1'b0;
        #40000;
        gsel = grp[3:0];
        if (gsel[3]) force `HOLD9 = 1'b1; else force `HOLD9 = 1'b0;
        if (gsel[2]) force `HOLD8 = 1'b1; else force `HOLD8 = 1'b0;
        if (gsel[1]) force `HOLD7 = 1'b1; else force `HOLD7 = 1'b0;
        if (gsel[0]) force `HOLD6 = 1'b1; else force `HOLD6 = 1'b0;
        #(tend * 1000);
        for (k = 0; k < 8; k = k + 1)
            if (n[k] > 1)
                $display("RING %0d %0d %0d %0d", grp, k, (t1[k] - t0[k]) / (n[k] - 1), n[k]);
            else
                $display("RING %0d %0d DEAD %0d", grp, k, n[k]);
        $finish;
    end

    genvar gb;
    generate for (gb = 0; gb < 8; gb = gb + 1) begin : mon
        always @(posedge fb[gb]) if ($time > warm * 1000) begin
            if (n[gb] == 0) t0[gb] = $time;
            t1[gb] = $time;
            n[gb] = n[gb] + 1;
        end
    end endgenerate
endmodule
