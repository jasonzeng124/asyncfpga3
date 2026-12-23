// NEG design for the FF input classifier: r1, r2 take another flop's Q directly (no logic: bypass expected);
// s1 takes a 3-input XOR of flops (a LUT expected in front of it)
module top(input clk_p, input a, input b, output o1, output o2);
  wire clk;
  BUFG bg (.I(clk_p), .O(clk));
  (* keep *) reg r0 = 0, r1 = 0, r2 = 0, s0 = 0, s1 = 0;
  always @(posedge clk) begin
    r0 <= a; r1 <= r0; r2 <= r1;
    s0 <= b; s1 <= r2 ^ s0 ^ r0;
  end
  assign o1 = r2;
  assign o2 = s1;
endmodule
