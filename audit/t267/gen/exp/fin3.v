`timescale 1ps/1ps
module t;
  reg c = 0;
  initial begin #40000; $display("T1 finish"); $finish; $display("T1 after"); end
  initial begin #40000; $display("T2 run"); c <= 1; #0 $display("T2 after #0"); end
  initial begin #40000; $display("T3 run"); #0; $display("T3 after #0"); #0; $display("T3 after 2nd #0"); end
  initial begin #40000; $display("T4 run"); end
  always @(c) $display("c NBA landed at %0t", $time);
  initial begin #40001; $display("T5 next step"); end
endmodule
