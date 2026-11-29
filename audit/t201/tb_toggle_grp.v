// audit T201: event GLS of ONE group of toggle_ro_top (research's tb_toggle.v runs group 0 only).
// Park: hold[9] forced 1 (group >= 8, no ring) for 40 ns while hold[8:6] are forced to the group's bits; then hold[9]
// forced 0 -> group GRP selected (the board's "select the group" step). Reports per slot b the mean period of
// ring_fb[GRP*8+b] over rising edges after WARM ns, and the edge count: RING <b> <period_ps> <edges> | DEAD.
`timescale 1ps/1ps
module tb_toggle_grp;
    top dut ();
    `include "grp_signals.vh"   // `HOLD6..`HOLD9, `FB0..`FB7 of the group, `GRP
    integer tend, warm, k;
    integer n [0:7];
    time t0 [0:7];
    time t1 [0:7];
    wire [7:0] fb = {`FB7, `FB6, `FB5, `FB4, `FB3, `FB2, `FB1, `FB0};
    initial begin
        tend = 3000; warm = 300;
        if ($value$plusargs("TEND=%d", tend)) ;
        if ($value$plusargs("WARM=%d", warm)) ;
        for (k = 0; k < 8; k = k + 1) begin n[k] = 0; t0[k] = 0; t1[k] = 0; end
        force `HOLD6 = (`GRP >> 0) & 1;
        force `HOLD7 = (`GRP >> 1) & 1;
        force `HOLD8 = (`GRP >> 2) & 1;
        force `HOLD9 = 1'b1;
        #40000;
        force `HOLD9 = 1'b0;
        #(tend * 1000);
        for (k = 0; k < 8; k = k + 1)
            if (n[k] > 1) $display("RING %0d %0d %0d", k, (t1[k] - t0[k]) / (n[k] - 1), n[k]);
            else $display("RING %0d DEAD %0d", k, n[k]);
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
