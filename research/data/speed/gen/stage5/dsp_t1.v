// stage 5 (gen_s5): registered DSP48E1 toy; compile with prims.v and read the instance's functor graph with
// vvpgraph.py t.vvp LO HI (the vvp line range of the instance).  // iverilog 12: iverilog -g2012 -gspecify -o t.vvp THIS.v cells/gls/prims.v && vvp -n t.vvp
`timescale 1ps/1ps
module top;
  reg [29:0] a; reg [17:0] b; reg [47:0] pcin; reg clk, cea2, ceb2, cep;
  wire [47:0] p, pcout; wire [29:0] acout;
  DSP48E1_DSP48E1 #(.ZMUX(1), .ACASC(0), .AREG(1), .ACASCREG(1), .BREG(1), .BCASCREG(1), .PREG(1)) u (
    .A0(a[0]),.A1(a[1]),.A2(a[2]),
    .B0(b[0]),.B1(b[1]),
    .PCIN0(pcin[0]),.PCIN1(pcin[1]),
    .CLK(clk), .CEA2(cea2), .CEB2(ceb2), .CEP(cep), .RSTA(1'b0), .RSTB(1'b0), .RSTP(1'b0), .CEA1(1'b0), .CEB1(1'b0), .CEC(1'b0), .CEM(1'b0), .RSTC(1'b0), .RSTM(1'b0),
    .P0(p[0]), .P1(p[1]), .PCOUT0(pcout[0]));
endmodule
