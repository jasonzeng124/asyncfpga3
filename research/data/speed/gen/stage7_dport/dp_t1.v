// gendport: one combinational DSP48E1 with DPORT=1 (USE_DPORT=TRUE, INMODE=00100: AD = D + A); vvpgraph.py shows its graph
`timescale 1ps/1ps
module top;
  reg [29:0] a; reg [17:0] b; reg [24:0] d;
  wire [47:0] p1, pc1; wire [17:0] bco1; wire [29:0] aco1;
  DSP48E1_DSP48E1 #(.ZMUX(0), .DPORT(1)) u1 (.A0(a[0]),.A1(a[1]),.B0(b[0]),.B1(b[1]),.D0(d[0]),.D1(d[1]),.P0(p1[0]),.PCOUT0(pc1[0]),.PCOUT47(pc1[47]),.ACOUT0(aco1[0]),.BCOUT0(bco1[0]));
endmodule
