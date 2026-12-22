`timescale 1ps/1ps
module t;
  reg a = 0, b = 0; time tp; integer k;
  initial begin tp = 40; tp = tp * 1000; #(tp); $display("finish at %0t a=%b", $time, a); $finish; end
  always #(1000) a = ~a;
  initial begin #40000; b = 1; $display("b set at %0t", $time); end
  always @(a) $display("a=%b at %0t", a, $time);
endmodule
