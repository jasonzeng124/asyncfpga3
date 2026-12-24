// gen_grp_mon.py ideal: Q n2005 group w23417:1446,w23423:1446 ack n6498 iack n6678 latch w32088
module bf_mon;
    integer nf; initial nf = 0;
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w23417 === 1'b1) begin #(1446) force tb_ps.dut.w23417 = 1'b0; @(negedge tb_ps.dut.n2005); #(1446 + 5000) release tb_ps.dut.w23417; #1 if (tb_ps.dut.w23417 !== 1'b0) $display("BFALL-ERROR grp ideal w23417 %b at %0t", tb_ps.dut.w23417, $time); end
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w23423 === 1'b1) begin #(1446) force tb_ps.dut.w23423 = 1'b0; @(negedge tb_ps.dut.n2005); #(1446 + 5000) release tb_ps.dut.w23423; #1 if (tb_ps.dut.w23423 !== 1'b0) $display("BFALL-ERROR grp ideal w23423 %b at %0t", tb_ps.dut.w23423, $time); end
    always @(posedge tb_ps.dut.w32088) if (tb_ps.dut.n2005 === 1'b1) begin force tb_ps.dut.w32088 = 1'b1; @(posedge tb_ps.dut.n6678); #1 release tb_ps.dut.w32088; end
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1) begin nf = nf + 1; $display("BFALL grp ideal n=%0d ack at %0t", nf, $time); end
endmodule
