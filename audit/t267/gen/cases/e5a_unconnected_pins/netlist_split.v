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
  wire n15;
  wire n17;
  wire n18;
  wire n19;
  wire n20;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire n26;
  wire n27;
  wire n29;
  wire n30;
  wire n32;
  wire n33;
  wire n36;
  wire n37;
  wire n38;
  wire n41;
  wire n42;
  wire n45;
  wire n47;
  wire n49;
  wire n50;
  wire n52;
  wire n53;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(100)) ic_9 (.I(n1), .O(n8));
  ICBUF #(.D(150)) ic_11 (.I(n1), .O(n10));
  SELMUX2_1 #(.TD0OUT(104), .TD1OUT(104), .TS0OUT(273)) mux_12 (.D1(n8), .S0(n10), .OUT(n7));
  ICBUF #(.D(120)) ic_14 (.I(n1), .O(n13));
  ICBUF #(.D(130)) ic_16 (.I(n1), .O(n15));
  CARRY4 c4_25 (.S0(n13), .CYINIT(n15), .O0(n17), .O1(n18), .O2(n19), .O3(n20), .CO0(n21), .CO1(n22), .CO2(n23), .CO3(n24));
  ICBUF #(.D(200)) ic_28 (.I(n1), .O(n27));
  PSEUDO_VCC c1 (.Y(n29));
  PSEUDO_GND c0 (.Y(n30));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(26)) ff_31 (.CK(n27), .CE(n29), .SR(n30), .Q(n26));
  ICBUF #(.D(200)) ic_34 (.I(n1), .O(n33));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(100)) lat_35 (.CK(n33), .CE(n29), .SR(n30), .Q(n32));
  ICBUF #(.D(200)) ic_39 (.I(n1), .O(n38));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(37)) ff_40 (.CK(n38), .D(n36), .CE(n29), .SR(n30), .Q(n37));
  ICBUF #(.D(100)) ic_43 (.I(n1), .O(n42));
  SLICE_LUTX #(.INIT(64'hfafafafafafafafa), .OUSE(6), .SEED(41), .TA1O6(124)) lut_44 (.A1(n42), .O6(n41));
  ICBUF #(.D(50)) ic_46 (.I(n26), .O(n45));
  ICBUF #(.D(50)) ic_48 (.I(n7), .O(n47));
  ICBUF #(.D(50)) ic_51 (.I(n49), .O(n50));
  ICBUF #(.D(50)) ic_54 (.I(n52), .O(n53));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0RDATA0(n36), .MAXIGP0RDATA1(n45), .MAXIGP0RDATA2(n47), .MAXIGP0ARVALID(n49), .MAXIGP0RVALID(n50), .MAXIGP0AWVALID(n52), .MAXIGP0BVALID(n53));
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
