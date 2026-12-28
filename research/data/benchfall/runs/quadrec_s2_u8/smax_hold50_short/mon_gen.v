// mon_gen.v -- helper benchfall gen_bf_mon.py, BF_MODE=hold=50000: req n2027 (flop c_001642, SR w9116, ASYNC 1'b1, TCKQ 322),
// iack n4592 (driver of bridge_i.i_ack_pl), done n4350; fork inputs: ctrl_o=n15943 n=n4246 start=n5636 x=n4281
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
        $display("BFMON mode=hold=50000 req=n2027 iack=n4592 done=n4350 sr=w9116 ff=c_001642 tckq=322 nacks=4 release_ps=40000");
    end
    task bf_print; begin
        $display("BFALL call=%0d reqr=%0d iack=%0d reqf=%0d clr=%0d forced=%0d srr=%0d clrpath=%0d ack:ctrl_o=%0d ack:n=%0d ack:start=%0d ack:x=%0d", bf_n, bf_tr, bf_ta, bf_tf,
                 (bf_ta > 0 && bf_tf > 0) ? bf_tf - bf_ta : -1, bf_nf, bf_ts, (bf_ta > 0 && bf_ts > 0) ? bf_ts + 322 - 1 - bf_ta : -1, bf_a0, bf_a1, bf_a2, bf_a3);
        bf_n = bf_n + 1; bf_arm = 1'b0;
    end endtask
    always @(tb_ps.dut.n2027) begin
        if (tb_ps.dut.n2027 === 1'b1 && (!bf_arm || bf_tf > 0)) begin
            if (bf_arm) bf_print;
            bf_tr = $time; bf_ta = 0; bf_tf = 0; bf_ts = 0; bf_arm = 1'b1; bf_a0 = 0; bf_a1 = 0; bf_a2 = 0; bf_a3 = 0;
        end else if (tb_ps.dut.n2027 === 1'b0 && bf_arm && bf_tf == 0) begin
            bf_tf = $time;
            if (bf_ts > 0) bf_print;
        end
    end
    always @(posedge tb_ps.dut.n4592) if (bf_arm && bf_ta == 0) bf_ta = $time;
    always @(posedge tb_ps.dut.w9116) if (bf_arm && bf_ta > 0 && bf_ts == 0) begin bf_ts = $time; if (bf_tf > 0) bf_print; end
    always @(posedge tb_ps.dut.n15943) if (bf_arm && bf_tf == 0 && bf_a0 == 0) bf_a0 = $time;
    always @(posedge tb_ps.dut.n4246) if (bf_arm && bf_tf == 0 && bf_a1 == 0) bf_a1 = $time;
    always @(posedge tb_ps.dut.n5636) if (bf_arm && bf_tf == 0 && bf_a2 == 0) bf_a2 = $time;
    always @(posedge tb_ps.dut.n4281) if (bf_arm && bf_tf == 0 && bf_a3 == 0) bf_a3 = $time;
    always @(posedge tb_ps.dut.n4592) if (tb_ps.dut.n2027 === 1'b1 && !bf_forcing) begin
        bf_forcing = 1'b1; bf_nf = bf_nf + 1; force tb_ps.dut.n2027 = 1'b1;
        #(50000) release tb_ps.dut.n2027;
        #1 if (tb_ps.dut.n2027 !== 1'b0) $display("BFALL-ERROR hold=50000: req reads %b after the release at %0t", tb_ps.dut.n2027, $time);
        bf_forcing = 1'b0;
    end
endmodule
