// positive control for tm12s2_perarg.v's mechanism (forcing the request's per-sink copies), test_memory_12 s2 smax:
// a_start's two copies of the request (w13555 / w13561, ICBUF D 1705 from Q n2120) held HIGH 50 ns past their normal
// fall; every other sink untouched.  If a_start's fall is on the critical chain the window lengthens.
module bf_mon;
    integer nh; initial nh = 0;
    always @(negedge tb_ps.dut.n2120) if (tb_ps.dut.w13555 === 1'b1) begin
        force tb_ps.dut.w13555 = 1'b1; force tb_ps.dut.w13561 = 1'b1; nh = nh + 1;
        #(1705 + 50000) release tb_ps.dut.w13555; release tb_ps.dut.w13561;
        #1 if (tb_ps.dut.w13555 !== 1'b0) $display("BFALL-ERROR holdA copy %b at %0t", tb_ps.dut.w13555, $time);
        $display("BFALL holdA n=%0d released=%0d", nh, $time);
    end
endmodule
