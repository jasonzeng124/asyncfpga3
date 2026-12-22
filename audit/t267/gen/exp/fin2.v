`timescale 1ps/1ps
module t;
  reg a = 0, b = 0, c = 0, d = 0, e = 0;
  initial begin #40000; $display("finish at %0t", $time); $finish; $display("after finish stmt same thread"); end
  initial begin #40000; b = 1; $display("b set at %0t", $time); c <= 1; #0 $display("inactive ran"); end
  always @(c) begin $display("c NBA landed at %0t", $time); d <= #1 1; end
  always @(d) $display("d at %0t", $time);
  initial begin #40000; #0; $display("second inactive"); end
endmodule
