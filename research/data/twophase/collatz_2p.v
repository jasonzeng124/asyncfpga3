// collatz_2p.v -- research/data/single_loop/collatz_single.v's ring rebuilt as TWO-PHASE bundled data (the owner's
// two-phase TEST, PROGRAM 2026-12-04 16:15 UTC; research/data/twophase/README.md).  Same datapath, in the same one
// segment behind one matched delay; the ring keeps three storage stages in its one simple cycle (CLAUDE.md), now
// MOUSETRAP stages (cells/rtl/bd_mlink.v, unchanged: latch enable = XNOR(done, ack_out), the request through a latch
// bit of its own).  The merge, the steer and the two converters at the call boundary are new two-phase cells, beside
// cells/rtl in research/data/twophase/cells/bd_tp.v (research/tools/twophase/build.sh appends them to this file).
//
//   start --fork--> p_end                            (four-phase, as collatz_single)
//        \--join(n)--> ulink_e (bd_link) --> ux42 (4 -> 2) --in0--+
//                                                                  umerge (XOR, per-input phase acks, sel)
//        ulink_b (S1) --in1--------------------------------------+   |
//          ^                                                         ulink_c (S2, bd_mlink)
//          |                                                         |
//          |                                    uloop: header mux (sel), n&1, n>>1, n+2n+1, select, n != 1,
//          |                                           steps + (n != 1); udly = THE matched delay (symmetric:
//          |                                           a two-phase request is either edge)
//          |                                                         |
//          |                                                         ulink_a (S0, bd_mlink) {n != 1, steps', n'}
//          |                                                         |
//      (continue) <----------------------- ucond_br0 (bd_tp_steer, s = the stored n != 1) --- exit ---> ux24 (2 -> 4)
//                                                                                                    --> out0 (steps)
//
// Where the merge sits.  The four-phase testbed merges at uloop's head (bd_arbiter).  Here the merge's XOR is in
// front of S2 (ulink_c), and only the DATA select is at uloop's head (the header mux, as before).  Why: with the XOR
// at S0, S2's acknowledge would have to be S0's done corrected by the entry's phase, one more state LUT that toggles
// one LUT after done on every entry (a runt on S2's enable) or lags it on every iteration; in front of S2 the
// per-input acks are state LUTs on S1's and the entry's acknowledge, which are off the loop's cycle, and S2's ack is
// S0's done itself.  The ring's cycle: S0 done -> steer -> S1 latch -> merge XOR -> S2 latch -> udly -> S0 latch.
//
// The call boundary stays four-phase (ulink_e and the bench's out0 handshake), behind the two converters, off the
// loop's cycle.  Names follow bdc's (ulink_*, uloop, ucond_br0), so gen_bench.py maps DELAY_X to BD_SZ_BRIDGE_I_UDUT_X.
`default_nettype none

(* keep_hierarchy *)
module bdc_fused_uloop #(parameter DELAY = 24, parameter CUTFALL = 0)
    (input  wire             rst,
     input  wire             in_req,       // S2's done: a toggle per token (loop-back or entry)
     input  wire             sel,          // 1: the loop-back's {steps, n}; 0: the entry's n, steps = 0
     input  wire [31:0]      in0_data,
     input  wire [63:0]      in1_data,
     output wire             z_req,
     output wire [64:0]      z_data);      // {n != 1, steps + (n != 1), next n}
    // the header mux
    wire [31:0] n     = sel ? in1_data[31:0]  : in0_data;
    wire [31:0] steps = sel ? in1_data[63:32] : 32'h0;
    // the loop body (collatz_single.v's expressions)
    wire [31:0] w_shl = n << 32'h1;
    wire [31:0] w_tri = n + w_shl;
    wire [31:0] w_add = w_tri + 32'h1;
    wire        w_even = (n & 32'h1) == 32'h0;
    wire [31:0] w_shr = $signed(n) >>> 32'h1;
    wire [31:0] n_next = w_even ? w_shr : w_add;
    wire        w_cont = n != 32'h1;
`ifdef TP_RTL_LOGIC_PS
    // RTL only (research/tools/twophase/rtl.sh): the datapath's delay as one transport delay, so a matched delay
    // that is too short shows in an RTL sim.  Never defined in a build.
    assign #(`TP_RTL_LOGIC_PS) z_data = {w_cont, steps + {31'h0, w_cont}, n_next};
`else
    assign z_data = {w_cont, steps + {31'h0, w_cont}, n_next};
`endif
    // THE matched delay.  Symmetric (every toggle is a request).  CUTFALL = 1 is the negative control's line only:
    // bd_delay's FASTFALL form, rise through DELAY elements, fall in one.
    bd_delay #(.N(DELAY), .FASTFALL(CUTFALL)) udly (.a(in_req), .z(z_req));
    wire unused_rst = rst;
endmodule

