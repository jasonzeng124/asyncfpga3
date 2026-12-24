// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=hold=50000: req n2542 (flop c_002101, SR w11587, ASYNC 1'b1, TCKQ 303),
// iack n5779 (driver of bridge_i.i_ack_pl), done n4466; fork inputs: ctrl_o=n15967 n=n4389 start=n5832 x=n5243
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
        $display("BFMON mode=hold=50000 req=n2542 iack=n5779 done=n4466 sr=w11587 ff=c_002101 tckq=303 nacks=4 release_ps=40000");
    end
    task bf_print; begin
        $display("BFALL call=%0d reqr=%0d iack=%0d reqf=%0d clr=%0d forced=%0d srr=%0d clrpath=%0d ack:ctrl_o=%0d ack:n=%0d ack:start=%0d ack:x=%0d", bf_n, bf_tr, bf_ta, bf_tf,
                 (bf_ta > 0 && bf_tf > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_ts, (bf_ta > 0 && bf_ts > 0) ? bf_ts + 303 - 1 - bf_ta : -1, bf_a0, bf_a1, bf_a2, bf_a3);
        bf_n = bf_n + 1; bf_arm = 1'b0;
    end endtask
    always @(tb_ps.dut.n2542) begin
        if (tb_ps.dut.n2542 === 1'b1 && (!bf_arm || bf_tf > 0)) begin
            if (bf_arm) bf_print;
            bf_tr = $time; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_arm = 1'b1; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0;
        end else if (tb_ps.dut.n2542 === 1'b0 && bf_arm && bf_tf == 0) begin
            bf_tf = $time;
            if (bf_ts > 0) bf_print;
        end
    end
    always @(posedge tb_ps.dut.n5779) if (bf_arm && bf_ta == 0) bf_ta = $time;
    always @(posedge tb_ps.dut.w11587) if (bf_arm && bf_ta > 0 && bf_ts == 0) begin bf_ts = $time; if (bf_tf > 0) bf_print; end
    always @(posedge tb_ps.dut.n15967) if (bf_arm && bf_tf == 0 && bf_a0 == 0) bf_a0 = $time;
    always @(posedge tb_ps.dut.n4389) if (bf_arm && bf_tf == 0 && bf_a1 == 0) bf_a1 = $time;
    always @(posedge tb_ps.dut.n5832) if (bf_arm && bf_tf == 0 && bf_a2 == 0) bf_a2 = $time;
    always @(posedge tb_ps.dut.n5243) if (bf_arm && bf_tf == 0 && bf_a3 == 0) bf_a3 = $time;
    always @(posedge tb_ps.dut.n5779) if (tb_ps.dut.n2542 === 1'b1 && !bf_forcing) begin
        bf_forcing = 1'b1; bf_nf = bf_nf + 1; force tb_ps.dut.n2542 = 1'b1;
        #(50000) release tb_ps.dut.n2542;
        #1 if (tb_ps.dut.n2542 !== 1'b0) $display("BFALL-ERROR hold=50000: req reads %b after the release at %0t", tb_ps.dut.n2542, $time);
        bf_forcing = 1'b0;
    end
endmodule
