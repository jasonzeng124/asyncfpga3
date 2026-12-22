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
  wire n21;
  wire n23;
  wire n25;
  wire n27;
  wire n29;
  wire n31;
  wire n32;
  wire n33;
  wire n34;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(90)) ic_9 (.I(n1), .O(n8));
  ICBUF #(.D(90)) ic_11 (.I(n1), .O(n10));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(7), .TA1O6(211), .TA2O6(411)) lut_12 (.A1(n8), .A2(n10), .O6(n7));
  ICBUF #(.D(100)) ic_15 (.I(n1), .O(n14));
  ICBUF #(.D(100)) ic_17 (.I(n1), .O(n16));
  SLICE_LUTX #(.INIT(64'h1111111111111111), .OUSE(6), .SEED(13), .TA1O6(201), .TA2O6(401)) lut_18 (.A1(n14), .A2(n16), .O6(n13));
  PSEUDO_GND c0 (.Y(n19));
  PSEUDO_VCC c1 (.Y(n20));
  ICBUF #(.D(50)) ic_22 (.I(n7), .O(n21));
  ICBUF #(.D(50)) ic_24 (.I(n13), .O(n23));
  ICBUF #(.D(50)) ic_26 (.I(n13), .O(n25));
  ICBUF #(.D(50)) ic_28 (.I(n13), .O(n27));
  ICBUF #(.D(50)) ic_30 (.I(n13), .O(n29));
  RAMB18E1_RAMB18E1 #(.TCLK_DO(500), .TCLK_DOP(500), .TSU_WE(20), .THD_WE(20)) ram0 (.CLKARDCLK(n21), .ENARDEN(n20), .RSTRAMARSTRAM(n19), .WEA0(n23), .WEA1(n25), .WEA2(n27), .WEA3(n29), .ADDRARDADDR0(n19), .ADDRARDADDR1(n19), .ADDRARDADDR2(n19), .ADDRARDADDR3(n19), .ADDRARDADDR4(n19), .ADDRARDADDR5(n19), .ADDRARDADDR6(n19), .ADDRARDADDR7(n19), .ADDRARDADDR8(n19), .ADDRARDADDR9(n19), .ADDRARDADDR10(n19), .ADDRARDADDR11(n19), .ADDRARDADDR12(n19), .ADDRARDADDR13(n19), .DIADI0(n20), .DOADO0(n31), .DIADI1(n20), .DOADO1(n32), .DIADI2(n20), .DOADO2(n33), .DIADI3(n20), .DOADO3(n34));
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
