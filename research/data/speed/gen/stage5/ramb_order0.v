// stage 5 (gen_s5): the same access on an EVEN wake of the merged @(clk) (1210 ps: clka x->0->1, 2nd wake): vvp prints no
// COLLISION line (port A's block runs first and sets ckp).  // iverilog 12: iverilog -g2012 -gspecify -o t.vvp THIS.v cells/gls/prims.v && vvp -n t.vvp
`timescale 1ps/1ps
module top;
  reg clka = 1'bx, ena = 1'bx, rst = 1'bx, clkb = 1'bx, enb = 1'bx;
  reg [3:0] wea = 4'bx, web = 4'bx; reg [13:0] addra = 14'bx, addrb = 14'bx; reg [17:0] dia = 18'bx, dib = 18'bx;
  wire [17:0] doa;
  RAMB18E1_RAMB18E1 #(.PORTB(1), .TCLK_DO(1000), .TCLK_DOP(1000), .TSU_ADDRB(300), .THD_ADDRB(100)) r (
    .CLKARDCLK(clka), .ENARDEN(ena), .RSTRAMARSTRAM(rst), .WEA0(wea[0]), .WEA1(wea[1]), .WEA2(wea[2]), .WEA3(wea[3]),
    .ADDRARDADDR0(addra[0]), .ADDRARDADDR1(addra[1]), .ADDRARDADDR2(addra[2]), .ADDRARDADDR3(addra[3]), .ADDRARDADDR4(addra[4]), .ADDRARDADDR5(addra[5]), .ADDRARDADDR6(addra[6]), .ADDRARDADDR7(addra[7]), .ADDRARDADDR8(addra[8]), .ADDRARDADDR9(addra[9]), .ADDRARDADDR10(addra[10]), .ADDRARDADDR11(addra[11]), .ADDRARDADDR12(addra[12]), .ADDRARDADDR13(addra[13]),
    .DIADI0(dia[0]), .DIADI1(dia[1]),
    .DOADO0(doa[0]), .DOADO1(doa[1]),
    .CLKBWRCLK(clkb), .ENBWREN(enb), .WEBWE0(web[0]), .WEBWE1(web[1]), .WEBWE2(web[2]), .WEBWE3(web[3]),
    .ADDRBWRADDR0(addrb[0]), .ADDRBWRADDR1(addrb[1]), .ADDRBWRADDR2(addrb[2]), .ADDRBWRADDR3(addrb[3]), .ADDRBWRADDR4(addrb[4]), .ADDRBWRADDR5(addrb[5]), .ADDRBWRADDR6(addrb[6]), .ADDRBWRADDR7(addrb[7]), .ADDRBWRADDR8(addrb[8]), .ADDRBWRADDR9(addrb[9]), .ADDRBWRADDR10(addrb[10]), .ADDRBWRADDR11(addrb[11]), .ADDRBWRADDR12(addrb[12]), .ADDRBWRADDR13(addrb[13]),
    .DIBDI0(dib[0]), .DIBDI1(dib[1]));
  initial begin
    #10 clka = 0; clkb = 0; ena = 1; rst = 0; wea = 0; addra = 14'h50; enb = 1; web = 4'hf; addrb = 14'h50; dib = 18'h3;
    #1000 clkb = 1;                 // port B writes word 5
    #200 clka = 1;                  // port A reads word 5, 200 ps later (wake 2 of clk)
    #1000 clka = 0; clkb = 0;
    #1000 clkb = 1; addrb = 14'h50; // addrb changes in the hold window? (same value: no event)
    #100 addrb = 14'h60;            // hold violation on ADDRB (100 ps after, needs 100? equal -> not <)
    #50 addrb = 14'h70;
    #200 clka = 1;                  // wake 4
    #1000 $finish;
  end
  always @(doa) $display("%0t doa %h", $time, doa);
endmodule
