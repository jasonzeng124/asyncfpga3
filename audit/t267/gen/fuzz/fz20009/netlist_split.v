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
  wire n23;
  wire n24;
  wire n26;
  wire n28;
  wire n31;
  wire n32;
  wire n34;
  wire n36;
  wire n39;
  wire n40;
  wire n42;
  wire n44;
  wire n47;
  wire n48;
  wire n50;
  wire n52;
  wire n55;
  wire n56;
  wire n58;
  wire n60;
  wire n63;
  wire n65;
  wire n68;
  wire n70;
  wire n73;
  wire n75;
  wire n77;
  wire n79;
  wire n81;
  wire n83;
  wire n85;
  wire n87;
  wire n89;
  wire n91;
  wire n93;
  wire n95;
  wire n97;
  wire n99;
  wire n101;
  wire n103;
  wire n105;
  wire n107;
  wire n109;
  wire n111;
  wire n113;
  wire n115;
  wire n117;
  wire n118;
  wire n120;
  wire n121;
  wire n123;
  wire n124;
  wire n126;
  wire n127;
  ICBUF #(.D(1)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(1)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(1)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(3)) ic_11 (.I(n4), .O(n10));
  ICBUF #(.D(3)) ic_13 (.I(n1), .O(n12));
  SLICE_LUTX #(.INIT(64'heeeeeeeeeeeeeeee), .OUSE(6), .SEED(9), .TA1O6(1), .TA2O6(1)) lut_14 (.A1(n10), .A2(n12), .O6(n9));
  ICBUF #(.D(3)) ic_17 (.I(n1), .O(n16));
  ICBUF #(.D(3)) ic_19 (.I(n1), .O(n18));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(15), .TA1O6(1), .TA2O6(1)) lut_20 (.A1(n16), .A2(n18), .O6(n15));
  PSEUDO_GND c0 (.Y(n21));
  PSEUDO_VCC c1 (.Y(n22));
  ICBUF #(.D(269)) ic_25 (.I(n1), .O(n24));
  ICBUF #(.D(0)) ic_27 (.I(n9), .O(n26));
  ICBUF #(.D(33)) ic_29 (.I(n15), .O(n28));
  SLICE_LUTX #(.INIT(64'hafafafafafafafaf), .OUSE(6), .SEED(23), .TA1O6(1), .TA3O6(3), .TA6O6(2)) lut_30 (.A1(n24), .A3(n26), .A6(n28), .O6(n23));
  ICBUF #(.D(0)) ic_33 (.I(n8), .O(n32));
  ICBUF #(.D(1)) ic_35 (.I(n8), .O(n34));
  ICBUF #(.D(270)) ic_37 (.I(n7), .O(n36));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b0), .TCKQ(183)) lat_38 (.CK(n32), .D(n34), .CE(n36), .SR(n21), .Q(n31));
  ICBUF #(.D(1)) ic_41 (.I(n8), .O(n40));
  ICBUF #(.D(33)) ic_43 (.I(n8), .O(n42));
  ICBUF #(.D(1)) ic_45 (.I(n39), .O(n44));
  SLICE_LUTX #(.INIT(64'h00000000e8e8e8e8), .OUSE(5), .SEED(86), .TA1O5(124), .TA2O5(124), .TA3O5(2), .META5(1), .TLOOP5(3), .FB5(5'b00100)) lut_46 (.A1(n40), .A2(n42), .A3(n44), .O5(n39));
  ICBUF #(.D(2)) ic_49 (.I(n1), .O(n48));
  ICBUF #(.D(345)) ic_51 (.I(n8), .O(n50));
  ICBUF #(.D(0)) ic_53 (.I(n47), .O(n52));
  SLICE_LUTX #(.INIT(64'h00000000e8e8e8e8), .OUSE(5), .SEED(37), .TA1O5(124), .TA2O5(124), .TA3O5(2), .META5(1), .TLOOP5(2), .FB5(5'b00100)) lut_54 (.A1(n48), .A2(n50), .A3(n52), .O5(n47));
  ICBUF #(.D(1)) ic_57 (.I(n15), .O(n56));
  ICBUF #(.D(1)) ic_59 (.I(n8), .O(n58));
  ICBUF #(.D(0)) ic_61 (.I(n55), .O(n60));
  SLICE_LUTX #(.INIT(64'h00000000e8e8e8e8), .OUSE(5), .SEED(14), .TA1O5(124), .TA2O5(124), .TA3O5(1), .META5(1), .TLOOP5(1), .FB5(5'b00100)) lut_62 (.A1(n56), .A2(n58), .A3(n60), .O5(n55));
  ICBUF #(.D(3)) ic_64 (.I(n8), .O(n63));
  ICBUF #(.D(2)) ic_66 (.I(n31), .O(n65));
  SLICE_LUTX #(.INIT(64'h0000000000000000), .OUSE(6), .SEED(62), .TA1O6(1), .TA2O6(2)) lut_67 (.A1(n63), .A2(n65), .O6(n7));
  ICBUF #(.D(1)) ic_69 (.I(n1), .O(n68));
  ICBUF #(.D(0)) ic_71 (.I(n7), .O(n70));
  SLICE_LUTX #(.INIT(64'h9999999999999999), .OUSE(6), .SEED(67), .TA1O6(2), .TA2O6(2)) lut_72 (.A1(n68), .A2(n70), .O6(n8));
  ICBUF #(.D(1)) ic_74 (.I(n8), .O(n73));
  ICBUF #(.D(1)) ic_76 (.I(n22), .O(n75));
  ICBUF #(.D(0)) ic_78 (.I(n21), .O(n77));
  ICBUF #(.D(2)) ic_80 (.I(n7), .O(n79));
  ICBUF #(.D(229)) ic_82 (.I(n7), .O(n81));
  ICBUF #(.D(1)) ic_84 (.I(n7), .O(n83));
  ICBUF #(.D(3)) ic_86 (.I(n7), .O(n85));
  ICBUF #(.D(92)) ic_88 (.I(n21), .O(n87));
  ICBUF #(.D(2)) ic_90 (.I(n21), .O(n89));
  ICBUF #(.D(58)) ic_92 (.I(n21), .O(n91));
  ICBUF #(.D(2)) ic_94 (.I(n21), .O(n93));
  ICBUF #(.D(1)) ic_96 (.I(n8), .O(n95));
  ICBUF #(.D(348)) ic_98 (.I(n23), .O(n97));
  ICBUF #(.D(3)) ic_100 (.I(n9), .O(n99));
  ICBUF #(.D(1)) ic_102 (.I(n21), .O(n101));
  ICBUF #(.D(0)) ic_104 (.I(n21), .O(n103));
  ICBUF #(.D(2)) ic_106 (.I(n21), .O(n105));
  ICBUF #(.D(0)) ic_108 (.I(n21), .O(n107));
  ICBUF #(.D(165)) ic_110 (.I(n21), .O(n109));
  ICBUF #(.D(2)) ic_112 (.I(n21), .O(n111));
  ICBUF #(.D(1)) ic_114 (.I(n21), .O(n113));
  ICBUF #(.D(1)) ic_116 (.I(n15), .O(n115));
  ICBUF #(.D(0)) ic_119 (.I(n39), .O(n118));
  ICBUF #(.D(1)) ic_122 (.I(n55), .O(n121));
  ICBUF #(.D(1)) ic_125 (.I(n39), .O(n124));
  RAMB18E1_RAMB18E1 #(.TCLK_DO(0), .TSU_ADDR(0), .THD_ADDR(63), .TSU_DI(5), .THD_DI(78), .TSU_WE(0), .THD_WE(0), .TSU_EN(63), .THD_EN(43), .TSU_RST(0), .THD_RST(0)) ram0 (.CLKARDCLK(n73), .ENARDEN(n75), .RSTRAMARSTRAM(n77), .WEA0(n79), .WEA1(n81), .WEA2(n83), .WEA3(n85), .ADDRARDADDR0(n87), .ADDRARDADDR1(n89), .ADDRARDADDR2(n91), .ADDRARDADDR3(n93), .ADDRARDADDR4(n95), .ADDRARDADDR5(n97), .ADDRARDADDR6(n99), .ADDRARDADDR7(n101), .ADDRARDADDR8(n103), .ADDRARDADDR9(n105), .ADDRARDADDR10(n107), .ADDRARDADDR11(n109), .ADDRARDADDR12(n111), .ADDRARDADDR13(n113), .DIADI0(n115), .DOADO0(n117), .DIADI1(n118), .DOADO1(n120), .DIADI2(n121), .DOADO2(n123), .DIADI3(n124), .DOADO3(n126));
  PS7_PS7 ps7 (.FCLKCLK0(n1), .MAXIGP0ACLK(n5), .MAXIGP0ARESETN(n127));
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
