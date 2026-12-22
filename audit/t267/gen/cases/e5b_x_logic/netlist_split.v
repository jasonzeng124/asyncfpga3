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
  wire n21;
  wire n22;
  wire n24;
  wire n26;
  wire n29;
  wire n30;
  wire n32;
  wire n34;
  wire n37;
  wire n39;
  wire n41;
  wire n43;
  wire n45;
  wire n47;
  wire n49;
  wire n51;
  wire n52;
  wire n53;
  wire n54;
  wire n55;
  wire n56;
  wire n57;
  wire n58;
  wire n60;
  wire n61;
  wire n63;
  wire n65;
  wire n67;
  wire n70;
  wire n71;
  wire n73;
  wire n75;
  wire n77;
  wire n79;
  wire n80;
  wire n82;
  wire n84;
  wire n87;
  wire n88;
  wire n90;
  wire n92;
  wire n93;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(20)) ic_11 (.I(n7), .O(n10));
  ICBUF #(.D(30)) ic_13 (.I(n1), .O(n12));
  SLICE_LUTX #(.INIT(64'h8888888888888888), .OUSE(6), .SEED(9), .TA1O6(124), .TA2O6(124)) lut_14 (.A1(n10), .A2(n12), .O6(n9));
  ICBUF #(.D(20)) ic_17 (.I(n8), .O(n16));
  ICBUF #(.D(30)) ic_19 (.I(n1), .O(n18));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(15), .TA1O6(124), .TA2O6(124)) lut_20 (.A1(n16), .A2(n18), .O6(n15));
  ICBUF #(.D(10)) ic_23 (.I(n1), .O(n22));
  ICBUF #(.D(10)) ic_25 (.I(n9), .O(n24));
  ICBUF #(.D(10)) ic_27 (.I(n15), .O(n26));
  SELMUX2_1 #(.TD0OUT(104), .TD1OUT(104), .TS0OUT(273)) mux_28 (.D0(n22), .D1(n24), .S0(n26), .OUT(n21));
  ICBUF #(.D(10)) ic_31 (.I(n1), .O(n30));
  ICBUF #(.D(10)) ic_33 (.I(n1), .O(n32));
  ICBUF #(.D(10)) ic_35 (.I(n15), .O(n34));
  SELMUX2_1 #(.TD0OUT(104), .TD1OUT(104), .TS0OUT(273)) mux_36 (.D0(n30), .D1(n32), .S0(n34), .OUT(n29));
  ICBUF #(.D(5)) ic_38 (.I(n15), .O(n37));
  ICBUF #(.D(7)) ic_40 (.I(n1), .O(n39));
  ICBUF #(.D(9)) ic_42 (.I(n1), .O(n41));
  ICBUF #(.D(11)) ic_44 (.I(n9), .O(n43));
  ICBUF #(.D(13)) ic_46 (.I(n7), .O(n45));
  ICBUF #(.D(3)) ic_48 (.I(n21), .O(n47));
  ICBUF #(.D(3)) ic_50 (.I(n29), .O(n49));
  CARRY4 c4_59 (.S0(n37), .S1(n39), .DI0(n41), .DI1(n43), .CYINIT(n45), .S2(n47), .DI2(n49), .O0(n51), .O1(n52), .O2(n53), .O3(n54), .CO0(n55), .CO1(n56), .CO2(n57), .CO3(n58));
  ICBUF #(.D(200)) ic_62 (.I(n1), .O(n61));
  ICBUF #(.D(10)) ic_64 (.I(n9), .O(n63));
  ICBUF #(.D(5)) ic_66 (.I(n15), .O(n65));
  ICBUF #(.D(5)) ic_68 (.I(n56), .O(n67));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(60)) ff_69 (.CK(n61), .D(n63), .CE(n65), .SR(n67), .Q(n60));
  ICBUF #(.D(200)) ic_72 (.I(n29), .O(n71));
  ICBUF #(.D(10)) ic_74 (.I(n53), .O(n73));
  ICBUF #(.D(5)) ic_76 (.I(n7), .O(n75));
  PSEUDO_GND c0 (.Y(n77));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(70)) ff_78 (.CK(n71), .D(n73), .CE(n75), .SR(n77), .Q(n70));
  ICBUF #(.D(30)) ic_81 (.I(n15), .O(n80));
  ICBUF #(.D(10)) ic_83 (.I(n1), .O(n82));
  ICBUF #(.D(5)) ic_85 (.I(n7), .O(n84));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(100)) lat_86 (.CK(n80), .D(n82), .CE(n84), .SR(n77), .Q(n79));
  ICBUF #(.D(30)) ic_89 (.I(n1), .O(n88));
  ICBUF #(.D(10)) ic_91 (.I(n57), .O(n90));
  PSEUDO_VCC c1 (.Y(n92));
  ICBUF #(.D(5)) ic_94 (.I(n15), .O(n93));
  SLICE_LATX #(.INIT(1'b1), .SRVAL(1'b1), .GHIGH(1'b1), .TCKQ(100)) lat_95 (.CK(n88), .D(n90), .CE(n92), .SR(n93), .Q(n87));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0ARESETN(n7));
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
