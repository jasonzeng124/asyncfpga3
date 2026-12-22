`timescale 1ps/1ps
module t;
  reg a = 0, b = 0, p = 0, q = 0;
  parameter [0:0] INV = 1'b0;
  wire c = a ^ INV;                 // boolean functor
  wire [1:0] v = {b, 1'b0};         // concat
  wire m = p ? q : 1'b0;            // MUXZ
  wire o = p | q;
  always @(c) $display("%0t c=%b", $time, c);
  always @(v) $display("%0t v=%b", $time, v);
  always @(m) $display("%0t m=%b", $time, m);
  always @(o) $display("%0t o=%b", $time, o);
  initial begin #10; a <= 1; b <= 1; #10; q <= 1; p <= 1; end
endmodule
