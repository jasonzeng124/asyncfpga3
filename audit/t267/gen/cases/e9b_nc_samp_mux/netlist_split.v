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
  wire n18;
  wire n20;
  wire n23;
  wire n24;
  wire n26;
  wire n28;
  wire n30;
  wire n33;
  wire n34;
  wire n36;
  wire n39;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  PSEUDO_GND c0 (.Y(n7));
  PSEUDO_VCC c1 (.Y(n8));
  ICBUF #(.D(100)) ic_11 (.I(n1), .O(n10));
  ICBUF #(.D(300)) ic_13 (.I(n1), .O(n12));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(9), .TA1O6(124), .TA2O6(124)) lut_14 (.A1(n10), .A2(n12), .O6(n9));
  ICBUF #(.D(0)) ic_17 (.I(n7), .O(n16));
  ICBUF #(.D(0)) ic_19 (.I(n8), .O(n18));
  ICBUF #(.D(50)) ic_21 (.I(n9), .O(n20));
  SELMUX2_1 #(.TD0OUT(104), .TD1OUT(104), .TS0OUT(51)) mux_22 (.D0(n16), .D1(n18), .S0(n20), .OUT(n15));
  ICBUF #(.D(0)) ic_25 (.I(n8), .O(n24));
  ICBUF #(.D(0)) ic_27 (.I(n8), .O(n26));
  ICBUF #(.D(0)) ic_29 (.I(n8), .O(n28));
  ICBUF #(.D(100)) ic_31 (.I(n9), .O(n30));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(1)) lat_32 (.CK(n24), .D(n26), .CE(n28), .SR(n30), .Q(n23));
  ICBUF #(.D(40)) ic_35 (.I(n15), .O(n34));
  ICBUF #(.D(40)) ic_37 (.I(n23), .O(n36));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(33), .TA1O6(124), .TA2O6(124)) lut_38 (.A1(n34), .A2(n36), .O6(n33));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0ARESETN(n39));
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
