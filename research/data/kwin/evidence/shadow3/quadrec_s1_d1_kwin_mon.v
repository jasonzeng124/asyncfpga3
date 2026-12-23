// kwin_mon.v -- cells/gls/ps/gen_kwin_mon.py: the kernel window per call (start n1054 rise -> done n3341 rise) and its tail (ack n15569 rise -> done fall), in ps
module kwin_mon;
    time kw_t0, kw_t1, kw_ta; integer kw_n; reg kw_armed, kw_up, kw_acked;
    initial begin kw_t0 = 0; kw_t1 = 0; kw_ta = 0; kw_n = 0; kw_armed = 1'b0; kw_up = 1'b0; kw_acked = 1'b0; end
    always @(tb_ps.dut.n1054) if (tb_ps.dut.n1054 === 1'b1) begin kw_t0 = $time; kw_armed = 1'b1; end
    always @(tb_ps.dut.n3341) if (tb_ps.dut.n3341 === 1'b1) begin
        if (kw_armed) $display("KWIN call=%0d req=%0d done=%0d win=%0d", kw_n, kw_t0, $time, $time - kw_t0);
        else $display("KWIN call=%0d req=none done=%0d", kw_n, $time);
        kw_n = kw_n + 1; kw_armed = 1'b0; kw_t1 = $time; kw_up = 1'b1; kw_acked = 1'b0;
    end else if (tb_ps.dut.n3341 === 1'b0 && kw_up) begin
        if (kw_acked) $display("KWTAIL call=%0d done=%0d ack=%0d donef=%0d tail=%0d rtz=%0d", kw_n - 1, kw_t1, kw_ta, $time, $time - kw_t1, $time - kw_ta);
        else $display("KWTAIL call=%0d done=%0d ack=none donef=%0d tail=%0d", kw_n - 1, kw_t1, $time, $time - kw_t1);
        kw_up = 1'b0;
    end
    always @(tb_ps.dut.n15569) if (tb_ps.dut.n15569 === 1'b1 && kw_up && !kw_acked) begin kw_ta = $time; kw_acked = 1'b1; end
endmodule
