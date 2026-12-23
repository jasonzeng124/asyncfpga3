// kwin_mon.v -- cells/gls/ps/gen_kwin_mon.py: the kernel window per call (start n1054 rise -> done n3341 rise), in ps
module kwin_mon;
    time kw_t0; integer kw_n; reg kw_armed;
    initial begin kw_t0 = 0; kw_n = 0; kw_armed = 1'b0; end
    always @(tb_ps.dut.n1054) if (tb_ps.dut.n1054 === 1'b1) begin kw_t0 = $time; kw_armed = 1'b1; end
    always @(tb_ps.dut.n3341) if (tb_ps.dut.n3341 === 1'b1) begin
        if (kw_armed) $display("KWIN call=%0d req=%0d done=%0d win=%0d", kw_n, kw_t0, $time, $time - kw_t0);
        else $display("KWIN call=%0d req=none done=%0d", kw_n, $time);
        kw_n = kw_n + 1; kw_armed = 1'b0;
    end
endmodule
