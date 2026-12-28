// gen_grp_mon.py hold: Q n2005 group w33078:1844,w34796:2239,w34856:2069 ack None
module bf_mon;
    integer nf; initial nf = 0;
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w33078 === 1'b1) begin force tb_ps.dut.w33078 = 1'b1; #(1844 + 50000) release tb_ps.dut.w33078; #1 if (tb_ps.dut.w33078 !== 1'b0) $display("BFALL-ERROR grp hold w33078 %b at %0t", tb_ps.dut.w33078, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w34796 === 1'b1) begin force tb_ps.dut.w34796 = 1'b1; #(2239 + 50000) release tb_ps.dut.w34796; #1 if (tb_ps.dut.w34796 !== 1'b0) $display("BFALL-ERROR grp hold w34796 %b at %0t", tb_ps.dut.w34796, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w34856 === 1'b1) begin force tb_ps.dut.w34856 = 1'b1; #(2069 + 50000) release tb_ps.dut.w34856; #1 if (tb_ps.dut.w34856 !== 1'b0) $display("BFALL-ERROR grp hold w34856 %b at %0t", tb_ps.dut.w34856, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w33078 === 1'b1) begin nf = nf + 1; $display("BFALL grp hold n=%0d at %0t", nf, $time); end
endmodule
