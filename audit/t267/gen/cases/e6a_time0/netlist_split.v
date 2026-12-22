`timescale 1ps/1ps
module top ();
  wire n1;
  wire n2;
  wire n4;
  wire n5;
  wire n7;
  wire n8;
  wire n9;
  wire n11;
  wire n13;
  wire n14;
  wire n16;
  wire n19;
  wire n20;
  wire n22;
  wire n24;
  wire n27;
  wire n28;
  wire n30;
  wire n33;
  wire n34;
  wire n36;
  wire n39;
  wire n40;
  wire n41;
  wire n44;
  wire n45;
  wire n47;
  wire n49;
  wire n52;
  wire n54;
  wire n56;
  wire n58;
  wire n60;
  wire n62;
  wire n63;
  wire n64;
  wire n65;
  wire n66;
  wire n67;
  wire n68;
  wire n69;
  wire n71;
  wire n72;
  wire n74;
  wire n77;
  wire n78;
  wire n80;
  wire n83;
  wire n84;
  wire n86;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  PSEUDO_GND c0 (.Y(n7));
  PSEUDO_VCC c1 (.Y(n8));
  SLICE_LUTX #(.INIT(64'hffffffffffffffff), .OUSE(6), .SEED(9)) lut_10 (.O6(n9));
  SLICE_LUTX #(.INIT(64'h0000000000000000), .OUSE(6), .SEED(11)) lut_12 (.O6(n11));
  ICBUF #(.D(200)) ic_15 (.I(n1), .O(n14));
  ICBUF #(.D(10)) ic_17 (.I(n9), .O(n16));
  SLICE_FFX #(.INIT(1'b1), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(13)) ff_18 (.CK(n14), .D(n16), .CE(n8), .SR(n7), .Q(n13));
  ICBUF #(.D(200)) ic_21 (.I(n1), .O(n20));
  ICBUF #(.D(0)) ic_23 (.I(n11), .O(n22));
  ICBUF #(.D(0)) ic_25 (.I(n7), .O(n24));
  SLICE_FFX #(.INIT(1'b1), .SRVAL(1'b1), .ASYNC(1'b0), .TCKQ(120), .SEED(19)) ff_26 (.CK(n20), .D(n22), .CE(n8), .SR(n24), .Q(n19));
  ICBUF #(.D(0)) ic_29 (.I(n7), .O(n28));
  ICBUF #(.D(10)) ic_31 (.I(n1), .O(n30));
  SLICE_LATX #(.INIT(1'b1), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(100)) lat_32 (.CK(n28), .D(n30), .CE(n8), .SR(n7), .Q(n27));
  ICBUF #(.D(0)) ic_35 (.I(n8), .O(n34));
  ICBUF #(.D(0)) ic_37 (.I(n13), .O(n36));
  SLICE_LUTX #(.INIT(64'h9696969696969696), .OUSE(6), .SEED(33), .TA1O6(1), .TA2O6(124), .TA3O6(2)) lut_38 (.A1(n34), .A2(n8), .A3(n36), .O6(n33));
  ICBUF #(.D(3)) ic_42 (.I(n27), .O(n41));
  SLICE_LUTX #(.INIT(64'h8888888888888888), .OUSE(6), .SEED(40), .TA1O6(124), .TA2O6(124)) lut_43 (.A1(n39), .A2(n41), .O6(n40));
  ICBUF #(.D(0)) ic_46 (.I(n7), .O(n45));
  ICBUF #(.D(0)) ic_48 (.I(n8), .O(n47));
  ICBUF #(.D(0)) ic_50 (.I(n19), .O(n49));
  SELMUX2_1 #(.TD0OUT(1), .TD1OUT(1), .TS0OUT(1)) mux_51 (.D0(n45), .D1(n47), .S0(n49), .OUT(n44));
  ICBUF #(.D(0)) ic_53 (.I(n8), .O(n52));
  ICBUF #(.D(0)) ic_55 (.I(n7), .O(n54));
  ICBUF #(.D(0)) ic_57 (.I(n8), .O(n56));
  ICBUF #(.D(5)) ic_59 (.I(n8), .O(n58));
  ICBUF #(.D(5)) ic_61 (.I(n7), .O(n60));
  CARRY4 c4_70 (.CYINIT(n52), .S0(n54), .DI0(n56), .S1(n58), .DI1(n60), .O0(n62), .O1(n63), .O2(n64), .O3(n65), .CO0(n66), .CO1(n67), .CO2(n68), .CO3(n69));
  ICBUF #(.D(0)) ic_73 (.I(n66), .O(n72));
  ICBUF #(.D(0)) ic_75 (.I(n63), .O(n74));
  SLICE_LUTX #(.INIT(64'heeeeeeeeeeeeeeee), .OUSE(6), .SEED(71), .TA1O6(1), .TA2O6(1)) lut_76 (.A1(n72), .A2(n74), .O6(n71));
  ICBUF #(.D(0)) ic_79 (.I(n9), .O(n78));
  ICBUF #(.D(0)) ic_81 (.I(n44), .O(n80));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(77), .TA1O6(0), .TA2O6(0)) lut_82 (.A1(n78), .A2(n80), .O6(n77));
  ICBUF #(.D(200)) ic_85 (.I(n1), .O(n84));
  ICBUF #(.D(0)) ic_87 (.I(n77), .O(n86));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(83)) ff_88 (.CK(n84), .D(n86), .CE(n8), .SR(n7), .Q(n83));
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
