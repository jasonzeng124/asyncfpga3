// gen_grp_mon.py ideal: Q n2005 group w31040:2260,w31046:2260 ack n6467 iack n6678 latch w32090
module bf_mon;
    integer nf; initial nf = 0;
    always @(posedge tb_ps.dut.n6467) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w31040 === 1'b1) begin #(2260) force tb_ps.dut.w31040 = 1'b0; @(negedge tb_ps.dut.n2005); #(2260 + 5000) release tb_ps.dut.w31040; #1 if (tb_ps.dut.w31040 !== 1'b0) $display("BFALL-ERROR grp ideal w31040 %b at %0t", tb_ps.dut.w31040, $time); end
    always @(posedge tb_ps.dut.n6467) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w31046 === 1'b1) begin #(2260) force tb_ps.dut.w31046 = 1'b0; @(negedge tb_ps.dut.n2005); #(2260 + 5000) release tb_ps.dut.w31046; #1 if (tb_ps.dut.w31046 !== 1'b0) $display("BFALL-ERROR grp ideal w31046 %b at %0t", tb_ps.dut.w31046, $time); end
    always @(posedge tb_ps.dut.w32090) if (tb_ps.dut.n2005 === 1'b1) begin force tb_ps.dut.w32090 = 1'b1; @(posedge tb_ps.dut.n6678); #1 release tb_ps.dut.w32090; end
    always @(posedge tb_ps.dut.n6467) if (tb_ps.dut.n2005 === 1'b1) begin nf = nf + 1; $display("BFALL grp ideal n=%0d ack at %0t", nf, $time); end
endmodule
