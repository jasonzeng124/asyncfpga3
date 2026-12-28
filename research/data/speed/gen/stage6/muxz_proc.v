// stage 6: the procedural ?: in a function (prims.v nsf) with c x / z: equal inputs pass (z/z -> z), else x.
module t;
  function nsf(input s, input c, input dd, input q);
    nsf = (s === 1'b1) ? 1'b0 : (c ? dd : q);
  endfunction
  reg r; integer i, j, k; reg c, a, b;
  initial begin
    for (i = 0; i < 4; i = i + 1) for (j = 0; j < 4; j = j + 1) for (k = 2; k < 4; k = k + 1) begin
      c = (k == 2) ? 1'bx : 1'bz;
      a = (i == 0) ? 1'b0 : (i == 1) ? 1'b1 : (i == 2) ? 1'bx : 1'bz;
      b = (j == 0) ? 1'b0 : (j == 1) ? 1'b1 : (j == 2) ? 1'bx : 1'bz;
      r = nsf(1'b0, c, a, b);
      $display("c=%b a=%b b=%b r=%b", c, a, b, r);
    end
  end
endmodule
