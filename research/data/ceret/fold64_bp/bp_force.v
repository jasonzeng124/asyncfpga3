// negative control (session -9, 2026-12-10): back-pressure on fold64 s2's ulink_n126 stage[1].
// After each consumer ack (n126_ack = n1689) rises, hold it high; release it 20 ns after the next r[1] (n1949) rises,
// so stage[0] has finished its return to zero (u_req fell 5.7-14.7 ns after r[1] in the unforced dump) before stage[1]
// fires. ce_return.py: return 1671 ps < loop 2069 ps -> the C-element (n126_req = n1944) should lose its new state.
`timescale 1ps/1ps
module bp_force;
  reg held = 1'b0; integer nrel = 0;
  always @(posedge tb_ps.dut.n1689) if (!held && $time > 0) begin force tb_ps.dut.n1689 = 1'b1; held = 1'b1; end
  always @(posedge tb_ps.dut.n1949) if (held) begin
    #20000; release tb_ps.dut.n1689; held = 1'b0; nrel = nrel + 1;
    $display("BPFORCE release %0d at %0t r1=%b ureq0=%b c0=%b q1=%b", nrel, $time, tb_ps.dut.n1949, tb_ps.dut.n4939, tb_ps.dut.n4330, tb_ps.dut.n1944);
  end
endmodule
