`timescale 1ps/1ps
module t;
  reg c = 0;
  initial begin #40000; $display("T1 finish"); $finish; $display("T1 after"); end
  initial begin #40000; $display("T2 run"); c <= 1; #0 $display("T2 after #0 %0t", $time); end
  initial begin #40000; #0; $display("T3 after #0 %0t", $time); end
  initial begin #39999; #1; $display("T4 run %0t", $time); #0 $display("T4 after #0"); end
  always @(c) $display("c NBA landed at %0t", $time);
endmodule
