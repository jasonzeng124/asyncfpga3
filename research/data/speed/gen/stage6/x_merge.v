// stage 6 (gen_s6): vvp prints bs[1] ? "DONE" : "HANG" with bs[1] x / z as "@ANE"; if (bs[1]) / if (!bs[1]) both false.
// iverilog -gspecify -o t.vvp x_merge.v && vvp -n t.vvp   (iverilog 12: A @ANE| B [@ANE] [@ANE] C @ANE| D DONE| E HANG| F nh=0 G nh=0 H nh=0 I AB|A|Q)
module t;
  reg [31:0] bs; integer nh; reg [31:0] ill;
  initial begin
    nh = 0;
    bs = 32'h0003_0002; bs[1] = 1'bx;
    $display("A %0s|", bs[1] ? "DONE" : "HANG");
    $display("B [%0s] [%s]", bs[1] ? "DONE" : "HANG", bs[1] ? "DONE" : "HANG");
    bs[1] = 1'bz;
    $display("C %0s|", bs[1] ? "DONE" : "HANG");
    bs[1] = 1'b1; $display("D %0s|", bs[1] ? "DONE" : "HANG");
    bs[1] = 1'b0; $display("E %0s|", bs[1] ? "DONE" : "HANG");
    bs[1] = 1'bx;
    if (!bs[1]) nh = nh + 1;
    $display("F nh=%0d", nh);
    if (bs[1]) nh = nh + 10;
    $display("G nh=%0d", nh);
    while (!bs[1] && 1) begin nh = nh + 100; bs[1] = 1'b1; end
    $display("H nh=%0d", nh);
    $display("I %0s|%0s|%0s", 1'bx ? "AB" : "AC", 1'bx ? "A" : "a", 1'bx ? "Q" : "q");
  end
endmodule
