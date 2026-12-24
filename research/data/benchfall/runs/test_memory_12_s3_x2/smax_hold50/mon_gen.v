// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=hold=50000: req n2189 (flop c_001769, SR w9728, ASYNC 1'b1),
// iack n2771 (driver of bridge_i.i_ack_pl), done n2433; fork inputs: a_end=n1468 a_start=n2443 ctrl_o=n793 start=n2778
module bf_mon;
    time bf_tr, bf_ta, bf_tf; integer bf_n, bf_nf; reg bf_up, bf_forcing;
    time bf_a0;
    time bf_a1;
    time bf_a2;
    time bf_a3;
    initial begin bf_tr = 0; bf_ta = 0; bf_tf = 0; bf_n = 0; bf_nf = 0; bf_up = 1'b0; bf_forcing = 1'b0; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0;
        $display("BFMON mode=hold=50000 req=n2189 iack=n2771 done=n2433 sr=w9728 ff=c_001769 nacks=4 release_ps=40000");
    end
    always @(tb_ps.dut.n2189) begin
        if (tb_ps.dut.n2189 === 1'b1 && !bf_up) begin bf_tr = $time; bf_ta = 0; bf_up = 1'b1; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0; end
        else if (tb_ps.dut.n2189 === 1'b0 && bf_up) begin
            bf_tf = $time; bf_up = 1'b0;
            $display("BFALL call=%0d reqr=%0d iack=%0d reqf=%0d clr=%0d forced=%0d ack:a_end=%0d ack:a_start=%0d ack:ctrl_o=%0d ack:start=%0d", bf_n, bf_tr, bf_ta, bf_tf, (bf_ta > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_a0, bf_a1, bf_a2, bf_a3);
            bf_n = bf_n + 1;
        end
    end
    always @(posedge tb_ps.dut.n2771) if (bf_up && bf_ta == 0) bf_ta = $time;
    always @(posedge tb_ps.dut.n1468) if (bf_up && bf_a0 == 0) bf_a0 = $time;
    always @(posedge tb_ps.dut.n2443) if (bf_up && bf_a1 == 0) bf_a1 = $time;
    always @(posedge tb_ps.dut.n793) if (bf_up && bf_a2 == 0) bf_a2 = $time;
    always @(posedge tb_ps.dut.n2778) if (bf_up && bf_a3 == 0) bf_a3 = $time;
    always @(posedge tb_ps.dut.n2771) if (tb_ps.dut.n2189 === 1'b1 && !bf_forcing) begin
        bf_forcing = 1'b1; bf_nf = bf_nf + 1; force tb_ps.dut.n2189 = 1'b1;
        #(50000) release tb_ps.dut.n2189;
        #1 if (tb_ps.dut.n2189 !== 1'b0) $display("BFALL-ERROR hold=50000: req reads %b after the release at %0t", tb_ps.dut.n2189, $time);
        bf_forcing = 1'b0;
    end
endmodule
