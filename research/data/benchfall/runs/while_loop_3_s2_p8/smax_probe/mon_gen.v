// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=probe: req n12580 (flop c_008236, SR w49253, ASYNC 1'b1),
// iack n4050 (driver of bridge_i.i_ack_pl), done n4052; fork inputs: a_end=n3613 a_start=n4049 bound=n5352 ctrl_o=n3883 start=n5892
module bf_mon;
    time bf_tr, bf_ta, bf_tf; integer bf_n, bf_nf; reg bf_up, bf_forcing;
    time bf_a0;
    time bf_a1;
    time bf_a2;
    time bf_a3;
    time bf_a4;
    initial begin bf_tr = 0; bf_ta = 0; bf_tf = 0; bf_n = 0; bf_nf = 0; bf_up = 1'b0; bf_forcing = 1'b0; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0; bf_a4 = 0;
        $display("BFMON mode=probe req=n12580 iack=n4050 done=n4052 sr=w49253 ff=c_008236 nacks=5 release_ps=40000");
    end
    always @(tb_ps.dut.n12580) begin
        if (tb_ps.dut.n12580 === 1'b1 && !bf_up) begin bf_tr = $time; bf_ta = 0; bf_up = 1'b1; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0; bf_a4 = 0; end
        else if (tb_ps.dut.n12580 === 1'b0 && bf_up) begin
            bf_tf = $time; bf_up = 1'b0;
            $display("BFALL call=%0d reqr=%0d iack=%0d reqf=%0d clr=%0d forced=%0d ack:a_end=%0d ack:a_start=%0d ack:bound=%0d ack:ctrl_o=%0d ack:start=%0d", bf_n, bf_tr, bf_ta, bf_tf, (bf_ta > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_a0, bf_a1, bf_a2, bf_a3, bf_a4);
            bf_n = bf_n + 1;
        end
    end
    always @(posedge tb_ps.dut.n4050) if (bf_up && bf_ta == 0) bf_ta = $time;
    always @(posedge tb_ps.dut.n3613) if (bf_up && bf_a0 == 0) bf_a0 = $time;
    always @(posedge tb_ps.dut.n4049) if (bf_up && bf_a1 == 0) bf_a1 = $time;
    always @(posedge tb_ps.dut.n5352) if (bf_up && bf_a2 == 0) bf_a2 = $time;
    always @(posedge tb_ps.dut.n3883) if (bf_up && bf_a3 == 0) bf_a3 = $time;
    always @(posedge tb_ps.dut.n5892) if (bf_up && bf_a4 == 0) bf_a4 = $time;
endmodule
