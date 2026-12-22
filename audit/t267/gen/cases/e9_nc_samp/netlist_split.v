`timescale 1ps/1ps
module top ();
  wire n1;
  wire n2;
  wire n4;
  wire n5;
  wire n7;
  wire n8;
  wire n9;
  wire n10;
  wire n12;
  wire n15;
  wire n16;
  wire n19;
  wire n20;
  wire n22;
  wire n24;
  wire n26;
  wire n29;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  PSEUDO_GND c0 (.Y(n7));
  PSEUDO_VCC c1 (.Y(n8));
  ICBUF #(.D(100)) ic_11 (.I(n1), .O(n10));
  ICBUF #(.D(300)) ic_13 (.I(n1), .O(n12));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(9), .TA1O6(124), .TA2O6(124)) lut_14 (.A1(n10), .A2(n12), .O6(n9));
  ICBUF #(.D(50)) ic_17 (.I(n9), .O(n16));
  SLICE_LUTX #(.INIT(64'h5555555555555555), .OUSE(6), .SEED(15), .TA1O6(51)) lut_18 (.A1(n16), .O6(n15));
  ICBUF #(.D(0)) ic_21 (.I(n8), .O(n20));
  ICBUF #(.D(0)) ic_23 (.I(n8), .O(n22));
  ICBUF #(.D(0)) ic_25 (.I(n8), .O(n24));
  ICBUF #(.D(100)) ic_27 (.I(n9), .O(n26));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(1)) lat_28 (.CK(n20), .D(n22), .CE(n24), .SR(n26), .Q(n19));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0ARESETN(n29));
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
