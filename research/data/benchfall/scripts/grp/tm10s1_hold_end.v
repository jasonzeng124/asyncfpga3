// gen_grp_mon.py hold: Q n2005 group w18873:804,w18879:804 ack None
module bf_mon;
    integer nf; initial nf = 0;
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w18873 === 1'b1) begin force tb_ps.dut.w18873 = 1'b1; #(804 + 50000) release tb_ps.dut.w18873; #1 if (tb_ps.dut.w18873 !== 1'b0) $display("BFALL-ERROR grp hold w18873 %b at %0t", tb_ps.dut.w18873, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w18879 === 1'b1) begin force tb_ps.dut.w18879 = 1'b1; #(804 + 50000) release tb_ps.dut.w18879; #1 if (tb_ps.dut.w18879 !== 1'b0) $display("BFALL-ERROR grp hold w18879 %b at %0t", tb_ps.dut.w18879, $time); end
    always @(negedge tb_ps.dut.n2005) if (tb_ps.dut.w18873 === 1'b1) begin nf = nf + 1; $display("BFALL grp hold n=%0d at %0t", nf, $time); end
endmodule
