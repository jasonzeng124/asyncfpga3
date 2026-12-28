// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=hold=50000: req n2329 (flop c_002126, SR w11055, ASYNC 1'b1, TCKQ 303),
// iack n5887 (driver of bridge_i.i_ack_pl), done n3514; fork inputs: ctrl_o=n2742 n=n5884 start=n6288 x=n5129
// One BFALL line per call, printed once both the request's fall (as the kernel saw it) and the flop's SR rise are known:
// clr = reqf - iack (the fall the kernel saw, after the ack), clrpath = srr + TCKQ - 1 - iack (the bench's own clear path,
// prims.v GLS_FID: SR copy lands 1 ps early, node -> Q = TCKQ - 1: the same in every mode, also where the ideal mode forced req low before the SR rose).
module bf_mon;
    time bf_tr, bf_ta, bf_tf, bf_ts; integer bf_n, bf_nf; reg bf_arm, bf_forcing;
    time bf_a0;
    time bf_a1;
    time bf_a2;
    time bf_a3;
    initial begin bf_tr = 0; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_n = 0; bf_nf = 0; bf_arm = 1'b0; bf_forcing = 1'b0; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0;
        $display("BFMON mode=hold=50000 req=n2329 iack=n5887 done=n3514 sr=w11055 ff=c_002126 tckq=303 nacks=4 release_ps=40000");
    end
    task bf_print; begin
        $display("BFALL call=%0d reqr=%0d iack=%0d reqf=%0d clr=%0d forced=%0d srr=%0d clrpath=%0d ack:ctrl_o=%0d ack:n=%0d ack:start=%0d ack:x=%0d", bf_n, bf_tr, bf_ta, bf_tf,
                 (bf_ta > 0 && bf_tf > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_ts, (bf_ta > 0 && bf_ts > 0) ? bf_ts + 303 - 1 - bf_ta : -1, bf_a0, bf_a1, bf_a2, bf_a3);
        bf_n = bf_n + 1; bf_arm = 1'b0;
    end endtask
    always @(tb_ps.dut.n2329) begin
        if (tb_ps.dut.n2329 === 1'b1 && (!bf_arm || bf_tf > 0)) begin
            if (bf_arm) bf_print;
            bf_tr = $time; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_arm = 1'b1; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0;
        end else if (tb_ps.dut.n2329 === 1'b0 && bf_arm && bf_tf == 0) begin
            bf_tf = $time;
            if (bf_ts > 0) bf_print;
        end
    end
    always @(posedge tb_ps.dut.n5887) if (bf_arm && bf_ta == 0) bf_ta = $time;
    always @(posedge tb_ps.dut.w11055) if (bf_arm && bf_ta > 0 && bf_ts == 0) begin bf_ts = $time; if (bf_tf > 0) bf_print; end
    always @(posedge tb_ps.dut.n2742) if (bf_arm && bf_tf == 0 && bf_a0 == 0) bf_a0 = $time;
    always @(posedge tb_ps.dut.n5884) if (bf_arm && bf_tf == 0 && bf_a1 == 0) bf_a1 = $time;
    always @(posedge tb_ps.dut.n6288) if (bf_arm && bf_tf == 0 && bf_a2 == 0) bf_a2 = $time;
    always @(posedge tb_ps.dut.n5129) if (bf_arm && bf_tf == 0 && bf_a3 == 0) bf_a3 = $time;
    always @(posedge tb_ps.dut.n5887) if (tb_ps.dut.n2329 === 1'b1 && !bf_forcing) begin
        bf_forcing = 1'b1; bf_nf = bf_nf + 1; force tb_ps.dut.n2329 = 1'b1;
        #(50000) release tb_ps.dut.n2329;
        #1 if (tb_ps.dut.n2329 !== 1'b0) $display("BFALL-ERROR hold=50000: req reads %b after the release at %0t", tb_ps.dut.n2329, $time);
        bf_forcing = 1'b0;
    end
endmodule
