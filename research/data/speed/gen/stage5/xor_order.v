// stage 5 (gen_s5): waiters on CLK ^ INV (a boolean .functor, one ACTIVE event late) wake after the B0 waiter;
// the merged @(clk) list (A, C, D) reverses on each wake.  iverilog -g2012 -o t.vvp xor_order.v && vvp -n t.vvp
`timescale 1ps/1ps
module m(input wire CLK);
  parameter INV = 1'b0;
  wire clk = CLK ^ INV;
  always @(clk) $display("%0t A %b", $time, clk);
  generate if (1) begin : portb
    wire clkb = CLK ^ INV;
    always @(clkb) $display("%0t B0 %b", $time, clkb);
    always @(clk) $display("%0t C %b", $time, clk);
    always @(clk) $display("%0t D %b", $time, clk);
  end endgenerate
endmodule
module top;
  reg c = 1'bx;
  m u(.CLK(c));
  initial begin #10 c = 0; #10 c = 1; #10 c = 0; #10 c = 1; #10 c = 0; #10 $finish; end
endmodule
