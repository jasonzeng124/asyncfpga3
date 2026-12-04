`timescale 1ps/1ps
module tb;
  reg rst = 1; reg n_req = 0; reg start_req = 0; reg [31:0] n_data = 0;
  wire n_ack, start_ack, out0_req, p_end_req; wire [31:0] out0_data;
  reg out0_ack = 0; wire p_end_ack = p_end_req;
  bdc_collatz dut(.rst(rst), .n_req(n_req), .n_ack(n_ack), .n_data(n_data), .start_req(start_req), .start_ack(start_ack),
    .out0_req(out0_req), .out0_ack(out0_ack), .out0_data(out0_data), .p_end_req(p_end_req), .p_end_ack(p_end_ack));
  function [31:0] cref(input [31:0] n); integer s; reg [31:0] x; begin x = n; s = 0;
    while (x != 1) begin if (x[0] == 0) x = $signed(x) >>> 1; else x = 3*x + 1; s = s + 1; end cref = s; end endfunction
  integer i, bad = 0; reg [31:0] v [0:7]; time t0;
  initial begin
    v[0]=27; v[1]=1; v[2]=6; v[3]=7; v[4]=97; v[5]=2; v[6]=871; v[7]=3;
    #20000 rst = 0; #5000;
    for (i = 0; i < 8; i = i + 1) begin
      n_data = v[i]; #1000; n_req = 1; start_req = 1; t0 = $time;
      fork
        begin wait (n_ack && start_ack); n_req = 0; start_req = 0; wait (!n_ack && !start_ack); end
        begin wait (out0_req); #500;
          if (out0_data !== cref(v[i])) begin bad = bad + 1; $display("BAD n=%0d got %0d want %0d", v[i], out0_data, cref(v[i])); end
          else $display("ok n=%0d steps=%0d  %0d ps (%0d ps/step)", v[i], out0_data, $time - t0, out0_data ? ($time - t0) / out0_data : 0);
          out0_ack = 1; wait (!out0_req); out0_ack = 0; end
      join
      #2000;
    end
    $display(bad ? "RTL FAIL" : "RTL PASS"); $finish;
  end
  initial begin #200000000 $display("RTL TIMEOUT"); $finish; end
endmodule
