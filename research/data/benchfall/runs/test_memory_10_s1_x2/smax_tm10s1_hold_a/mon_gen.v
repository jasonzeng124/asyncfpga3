// gen_grp_mon.py hold: Q n2005 group w31040:2260,w31046:2260 ack None
module bf_mon;
    integer nf; initial nf = 0;
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w31040 === 1'b1) begin force tb_ps.dut.w31040 = 1'b1; #(2260 + 50000) release tb_ps.dut.w31040; #1 if (tb_ps.dut.w31040 !== 1'b0) $display("BFALL-ERROR grp hold w31040 %b at %0t", tb_ps.dut.w31040, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w31046 === 1'b1) begin force tb_ps.dut.w31046 = 1'b1; #(2260 + 50000) release tb_ps.dut.w31046; #1 if (tb_ps.dut.w31046 !== 1'b0) $display("BFALL-ERROR grp hold w31046 %b at %0t", tb_ps.dut.w31046, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w31040 === 1'b1) begin nf = nf + 1; $display("BFALL grp hold n=%0d at %0t", nf, $time); end
endmodule
