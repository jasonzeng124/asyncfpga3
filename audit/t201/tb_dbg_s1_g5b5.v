`timescale 1ps/1ps
module tb_dbg;
    top dut ();
    `include "grp_signals.vh"
    initial begin
        force `HOLD6 = 1; force `HOLD7 = 0; force `HOLD8 = 1; force `HOLD9 = 1'b1;
        #40000; force `HOLD9 = 1'b0;
        #60000; $finish;
    end
    always @(dut.n5669 or dut.n5536 or dut.n5667 or dut.n5532 or dut.n5529 or dut.n5528)
        if ($time > 39000) $display("%0d a=%b d8=%b clk=%b q=%b p=%b fb=%b", $time, dut.n5669, dut.n5536, dut.n5667, dut.n5532, dut.n5529, dut.n5528);
endmodule
