// ring_2p5.v -- the fix round's two-phase collatz ring (research/data/twophase/README.md, RESULT 2): collatz_2p.v's
// bdc_collatz with both confounds of RESULT 1 out:
//   - the merge ARBITRATES (bd_tp_amerge, cells/bd_tp2.v: bd_arbiter, instantiated unchanged, CLAUDE.md).  The entry
//     goes into it four-phase, straight from ulink_e (so bd_tp_x42 is gone); the loop-back as pending = req ^ ack.
//   - S2 (ulink_c) is bd_tp_mlinkc: a Mousetrap stage whose enable logic reads its done through NCLOSE symmetric
//     elements, so the open pulse it makes when the token reaches it closed is guard-clean (research/tools/twophase/
//     pulse2.py).
// Everything else is collatz_2p.v's.  The loop body is a separate file (uloop_x1.v, uloop_x4.v), so the one-step and
// the x4 rings are the same ring.  build2.sh: ring_2p5.v + uloop_*.v + cells/bd_tp.v + cells/bd_tp2.v.
`default_nettype none

(* keep_hierarchy *)
module bdc_collatz #(parameter DELAY_ULOOP = 24,
                     parameter DELAY_ULINK_E = 0, parameter DELAY_ULINK_E_UACK = 2,
                     parameter DELAY_ULINK_A_NOPEN = 1, parameter DELAY_ULINK_B_NOPEN = 1,
                     parameter DELAY_ULINK_C_NOPEN = 1, parameter DELAY_ULINK_C_NCLOSE = 2,
                     parameter DELAY_ULOOP_CUTFALL = 0) (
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

    // the merge: entry (in0, four-phase: ulink_e's handshake is bd_arbiter's client handshake) and loop-back (in1,
    // two-phase), arbitrated (bd_tp2.v), in front of S2
    bd_tp_amerge umerge (
        .rst(rst),
        .in0_req(ee_req), .in0_ack(ee_ack),
        .in1_req(b_req), .in1_ack(b_ack),
        .z_req(m_req),   .z_ack(m_ack),
        .xr(x_req), .xa(x_ack), .sel(sel));

    // S2: an empty stage, with a close delay (bd_tp2.v): its enable's open pulse (a token reaching it closed) is
    // NCLOSE elements wider than bd_mlink's
    bd_tp_mlinkc #(.W(64), .DELAY(0), .NOPEN(DELAY_ULINK_C_NOPEN), .NCLOSE(DELAY_ULINK_C_NCLOSE)) ulink_c (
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
