module m;
  reg [8*1024-1:0] dir, dout, fn; reg [17:0] mem0 [0:3]; reg [17:0] mem1 [0:3];
  initial begin
    if (!$value$plusargs("MEMDIR=%s", dir)) dir = "mem";
    if (!$value$plusargs("MEMOUT=%s", dout)) dout = ".";
  end
  task dump(input integer j);
    begin
      $sformat(fn, "%0s/out_%0d_a_0.hex", dout, j); $display("A[%0s]", fn); $writememh(fn, mem0); $sformat(fn, "%0d", 0);
      $sformat(fn, "%0s/out_%0d_a_1.hex", dout, j); $display("B[%0s]", fn); $writememh(fn, mem1);
    end
  endtask
endmodule
module tb;
  m u();
  initial begin #5 u.dump(0); u.dump(1); end
endmodule
