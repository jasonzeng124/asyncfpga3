// positive control for tm12s2_perarg.v's mechanism, test_memory_12 s2 smax: start's own copies of the request (the same
// wires and ICBUF delays as tm12s2_perarg.v) held HIGH 50 ns past their normal fall; a_start's copies untouched.
module bf_mon;
    integer nh; initial nh = 0;
    `define HS(w, d) always @(negedge tb_ps.dut.n2120) if (tb_ps.dut.w === 1'b1) begin force tb_ps.dut.w = 1'b1; #(d + 50000) release tb_ps.dut.w; #1 if (tb_ps.dut.w !== 1'b0) $display("BFALL-ERROR holdB w %b at %0t", tb_ps.dut.w, $time); end
    `HS(w13439, 976)
    `HS(w13445, 976)
    `HS(w13532, 1714)
    `HS(w13538, 1714)
    `HS(w13573, 1483)
    `HS(w13690, 1092)
    `HS(w13696, 1092)
    `HS(w15040, 1312)
    `HS(w17466, 1279)
    always @(negedge tb_ps.dut.n2120) if (tb_ps.dut.w13439 === 1'b1) begin nh = nh + 1; $display("BFALL holdB n=%0d at %0t", nh, $time); end
endmodule
