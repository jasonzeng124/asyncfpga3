`timescale 1ps/1ps
module top ();
  wire n1;
  wire n2;
  wire n4;
  wire n5;
  wire n7;
  wire n8;
  wire n10;
  wire n12;
  wire n13;
  wire n15;
  wire n16;
  wire n18;
  wire n21;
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
  wire n42;
  wire n45;
  wire n46;
  wire n48;
  wire n51;
  wire n52;
  wire n54;
  ICBUF #(.D(300)) ic_3 (.I(n1), .O(n2));
  BUFGCTRL #(.TI0O(200)) bufg (.I0(n2), .O(n4));
  ICBUF #(.D(150)) ic_6 (.I(n4), .O(n5));
  ICBUF #(.D(100)) ic_9 (.I(n1), .O(n8));
  ICBUF #(.D(99)) ic_11 (.I(n1), .O(n10));
  PSEUDO_VCC c1 (.Y(n12));
  PSEUDO_GND c0 (.Y(n13));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(5999), .TSU(5), .THD(5)) ff_14 (.CK(n8), .D(n10), .CE(n12), .SR(n13), .Q(n7));
  ICBUF #(.D(100)) ic_17 (.I(n1), .O(n16));
  ICBUF #(.D(99)) ic_19 (.I(n1), .O(n18));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6099), .TSU(1), .THD(1)) ff_20 (.CK(n16), .D(n18), .CE(n12), .SR(n13), .Q(n15));
  ICBUF #(.D(100)) ic_23 (.I(n1), .O(n22));
  ICBUF #(.D(100)) ic_25 (.I(n1), .O(n24));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6000), .TSU(5), .THD(5)) ff_26 (.CK(n22), .D(n24), .CE(n12), .SR(n13), .Q(n21));
  ICBUF #(.D(100)) ic_29 (.I(n1), .O(n28));
  ICBUF #(.D(100)) ic_31 (.I(n1), .O(n30));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6100), .TSU(1), .THD(1)) ff_32 (.CK(n28), .D(n30), .CE(n12), .SR(n13), .Q(n27));
  ICBUF #(.D(100)) ic_35 (.I(n1), .O(n34));
  ICBUF #(.D(101)) ic_37 (.I(n1), .O(n36));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6001), .TSU(5), .THD(5)) ff_38 (.CK(n34), .D(n36), .CE(n12), .SR(n13), .Q(n33));
  ICBUF #(.D(100)) ic_41 (.I(n1), .O(n40));
  ICBUF #(.D(101)) ic_43 (.I(n1), .O(n42));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6101), .TSU(1), .THD(1)) ff_44 (.CK(n40), .D(n42), .CE(n12), .SR(n13), .Q(n39));
  ICBUF #(.D(100)) ic_47 (.I(n1), .O(n46));
  ICBUF #(.D(102)) ic_49 (.I(n1), .O(n48));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6002), .TSU(5), .THD(5)) ff_50 (.CK(n46), .D(n48), .CE(n12), .SR(n13), .Q(n45));
  ICBUF #(.D(100)) ic_53 (.I(n1), .O(n52));
  ICBUF #(.D(102)) ic_55 (.I(n1), .O(n54));
  SLICE_FFX #(.INIT(1'b0), .SRVAL(1'b0), .ASYNC(1'b0), .TCKQ(120), .SEED(6102), .TSU(1), .THD(1)) ff_56 (.CK(n52), .D(n54), .CE(n12), .SR(n13), .Q(n51));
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
