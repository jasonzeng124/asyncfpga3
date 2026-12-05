// tb_rtl.v -- RTL check of a hand-written collatz kernel (collatz_x2.v / collatz_x4.v; research/data/unroll_collatz/)
// on the cells' simulation models (cells/rtl/*.v, cells/sim/bd_prims_sim.v; the datapath itself is zero-delay RTL),
// one call per vector, as the bench drives the kernel: n = the vector's first word & 0xFFFF (0 -> 1; gen_bench.py's
// positive_nonzero mask, which kernel_oracle.sh applies too), start and n together, out0 taken and acknowledged.
// Expected values are NOT in this file: +EXP= is kernel_oracle.sh's output for +VEC= (the C, compiled).
// research/data/single_loop/tb_rtl.v's protocol; prints one line per call and "RTL PASS k/N" or "RTL FAIL k/N".
`timescale 1ps/1ps
module tb;
  reg rst = 1; reg n_req = 0; reg start_req = 0; reg [31:0] n_data = 0;
  wire n_ack, start_ack, out0_req, p_end_req; wire [31:0] out0_data;
  reg out0_ack = 0; wire p_end_ack = p_end_req;
  bdc_collatz dut(.rst(rst), .n_req(n_req), .n_ack(n_ack), .n_data(n_data), .start_req(start_req), .start_ack(start_ack),
    .out0_req(out0_req), .out0_ack(out0_ack), .out0_data(out0_data), .p_end_req(p_end_req), .p_end_ack(p_end_ack));
  reg [31:0] vec [0:255]; reg [31:0] exp [0:127];
  reg [1023:0] fv, fe; integer nv, i, good = 0, bad = 0; reg [31:0] nn; time t0;
  initial begin
    if (!$value$plusargs("VEC=%s", fv) || !$value$plusargs("EXP=%s", fe) || !$value$plusargs("N=%d", nv)) begin
      $display("usage: +VEC= +EXP= +N="); $finish; end
    $readmemh(fv, vec); $readmemh(fe, exp);
    #20000 rst = 0; #5000;
    for (i = 0; i < nv; i = i + 1) begin
      nn = vec[2*i] & 32'hFFFF; if (nn == 0) nn = 1;
      n_data = nn; #1000; n_req = 1; start_req = 1; t0 = $time;
      fork
        begin wait (n_ack && start_ack); n_req = 0; start_req = 0; wait (!n_ack && !start_ack); end
        begin wait (out0_req); #500;
          if (out0_data !== exp[i]) begin bad = bad + 1; $display("BAD call %0d n=0x%0h got 0x%0h want 0x%0h", i, nn, out0_data, exp[i]); end
          else begin good = good + 1; $display("ok call %0d n=0x%0h steps=0x%0h  %0d ps", i, nn, out0_data, $time - t0); end
          out0_ack = 1; wait (!out0_req); out0_ack = 0; end
      join
      #2000;
    end
    $display("%s %0d/%0d", bad ? "RTL FAIL" : "RTL PASS", good, nv); $finish;
  end
  initial begin #2000000000 $display("RTL TIMEOUT %0d/%0d", good, nv); $finish; end
endmodule
