`timescale 1ps/1ps
module top ();
  wire n1;
  wire n2;
  wire n4;
  wire n5;
  wire n7;
  wire n8;
  wire n11;
  wire n12;
  wire n14;
  wire n17;
  wire n18;
  wire n20;
  wire n22;
  wire n25;
  wire n26;
  wire n28;
  wire n30;
  wire n31;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(-5)) ic_9 (.I(n1), .O(n8));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(7), .TA1O6(124)) lut_10 (.A1(n8), .O6(n7));
  ICBUF #(.D(10)) ic_13 (.I(n1), .O(n12));
  ICBUF #(.D(20)) ic_15 (.I(n1), .O(n14));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(11), .TA1O6(-50), .TA2O6(124)) lut_16 (.A1(n12), .A2(n14), .O6(n11));
  ICBUF #(.D(3)) ic_19 (.I(n1), .O(n18));
  ICBUF #(.D(3)) ic_21 (.I(n1), .O(n20));
  ICBUF #(.D(7)) ic_23 (.I(n1), .O(n22));
  SELMUX2_1 #(.TD0OUT(-3), .TD1OUT(0), .TS0OUT(-1)) mux_24 (.D0(n18), .D1(n20), .S0(n22), .OUT(n17));
  ICBUF #(.D(100)) ic_27 (.I(n1), .O(n26));
  ICBUF #(.D(30)) ic_29 (.I(n1), .O(n28));
  PSEUDO_VCC c1 (.Y(n30));
  PSEUDO_GND c0 (.Y(n31));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(-7), .SEED(25)) ff_32 (.CK(n26), .D(n28), .CE(n30), .SR(n31), .Q(n25));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5));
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