(* keep_hierarchy *)
module bdc_collatz #(parameter DELAY_ULOOP = 24,
                     parameter DELAY_ULINK_E = 0, parameter DELAY_ULINK_E_UACK = 2,
                     parameter DELAY_ULINK_A_NOPEN = 1, parameter DELAY_ULINK_B_NOPEN = 1,
                     parameter DELAY_ULINK_C_NOPEN = 1, parameter DELAY_ULOOP_CUTFALL = 0) (
    input  wire             rst,
    input  wire             n_req,
    output wire             n_ack,
    input  wire [31:0]      n_data,
    input  wire             start_req,
    output wire             start_ack,
    output wire             out0_req,
    input  wire             out0_ack,
    output wire [31:0]      out0_data,
    output wire             p_end_req,
    input  wire             p_end_ack);

    // ---- the call's entry: four-phase, as collatz_single ----
    wire s0_req, s0_ack;
    bd_fork #(.N(2)) ufork0 (
        .rst(rst), .req(start_req), .ack(start_ack),
        .req_out({p_end_req, s0_req}), .ack_in({p_end_ack, s0_ack}));
    wire j_req, j_ack;
    bd_join #(.N(2)) ujoin0 (
        .rst(rst), .req_in({s0_req, n_req}), .ack_out({s0_ack, n_ack}),
        .req(j_req), .ack(j_ack));
    wire ee_req, ee_ack;
    wire [31:0] ee_data;
    bd_link #(.W(32), .DELAY(DELAY_ULINK_E), .DACK(DELAY_ULINK_E_UACK)) ulink_e (
        .rst(rst),
        .req_in(j_req), .ack_in(j_ack), .data_in(n_data),
        .req_out(ee_req), .ack_out(ee_ack), .data_out(ee_data));
    // four-phase -> two-phase
    wire e_req, e_ack;
    bd_tp_x42 ux42 (.rst(rst), .in_req(ee_req), .in_ack(ee_ack), .out_req(e_req), .out_ack(e_ack));

    // ---- the ring ----
    wire l_req, l_ack;          // uloop -> S0 (l_ack = S0's done)
    wire [64:0] l_data;
    wire a_req, a_ack;          // S0 -> steer
    wire [64:0] a_data;
    wire ab_req, ab_ack;        // steer (continue) -> S1
    wire b_req, b_ack;          // S1 -> merge in1
    wire [63:0] b_data;
    wire m_req, m_ack;          // merge -> S2 (m_ack = S2's done)
    wire c_req;                 // S2 -> uloop (S2's done)
    wire [63:0] c_data;
    wire x_req, x_ack;          // steer (exit) -> two-phase -> four-phase
    wire sel;

    // the merge: entry (in0) and loop-back (in1), in front of S2
    bd_tp_merge umerge (
        .rst(rst),
        .in0_req(e_req), .in0_ack(e_ack),
        .in1_req(b_req), .in1_ack(b_ack),
        .z_req(m_req),   .z_ack(m_ack),
        .xr(x_req), .xa(x_ack), .sel(sel));

    // S2: an empty stage
    bd_mlink #(.W(64), .DELAY(0), .NOPEN(DELAY_ULINK_C_NOPEN)) ulink_c (
        .rst(rst),
        .req_in(m_req), .ack_in(m_ack), .data_in(b_data),
        .req_out(c_req), .ack_out(l_ack), .data_out(c_data));

    // the one stage of logic, behind the one matched delay
    bdc_fused_uloop #(.DELAY(DELAY_ULOOP), .CUTFALL(DELAY_ULOOP_CUTFALL)) uloop (
        .rst(rst), .in_req(c_req), .sel(sel),
        .in0_data(ee_data), .in1_data(c_data),
        .z_req(l_req), .z_data(l_data));

    // S0: the stage's storage {n != 1, steps', n'}
    bd_mlink #(.W(65), .DELAY(0), .NOPEN(DELAY_ULINK_A_NOPEN)) ulink_a (
        .rst(rst),
        .req_in(l_req), .ack_in(l_ack), .data_in(l_data),
        .req_out(a_req), .ack_out(a_ack), .data_out(a_data));

    // n != 1: around the ring (req1); n == 1: out (req0)
    bd_tp_steer ucond_br0 (
        .rst(rst),
        .req(a_req), .s(a_data[64]), .ack(a_ack),
        .req0(x_req), .ack0(x_ack),
        .req1(ab_req), .ack1(ab_ack));

    // S1: an empty stage
    bd_mlink #(.W(64), .DELAY(0), .NOPEN(DELAY_ULINK_B_NOPEN)) ulink_b (
        .rst(rst),
        .req_in(ab_req), .ack_in(ab_ack), .data_in(a_data[63:0]),
        .req_out(b_req), .ack_out(b_ack), .data_out(b_data));

    // ---- the call's exit: two-phase -> four-phase; S0 holds steps until out0's acknowledge has fallen ----
    bd_tp_x24 ux24 (.rst(rst), .in_req(x_req), .in_ack(x_ack), .out_req(out0_req), .out_ack(out0_ack));
    assign out0_data = a_data[63:32];
endmodule
`default_nettype wire
