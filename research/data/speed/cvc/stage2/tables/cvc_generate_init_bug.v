`timescale 1ps/1ps
module m #(parameter R = 1) (input wire clk, input wire [7:0] d, output wire [7:0] q);
  generate if (R == 0) begin : g_c
    assign q = d;
  end else begin : g_r
    reg [7:0] qr = 8'd5;
    always @(posedge clk) qr <= d;
    assign q = qr + d;
  end endgenerate
endmodule
module tb;
  reg clk = 0; reg [7:0] d = 0; wire [7:0] q;
  m #(.R(1)) u (.clk(clk), .d(d), .q(q));
  always @(q) $display("%0t q=%h", $time, q);
  initial begin #10 d = 3; #10 clk = 1; #10 d = 7; #10 clk = 0; #5 d = 1; #10 $finish; end
endmodule
