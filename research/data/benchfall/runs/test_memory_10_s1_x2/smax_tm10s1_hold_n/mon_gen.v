// gen_grp_mon.py hold: Q n2005 group w23417:1446,w23423:1446 ack None
module bf_mon;
    integer nf; initial nf = 0;
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w23417 === 1'b1) begin force tb_ps.dut.w23417 = 1'b1; #(1446 + 50000) release tb_ps.dut.w23417; #1 if (tb_ps.dut.w23417 !== 1'b0) $display("BFALL-ERROR grp hold w23417 %b at %0t", tb_ps.dut.w23417, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w23423 === 1'b1) begin force tb_ps.dut.w23423 = 1'b1; #(1446 + 50000) release tb_ps.dut.w23423; #1 if (tb_ps.dut.w23423 !== 1'b0) $display("BFALL-ERROR grp hold w23423 %b at %0t", tb_ps.dut.w23423, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w23417 === 1'b1) begin nf = nf + 1; $display("BFALL grp hold n=%0d at %0t", nf, $time); end
endmodule
