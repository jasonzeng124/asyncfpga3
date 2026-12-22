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
  wire n20;
  wire n22;
  wire n25;
  wire n26;
  wire n28;
  wire n31;
  wire n32;
  wire n33;
  wire n34;
  wire n36;
  wire n39;
  wire n40;
  wire n42;
  wire n45;
  wire n46;
  wire n48;
  wire n50;
  wire n52;
  wire n54;
  wire n57;
  wire n58;
  wire n60;
  wire n62;
  wire n65;
  wire n66;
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
  ICBUF #(.D(358)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(1)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(1)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(223)) ic_9 (.I(n4), .O(n8));
  ICBUF #(.D(3)) ic_11 (.I(n1), .O(n10));
  SLICE_LUTX #(.INIT(64'heeeeeeeeeeeeeeee), .OUSE(6), .SEED(7), .TA1O6(0), .TA2O6(1)) lut_12 (.A1(n8), .A2(n10), .O6(n7));
  ICBUF #(.D(0)) ic_15 (.I(n4), .O(n14));
  ICBUF #(.D(3)) ic_17 (.I(n1), .O(n16));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(13), .TA1O6(1), .TA2O6(0)) lut_18 (.A1(n14), .A2(n16), .O6(n13));
  ICBUF #(.D(3)) ic_21 (.I(n4), .O(n20));
  ICBUF #(.D(1)) ic_23 (.I(n1), .O(n22));
  SLICE_LUTX #(.INIT(64'h2222222222222222), .OUSE(6), .SEED(19), .TA1O6(3), .TA2O6(2)) lut_24 (.A1(n20), .A2(n22), .O6(n19));
  ICBUF #(.D(1)) ic_27 (.I(n1), .O(n26));
  ICBUF #(.D(2)) ic_29 (.I(n1), .O(n28));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(25), .TA1O6(2), .TA2O6(490)) lut_30 (.A1(n26), .A2(n28), .O6(n25));
  PSEUDO_GND c0 (.Y(n31));
  PSEUDO_VCC c1 (.Y(n32));
  ICBUF #(.D(1)) ic_35 (.I(n19), .O(n34));
  ICBUF #(.D(0)) ic_37 (.I(n25), .O(n36));
  SLICE_LUTX #(.INIT(64'hffffffff0f0f0f0f), .OUSE(6), .SEED(33), .TA3O6(2), .TA6O6(306)) lut_38 (.A3(n34), .A6(n36), .O6(n33));
  ICBUF #(.D(3)) ic_41 (.I(n19), .O(n40));
  ICBUF #(.D(218)) ic_43 (.I(n33), .O(n42));
  SLICE_LUTX #(.INIT(64'h0f0f0f0f0f0f0f0f), .OUSE(6), .SEED(39), .TA3O6(0), .TA5O6(3)) lut_44 (.A3(n40), .A5(n42), .O6(n39));
  ICBUF #(.D(41)) ic_47 (.I(n25), .O(n46));
  ICBUF #(.D(2)) ic_49 (.I(n7), .O(n48));
  ICBUF #(.D(1)) ic_51 (.I(n7), .O(n50));
  ICBUF #(.D(3)) ic_53 (.I(n1), .O(n52));
  ICBUF #(.D(2)) ic_55 (.I(n1), .O(n54));
  SLICE_LUTX #(.INIT(64'ha136c236a136c236), .OUSE(5), .SEED(45), .TA1O5(6), .TA2O5(470), .TA3O5(3), .TA4O5(3), .TA5O5(1)) lut_56 (.A1(n46), .A2(n48), .A3(n50), .A4(n52), .A5(n54), .O5(n45));
  ICBUF #(.D(1)) ic_59 (.I(n1), .O(n58));
  ICBUF #(.D(2)) ic_61 (.I(n33), .O(n60));
  ICBUF #(.D(0)) ic_63 (.I(n57), .O(n62));
  SLICE_LUTX #(.INIT(64'he8e8e8e8e8e8e8e8), .OUSE(6), .SEED(40), .TA1O6(124), .TA2O6(124), .TA3O6(2), .META6(1), .TLOOP6(2), .FB6(6'b000100)) lut_64 (.A1(n58), .A2(n60), .A3(n62), .O6(n57));
  ICBUF #(.D(1)) ic_67 (.I(n7), .O(n66));
  ICBUF #(.D(0)) ic_69 (.I(n7), .O(n68));
  ICBUF #(.D(264)) ic_71 (.I(n65), .O(n70));
  SLICE_LUTX #(.INIT(64'he8e8e8e8e8e8e8e8), .OUSE(6), .SEED(15), .TA1O6(124), .TA2O6(124), .TA3O6(2), .META6(1), .TLOOP6(266), .FB6(6'b000100)) lut_72 (.A1(n66), .A2(n68), .A3(n70), .O6(n65));
  ICBUF #(.D(0)) ic_74 (.I(n45), .O(n73));
  ICBUF #(.D(272)) ic_76 (.I(n32), .O(n75));
  ICBUF #(.D(264)) ic_78 (.I(n4), .O(n77));
  ICBUF #(.D(321)) ic_80 (.I(n33), .O(n79));
  ICBUF #(.D(0)) ic_82 (.I(n33), .O(n81));
  ICBUF #(.D(1)) ic_84 (.I(n33), .O(n83));
  ICBUF #(.D(1)) ic_86 (.I(n33), .O(n85));
  ICBUF #(.D(1)) ic_88 (.I(n31), .O(n87));
  ICBUF #(.D(76)) ic_90 (.I(n31), .O(n89));
  ICBUF #(.D(1)) ic_92 (.I(n31), .O(n91));
  ICBUF #(.D(2)) ic_94 (.I(n31), .O(n93));
  ICBUF #(.D(0)) ic_96 (.I(n7), .O(n95));
  ICBUF #(.D(210)) ic_98 (.I(n57), .O(n97));
  ICBUF #(.D(0)) ic_100 (.I(n45), .O(n99));
  ICBUF #(.D(238)) ic_102 (.I(n31), .O(n101));
  ICBUF #(.D(51)) ic_104 (.I(n31), .O(n103));
  ICBUF #(.D(193)) ic_106 (.I(n31), .O(n105));
  ICBUF #(.D(30)) ic_108 (.I(n31), .O(n107));
  ICBUF #(.D(0)) ic_110 (.I(n31), .O(n109));
  ICBUF #(.D(1)) ic_112 (.I(n31), .O(n111));
  ICBUF #(.D(181)) ic_114 (.I(n31), .O(n113));
  ICBUF #(.D(0)) ic_116 (.I(n57), .O(n115));
  ICBUF #(.D(0)) ic_119 (.I(n1), .O(n118));
  ICBUF #(.D(2)) ic_122 (.I(n57), .O(n121));
  ICBUF #(.D(1)) ic_125 (.I(n25), .O(n124));
  RAMB18E1_RAMB18E1 #(.TCLK_DO(1), .TSU_ADDR(1), .THD_ADDR(0), .TSU_DI(1), .THD_DI(26), .TSU_WE(0), .THD_WE(0), .TSU_EN(64), .THD_EN(1), .TSU_RST(1), .THD_RST(0)) ram0 (.CLKARDCLK(n73), .ENARDEN(n75), .RSTRAMARSTRAM(n77), .WEA0(n79), .WEA1(n81), .WEA2(n83), .WEA3(n85), .ADDRARDADDR0(n87), .ADDRARDADDR1(n89), .ADDRARDADDR2(n91), .ADDRARDADDR3(n93), .ADDRARDADDR4(n95), .ADDRARDADDR5(n97), .ADDRARDADDR6(n99), .ADDRARDADDR7(n101), .ADDRARDADDR8(n103), .ADDRARDADDR9(n105), .ADDRARDADDR10(n107), .ADDRARDADDR11(n109), .ADDRARDADDR12(n111), .ADDRARDADDR13(n113), .DIADI0(n115), .DOADO0(n117), .DIADI1(n118), .DOADO1(n120), .DIADI2(n121), .DOADO2(n123), .DIADI3(n124), .DOADO3(n126));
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
