`timescale 1ps/1ps
module top ();
  wire n1;
  wire n2;
  wire n4;
  wire n5;
  wire n7;
  wire n8;
  wire n10;
  wire n13;
  wire n14;
  wire n16;
  wire n19;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(90)) ic_9 (.I(n1), .O(n8));
  ICBUF #(.D(90)) ic_11 (.I(n1), .O(n10));
  SLICE_LUTX #(.INIT(64'h0000ffffffff0000), .OUSE(6), .SEED(7), .TA5O6(411), .TA6O6(211)) lut_12 (.A5(n8), .A6(n10), .O6(n7));
  ICBUF #(.D(100)) ic_15 (.I(n1), .O(n14));
  ICBUF #(.D(100)) ic_17 (.I(n1), .O(n16));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(13), .TA1O6(201), .TA2O6(401)) lut_18 (.A1(n14), .A2(n16), .O6(n13));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0ARESETN(n19));
  // ---- gsplit: minimal model for the T267 harness ----
  reg c4_;
  function gs_lut6(input [63:0] t, input [5:0] a);   // {A6..A1}: FID_LUT6's mux tree
    reg [31:0] w5; reg [15:0] w4; reg [7:0] w3; reg [3:0] w2; reg [1:0] w1;
    begin w5 = a[5] ? t[63:32] : t[31:0]; w4 = a[4] ? w5[31:16] : w5[15:0]; w3 = a[3] ? w4[15:8] : w4[7:0];
          w2 = a[2] ? w3[7:4] : w3[3:0]; w1 = a[1] ? w2[3:2] : w2[1:0]; gs_lut6 = a[0] ? w1[1] : w1[0]; end
  endfunction
  task gs_comb; begin
  end endtask
  task gs_async; begin
  end endtask
  task gs_ocomb; begin
  end endtask
  task gs_outq(input integer now); begin
  end endtask
  task gs_outc; begin
  end endtask
  time gs_tprev = 0, gs_half = 5000;
  initial begin #2000; gs_comb; gs_async; gs_comb; gs_outq(1); gs_outc; end
  always @(posedge n4) begin
    if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;
    gs_tprev = $time;
    gs_comb;
    gs_async;
    gs_outq(0);
    #(gs_half);
    gs_ocomb;
    gs_outc;
  end
endmodule
