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
  wire n15;
  wire n16;
  wire n19;
  wire n20;
  wire n23;
  wire n24;
  wire n27;
  wire n28;
  wire n31;
  wire n32;
  wire n35;
  wire n36;
  wire n38;
  wire n41;
  wire n42;
  wire n44;
  wire n46;
  wire n49;
  wire n50;
  wire n52;
  wire n54;
  wire n55;
  wire n57;
  wire n58;
  wire n60;
  wire n63;
  wire n64;
  wire n67;
  wire n68;
  wire n70;
  wire n73;
  wire n74;
  wire n76;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(10)) ic_9 (.I(n1), .O(n8));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(7), .TA1O6(124)) lut_10 (.A1(n8), .O6(n7));
  ICBUF #(.D(65535)) ic_13 (.I(n7), .O(n12));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(11), .TA1O6(124)) lut_14 (.A1(n12), .O6(n11));
  ICBUF #(.D(65536)) ic_17 (.I(n7), .O(n16));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(15), .TA1O6(124)) lut_18 (.A1(n16), .O6(n15));
  ICBUF #(.D(65537)) ic_21 (.I(n7), .O(n20));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(19), .TA1O6(124)) lut_22 (.A1(n20), .O6(n19));
  ICBUF #(.D(131071)) ic_25 (.I(n7), .O(n24));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(23), .TA1O6(124)) lut_26 (.A1(n24), .O6(n23));
  ICBUF #(.D(131072)) ic_29 (.I(n7), .O(n28));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(27), .TA1O6(124)) lut_30 (.A1(n28), .O6(n27));
  ICBUF #(.D(200003)) ic_33 (.I(n7), .O(n32));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(31), .TA1O6(124)) lut_34 (.A1(n32), .O6(n31));
  ICBUF #(.D(5)) ic_37 (.I(n7), .O(n36));
  ICBUF #(.D(70)) ic_39 (.I(n1), .O(n38));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(35), .TA1O6(70000), .TA2O6(124)) lut_40 (.A1(n36), .A2(n38), .O6(n35));
  ICBUF #(.D(3)) ic_43 (.I(n7), .O(n42));
  ICBUF #(.D(3)) ic_45 (.I(n1), .O(n44));
  ICBUF #(.D(65530)) ic_47 (.I(n7), .O(n46));
  SELMUX2_1 #(.TD0OUT(104), .TD1OUT(104), .TS0OUT(65536)) mux_48 (.D0(n42), .D1(n44), .S0(n46), .OUT(n41));
  ICBUF #(.D(100)) ic_51 (.I(n1), .O(n50));
  ICBUF #(.D(30000)) ic_53 (.I(n7), .O(n52));
  PSEUDO_VCC c1 (.Y(n54));
  PSEUDO_GND c0 (.Y(n55));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(66000), .SEED(49)) ff_56 (.CK(n50), .D(n52), .CE(n54), .SR(n55), .Q(n49));
  ICBUF #(.D(100)) ic_59 (.I(n7), .O(n58));
  ICBUF #(.D(40000)) ic_61 (.I(n1), .O(n60));
  SLICE_LATX #(.INIT(1'b0), .SRVAL(1'b0), .GHIGH(1'b1), .TCKQ(65537)) lat_62 (.CK(n58), .D(n60), .CE(n54), .SR(n55), .Q(n57));
  ICBUF #(.D(0)) ic_65 (.I(n7), .O(n64));
  SLICE_LUTX #(.INIT(64'haaaaaaaaaaaaaaaa), .OUSE(6), .SEED(63), .TA1O6(69990)) lut_66 (.A1(n64), .O6(n63));
  ICBUF #(.D(70000)) ic_69 (.I(n7), .O(n68));
  ICBUF #(.D(9)) ic_71 (.I(n63), .O(n70));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(67), .TA1O6(124), .TA2O6(124)) lut_72 (.A1(n68), .A2(n70), .O6(n67));
  ICBUF #(.D(10)) ic_75 (.I(n63), .O(n74));
  ICBUF #(.D(70000)) ic_77 (.I(n7), .O(n76));
  SLICE_LUTX #(.INIT(64'h6666666666666666), .OUSE(6), .SEED(73), .TA1O6(124), .TA2O6(124)) lut_78 (.A1(n74), .A2(n76), .O6(n73));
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
