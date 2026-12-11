// audit T261 negative control for whole_rejudge's reading: in the WHOLE netlist (24 ns bench clock), give the bench an
// o_req edge without a level, as gsplit's run did -- a 3 ns pulse on core_o_req (n6493) 35.7 ns before the kernel's own
// rise (710 265 704 ps in the unforced run), between two bench clock edges, then the net held low until the bench
// captures (bench_o_ack n2009 rises), then released (the kernel's o_req, still high, is then acknowledged normally).
// The bench must set hold_fallback (mism_st bit 2) and the verdict must FAIL.
module audit_neg;
  initial begin
    #(64'd710230000); force tb_ps.dut.n6493 = 1'b1;
    #(3000);          force tb_ps.dut.n6493 = 1'b0;
    $display("AUDIT_NEG pulse done at %0t", $time);
    @(posedge tb_ps.dut.n2009);
    $display("AUDIT_NEG bench_o_ack rose at %0t (capture); releasing core_o_req", $time);
    #(2000); release tb_ps.dut.n6493;
  end
endmodule
