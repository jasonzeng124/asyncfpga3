// tb_ro_many_fclk.v -- RTL check of hw/ro_many_fclk_top.v (helper boardtool, 2026-12-23).
// Drives the BSCANE2 USER1 DR exactly as hw/ro_many_measure.py's TCL does (u1 / rd, the sticky control word),
// with sim/bd_prims_sim.v's LUT arcs (124 ps per LUT, BUFG 0) and a tb-local PS7 whose FCLKCLK[0] has period TF.
// Per group: constants, echo, then REPS windows of WIN_PS each: clear, (a GAP), run, poison reads of slot 0 and of
// address 14, wait, stop, read slots 0..7 and address 14.  Checks:
//   C1  FCLK count = (t_stop - t_run) / TF within +-3 (the counter counts exactly the window the run bit opens);
//   C2  every slot's period from the FCLK timebase, FCLK x TF / count, within 0.3 % of the ring's true period
//       2 (N + 1) x 124 ps (the quantity the board script computes, with no host time in it);
//   C3  address 14 reads the poison 0xFFFFFFFF while run is high, tag / addr echo correct, no overflow.
// +NEG=1 forces the FCLK0 counter's synchronised run high from the clear on (an ungated counter): the GAP before
// run is then counted too and C1 / C2 must FAIL.  Prints TB_RESULT PASS / FAIL.
`timescale 1ps / 1ps
module PS7 (input MAXIGP0ACLK, output [3:0] FCLKCLK, output [3:0] FCLKRESETN, input [3:0] FCLKCLKTRIGN);
    parameter integer TF = 10000;
    reg c = 1'b0;
    initial begin #(TF / 3); forever #(TF / 2) c = ~c; end
    assign FCLKCLK = {3'b000, c};
    assign FCLKRESETN = 4'hF;
endmodule
module BSCANE2 #(parameter JTAG_CHAIN = 1) (output CAPTURE, output DRCK, output RESET, output RUNTEST, output SEL,
    output SHIFT, output TCK, output TDI, output TMS, output UPDATE, input TDO);
    reg cap = 0, sh = 0, upd = 0, sel = 0, tck = 0, tdi = 0;
    assign CAPTURE = cap; assign SHIFT = sh; assign UPDATE = upd; assign SEL = sel; assign TCK = tck; assign TDI = tdi;
    assign DRCK = 1'b0; assign RESET = 1'b0; assign RUNTEST = 1'b0; assign TMS = 1'b0;
endmodule

module tb;
    localparam integer TCKH = 5000;           // TCK 100 MHz (sim only: the scan protocol, not its speed)
    localparam integer TF = 10000;            // FCLK0 100 MHz
    localparam integer WIN = 10_000_000;      // 10 us window
    localparam integer GAP = 5_000_000;       // 5 us between clear and run
    localparam integer REPS = 2;
    wire lr, lg;
    ro_many_fclk_top dut (.led_red(lr), .led_green(lg));
    defparam dut.ps7_i.TF = TF;
    integer neg = 0, fails = 0, checks = 0;
    reg [9:0] ctrl;
    real t_run, t_stop;

    task tck_pulse; begin #(TCKH) dut.bscan_i.tck = 1; #(TCKH) dut.bscan_i.tck = 0; end endtask
    // one DR scan: capture, 48 shifts (LSB first), update; returns what was captured
    task u1(input [47:0] din, output [47:0] dout); integer i; begin
        dut.bscan_i.sel = 1;
        dut.bscan_i.cap = 1; tck_pulse; dut.bscan_i.cap = 0;
        dut.bscan_i.sh = 1;
        for (i = 0; i < 48; i = i + 1) begin
            dout[i] = dut.sr_tdo; dut.bscan_i.tdi = din[i]; tck_pulse;
        end
        dut.bscan_i.sh = 0;
        dut.bscan_i.upd = 1; tck_pulse; dut.bscan_i.upd = 0;
        dut.bscan_i.sel = 0;
    end endtask
    task rd(input [3:0] a, output [47:0] w); reg [47:0] x; begin u1({38'b0, ctrl} | a, x); u1({38'b0, ctrl} | a, w); end endtask
    task ck(input ok, input [8*80-1:0] what); begin
        checks = checks + 1;
        if (!ok) begin fails = fails + 1; $display("CHECK FAIL: %0s", what); $fflush; end
    end endtask

    function real ringp(input integer g, input integer b); integer n; begin
        case ((g + b) % 4) 0: n = 7; 1: n = 15; 2: n = 31; default: n = 63; endcase
        ringp = 2.0 * (n + 1) * 124.0;
    end endfunction

    task group_run(input integer g); integer rep, a; reg [47:0] w, x; real fw, pm, pt; reg [31:0] fcnt; begin
        ctrl = g << 6;
        u1({38'b0, ctrl}, x);                          // select the group (rings of the others park at 1)
        #(200000);
        rd(8, w);  ck(w[31:0] == 32'hDEADBEEF && w[47:40] == 8'hA5 && w[35:32] == 8, "const 8");
        rd(9, w);  ck(w[31:0] == 32'h5A5A1234, "const 9");
        rd(10, w); ck(w[31:0] == 32'h0, "const 10");
        rd(13, w); ck(w[31:0] == g, "group echo");
        for (rep = 0; rep < REPS; rep = rep + 1) begin
            ctrl = (g << 6) | 10'h20; u1({38'b0, ctrl}, x);       // clear=1
            ctrl = (g << 6);          u1({38'b0, ctrl}, x);       // clear=0
            if (neg) force dut.fsrun = 2'b11;                     // NEG: the FCLK0 counter ungated from here on
            #(GAP);
            ctrl = (g << 6) | 10'h10; u1({38'b0, ctrl}, x);       // run=1 (committed at the update edge)
            t_run = $realtime - TCKH;
            rd(0, w);  ck(w[31:0] == 32'hFFFFFFFF, "poison slot 0");
            rd(14, w); ck(w[31:0] == 32'hFFFFFFFF && w[35:32] == 14 && w[36] == 1, "poison fclk (addr 14)");
            #(WIN);
            ctrl = (g << 6); u1({38'b0, ctrl}, x);                // run=0
            t_stop = $realtime - TCKH;
            if (neg) release dut.fsrun;
            #(100000);
            rd(14, w); fcnt = w[31:0];
            ck(w[47:40] == 8'hA5 && w[35:32] == 14 && w[37] == 0 && w[36] == 0, "fclk tag/addr/ovf");
            fw = fcnt * 1.0 * TF;
            $display("FCLK %0d %0d %012h   fclk_window_ps=%0.0f true_window_ps=%0.0f diff_counts=%0.2f", g, rep, w,
                     fw, t_stop - t_run, (fw - (t_stop - t_run)) / TF); $fflush;
            ck(fw - (t_stop - t_run) <= 3.0 * TF && (t_stop - t_run) - fw <= 3.0 * TF, "C1 fclk count = window / TF +-3");
            for (a = 0; a < 8; a = a + 1) begin
                rd(a, w);
                pm = fw / w[31:0]; pt = ringp(g, a);
                $display("COUNT %0d %0d %0d %012h   period_fclk_ps=%0.2f true_ps=%0.1f err=%0.4f%%", g, rep, a, w, pm,
                         pt, 100.0 * (pm / pt - 1.0)); $fflush;
                ck(w[31:0] != 0 && w[37] == 0 && (pm / pt - 1.0) < 0.003 && (pm / pt - 1.0) > -0.003,
                   "C2 slot period from FCLK within 0.3 %");
            end
        end
    end endtask

    initial begin
        if (!$value$plusargs("NEG=%d", neg)) neg = 0;
        ctrl = 10'h3C0;                                // group 15 first: group 0's rings power up X with en=1
        begin : warm reg [47:0] x; u1({38'b0, ctrl}, x); end
        #(500000);
        $display("start group 3 at %0t", $time); $fflush;
        group_run(3);
        group_run(0);
        $display("TB_RESULT %0s: %0d of %0d checks failed (NEG=%0d)", fails ? "FAIL" : "PASS", fails, checks, neg); $fflush;
        $finish;
    end
endmodule
