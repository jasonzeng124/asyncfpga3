// ---------------------------------------------------------------------------
// bd_tp2.v -- the fix round's two-phase cells (research/data/twophase/README.md, RESULT 2).  Beside cells/rtl (frozen),
// as bd_tp.v; research/tools/twophase/build2.sh appends them to the kernel file.  Two cells:
//
//   bd_tp_amerge  the merge WITH AN ARBITER (CLAUDE.md: trust the arbiter, emit bd_arbiter unconditionally).  bd_tp.v's
//                 bd_tp_merge relied on the bench's one-call-at-a-time protocol instead; this one does not.
//   bd_tp_mlinkc  bd_mlink (cells/rtl/bd_mlink.v) with a CLOSE delay: the enable logic reads the request latch's
//                 output through NCLOSE symmetric elements, so the pulse an enable makes when a token reaches a
//                 closed stage (opens on the acknowledge, shuts on its own done) is NCLOSE elements wider.
//
// Every state element is one LUT reading its own output (bd_tp.v's rule), and every one moves on one input at a time.
// INIT constants: research/tools/twophase/lut_inits.py re-derives each.
// ---------------------------------------------------------------------------
`default_nettype none

// -- bd_tp_amerge: four-phase in0 (the call's entry) and two-phase in1 (the loop-back), arbitrated -----------------
// bd_arbiter (cells/rtl/bd_arb.v, instantiated unchanged) is a FOUR-phase arbiter: r1 / r2 requests, A1 / A2 their
// acknowledges, R0 = g1 + g2 the server's request, A0 the server's acknowledge (q held while A0 is high).
//   r1 = in0_req                       the entry is four-phase already (ulink_e), so it goes in as it is:
//   in0_ack = A1                       ulink_e's handshake is bd_arbiter's client handshake
//   r2 = p1 = in1_req ^ a1             two-phase in1 is PENDING while its request phase differs from its ack phase
//   a1 := A2 ? in1_req : a1            served: the ack phase takes the request phase, p1 falls, r2 returns to zero
//   e  := R0 ? m : e,  m := R0 ? m : ~e      the server's request R0 toggles z_req = e once per grant (bd_tp_x42's
//                                      master-slave toggle, one LUT6_2 so R0 reaches both functions on one pin)
//   A0 = R0 & (e == m) & (z_ack == e)  the toggle is made and the stage behind (z_ack = its done) has it; falls with R0
// sel (the header mux's select, 1 = in1's data) as bd_tp_merge: set while in1 is pending, cleared by the exit's phase
// (xr != xa), held otherwise; 0 at reset and after every exit (README: an empty ring with sel = 1 closes the datapath
// on itself through transparent latches).
module bd_tp_amerge (input  wire rst,
                     input  wire in0_req, output wire in0_ack,     // four-phase
                     input  wire in1_req, output wire in1_ack,     // two-phase
                     output wire z_req,   input  wire z_ack,       // two-phase
                     input  wire xr, input wire xa,
                     output wire sel);
    wire p1, R0, A0, A2, m, clr;
    // I0 in1_req, I1 a1: in1_req ^ a1
    (* keep *) LUT2 #(.INIT(4'h6)) up1 (.I0(in1_req), .I1(in1_ack), .O(p1));
    bd_arbiter uarb (.rst(rst), .r1(in0_req), .A1(in0_ack), .r2(p1), .A2(A2), .R0(R0), .A0(A0), .g1(), .g2());
    // I0 A2, I1 in1_req, I2 a1 (own), I3 rst: rst ? 0 : A2 ? in1_req : a1
    (* keep *) LUT4 #(.INIT(16'h00D8)) ua1 (.I0(A2), .I1(in1_req), .I2(in1_ack), .I3(rst), .O(in1_ack));
    // I0 R0, I1 e (own O6), I2 m (own O5), I3 rst, I4 0, I5 1: O6 = rst ? 0 : R0 ? m : e; O5 = rst ? 1 : R0 ? m : ~e
    (* keep *) LUT6_2 #(.INIT(64'h00E400E4_FFB1FFB1)) ut (
        .I0(R0), .I1(z_req), .I2(m), .I3(rst), .I4(1'b0), .I5(1'b1), .O6(z_req), .O5(m));
    // I0 R0, I1 e, I2 m, I3 z_ack: R0 & (e == m) & (z_ack == e)
    (* keep *) LUT4 #(.INIT(16'h8002)) uack (.I0(R0), .I1(z_req), .I2(m), .I3(z_ack), .O(A0));
    // I0 xr, I1 xa: xr != xa
    (* keep *) LUT2 #(.INIT(4'h6)) uclr (.I0(xr), .I1(xa), .O(clr));
    // I0 in1, I1 a1, I2 clr, I3 sel (own), I4 rst: rst ? 0 : (in1 != a1) ? 1 : clr ? 0 : sel
    (* keep *) LUT5 #(.INIT(32'h00006F66)) usel (.I0(in1_req), .I1(in1_ack), .I2(clr), .I3(sel), .I4(rst), .O(sel));
endmodule

// -- bd_tp_mlinkc: bd_mlink with a close delay ---------------------------------------------------------------------
// bd_mlink_ctl's three cells under the same instance names (ctl.ux, ctl.slow_reopen.uen / .uz, ctl.uq: cells/hw/
// rloc_stamp.py and research/tools/twophase/sta2.py find them by name), plus ctl.uclose: done_c = delay(done, NCLOSE),
// symmetric (both edges of done are closes), read by ux and uz in place of done.
//    en0 = rst | ~(done_c ^ ack)        ux
//    en  = s & (rst | ~(done_c ^ ack))  uz, s = uen(en0) (FASTFALL, NOPEN - 1 links)
//    done = latch(req_in, en)           uq;  ack_in = done;  req_out = delay(done, DELAY)
// What NCLOSE costs: this stage closes NCLOSE elements later after a request passes, so its predecessor's reopen
// (on this stage's done) has that much less hold margin (sta2.py H).  It is safe only while the acknowledge cannot
// come back before done_c has reached ux / uz (else en would fall on the ack and reopen on done_c): the successor's
// done is at least a matched delay away (sta2.py C2).
module bd_tp_mlinkc_ctl #(parameter NOPEN = 1, parameter NCLOSE = 1)
                         (input wire req_in, input wire ack, input wire rst,
                          output wire done, output wire en);
    wire en0, s, done_c;
    generate
        if (NCLOSE >= 1) begin : close_d
            bd_delay #(.N(NCLOSE)) uclose (.a(done), .z(done_c));
        end else begin : close_0
            assign done_c = done;
        end
    endgenerate
    // I0 done_c, I1 ack, I2 rst: rst -> 1, else ~(done_c ^ ack)
    (* keep *) LUT3 #(.INIT(8'hF9)) ux (.I0(done_c), .I1(ack), .I2(rst), .O(en0));
    generate
        if (NOPEN <= 1) begin : direct
            assign en = en0;
        end
        if (NOPEN > 1) begin : slow_reopen
            bd_delay #(.N(NOPEN - 1), .FASTFALL(1)) uen (.a(en0), .z(s));
            // I0 s, I1 done_c, I2 ack, I3 rst: s & (rst | ~(done_c ^ ack))
            (* keep *) LUT4 #(.INIT(16'hAA82)) uz (
                .I0(s), .I1(done_c), .I2(ack), .I3(rst), .O(en));
        end
    endgenerate
    bd_latch #(.W(1)) uq (.d(req_in), .en(en), .q(done));
endmodule

module bd_tp_mlinkc #(parameter W = 8, parameter DELAY = 0, parameter NOPEN = 1, parameter NCLOSE = 1)
                     (input wire rst,
                      input wire req_in, output wire ack_in,
                      input wire [W-1:0] data_in,
                      output wire req_out, input wire ack_out,
                      output wire [W-1:0] data_out);
    wire en, done;
    bd_tp_mlinkc_ctl #(.NOPEN(NOPEN), .NCLOSE(NCLOSE)) ctl (.req_in(req_in), .ack(ack_out), .rst(rst),
                                                          .done(done), .en(en));
    bd_latch #(.W(W)) lat (.d(data_in), .en(en), .q(data_out));
    assign ack_in = done;
    bd_delay #(.N(DELAY)) rdly (.a(done), .z(req_out));
endmodule

`default_nettype wire
