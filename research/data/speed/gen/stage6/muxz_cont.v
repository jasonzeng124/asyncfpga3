// stage 6: a continuous c ? a : b (vvp MUXZ) with c x / z: equal inputs pass (z/z -> z), else x.  iverilog -o t.vvp muxz_cont.v && vvp -n t.vvp
`timescale 1ps/1ps
module t;
  reg s, a, b; wire f = s ? a : b;
  integer i, j, k; reg [3:0] V;
  initial begin
    V = 4'b0000;
    for (i = 0; i < 4; i = i + 1) for (j = 0; j < 4; j = j + 1) for (k = 2; k < 4; k = k + 1) begin
      s = (k == 2) ? 1'bx : 1'bz;
      a = (i == 0) ? 1'b0 : (i == 1) ? 1'b1 : (i == 2) ? 1'bx : 1'bz;
      b = (j == 0) ? 1'b0 : (j == 1) ? 1'b1 : (j == 2) ? 1'bx : 1'bz;
      #10 $display("s=%b a=%b b=%b f=%b", s, a, b, f);
    end
  end
endmodule
