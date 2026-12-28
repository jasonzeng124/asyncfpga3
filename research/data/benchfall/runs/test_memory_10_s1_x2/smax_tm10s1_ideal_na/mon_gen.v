// variant i: n's copies fall at n's ack (n6498) + D, a_start's copies at a_start's ack (n6467) + D, each ack's C-tree copy latched until the C-tree rises; every other sink (ucmpi0 join / cond_br2 / cond_br4: pins merged with start's request; end; bench) at the normal fall
module bf_mon;
    integer nf; initial nf = 0;
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w23417 === 1'b1) begin #(1446) force tb_ps.dut.w23417 = 1'b0; @(negedge tb_ps.dut.n2005); #(1446 + 5000) release tb_ps.dut.w23417; #1 if (tb_ps.dut.w23417 !== 1'b0) $display("BFALL-ERROR grp ideal w23417 %b at %0t", tb_ps.dut.w23417, $time); end
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w23423 === 1'b1) begin #(1446) force tb_ps.dut.w23423 = 1'b0; @(negedge tb_ps.dut.n2005); #(1446 + 5000) release tb_ps.dut.w23423; #1 if (tb_ps.dut.w23423 !== 1'b0) $display("BFALL-ERROR grp ideal w23423 %b at %0t", tb_ps.dut.w23423, $time); end
    always @(posedge tb_ps.dut.w32088) if (tb_ps.dut.n2005 === 1'b1) begin force tb_ps.dut.w32088 = 1'b1; @(posedge tb_ps.dut.n6678); #1 release tb_ps.dut.w32088; end
    always @(posedge tb_ps.dut.n6498) if (tb_ps.dut.n2005 === 1'b1) begin nf = nf + 1; $display("BFALL grp ideal n=%0d ack at %0t", nf, $time); end
    always @(posedge tb_ps.dut.n6467) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w31040 === 1'b1) begin #(2260) force tb_ps.dut.w31040 = 1'b0; @(negedge tb_ps.dut.n2005); #(2260 + 5000) release tb_ps.dut.w31040; #1 if (tb_ps.dut.w31040 !== 1'b0) $display("BFALL-ERROR grp ideal w31040 %b at %0t", tb_ps.dut.w31040, $time); end
    always @(posedge tb_ps.dut.n6467) if (tb_ps.dut.n2005 === 1'b1 && tb_ps.dut.w31046 === 1'b1) begin #(2260) force tb_ps.dut.w31046 = 1'b0; @(negedge tb_ps.dut.n2005); #(2260 + 5000) release tb_ps.dut.w31046; #1 if (tb_ps.dut.w31046 !== 1'b0) $display("BFALL-ERROR grp ideal w31046 %b at %0t", tb_ps.dut.w31046, $time); end
    always @(posedge tb_ps.dut.w32090) if (tb_ps.dut.n2005 === 1'b1) begin force tb_ps.dut.w32090 = 1'b1; @(posedge tb_ps.dut.n6678); #1 release tb_ps.dut.w32090; end
endmodule
