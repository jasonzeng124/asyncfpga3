// one-off B2 (per-input ideal environment) on test_memory_12 s2 smax: a_start's sinks of the req net (n2120 -> ICBUF
// D 1705 -> w13555 / w13561, the LUTs of bridge_i.udut.umem_controller1_uhold) fall at a_start's ack (n2974) + 1705 ps;
// start's sinks fall at start's ack (n3262) + their own ICBUF D (every other kernel sink); bench sinks untouched.
// Released 5 ns after the real copy has fallen (req Q fall + D + 5000).
module bf_mon;
    integer nf; initial nf = 0;
    always @(posedge tb_ps.dut.n2974) if (tb_ps.dut.n2120 === 1'b1) begin
        #1705 force tb_ps.dut.w13555 = 1'b0; force tb_ps.dut.w13561 = 1'b0; nf = nf + 1;
        @(negedge tb_ps.dut.n2120); #(1705 + 5000) release tb_ps.dut.w13555; release tb_ps.dut.w13561;
        #1 if (tb_ps.dut.w13555 !== 1'b0) $display("BFALL-ERROR perarg a_start copy %b", tb_ps.dut.w13555);
    end
    // start's own sinks: ICBUF delays 976 (w13439, w13445 ulink_n10), 1714 (w13532/w13538 uend_hold: bench-side, but
    // start passed through to end), 1483 (w13573), 1092 (w13690, w13696), 1312 (w15040), 1279 (w17466)
    `define FS(w, d) always @(posedge tb_ps.dut.n3262) if (tb_ps.dut.n2120 === 1'b1) begin #(d) force tb_ps.dut.w = 1'b0; @(negedge tb_ps.dut.n2120); #(d + 5000) release tb_ps.dut.w; end
    `FS(w13439, 976)
    `FS(w13445, 976)
    `FS(w13532, 1714)
    `FS(w13538, 1714)
    `FS(w13573, 1483)
    `FS(w13690, 1092)
    `FS(w13696, 1092)
    `FS(w15040, 1312)
    `FS(w17466, 1279)
    always @(tb_ps.dut.n2120) if (tb_ps.dut.n2120 === 1'b0) $display("BFALL perarg reqf=%0d forced_astart=%0d", $time, nf);
endmodule
