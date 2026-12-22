// stage 6: two combinational DSP48E1s, BCASC 0 and 1; vvpgraph.py on each instance shows the same graph with the bcin concat in the b_in concat's place.
// iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I cells/gls -o t.vvp bc_t1.v cells/gls/prims.v; python3 ../stage5/vvpgraph.py t.vvp LO HI
`timescale 1ps/1ps
module top;
  reg [29:0] a; reg [17:0] b; reg [17:0] bcx;
  wire [47:0] p0, pc0, p1, pc1; wire [17:0] bco0, bco1; wire [29:0] aco0, aco1;
  DSP48E1_DSP48E1 #(.ZMUX(0), .BCASC(0)) u0 (.A0(a[0]),.A1(a[1]),.B0(b[0]),.B1(b[1]),.P0(p0[0]),.PCOUT0(pc0[0]),.PCOUT47(pc0[47]),.BCOUT0(bco0[0]),.BCOUT1(bco0[1]));
  DSP48E1_DSP48E1 #(.ZMUX(5), .BCASC(1)) u1 (.A0(a[0]),.A1(a[1]),.B0(b[0]),.BCIN0(bco0[0]),.BCIN1(bco0[1]),.PCIN0(pc0[0]),.PCIN47(pc0[47]),.P0(p1[0]),.BCOUT0(bco1[0]));
endmodule
