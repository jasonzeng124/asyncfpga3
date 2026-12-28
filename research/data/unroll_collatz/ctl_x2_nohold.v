// collatz_x2.v -- kernels/collatz/collatz.c's loop, PREDICATED-UNROLLED x2, all its logic in ONE stage, on the
// single-loop testbed (research/data/single_loop/collatz_single.v; research/data/unroll_collatz/README.md; PROGRAM,
// Owner 2026-12-04 16:00 UTC, item 2).  Hand-written from the frozen cells in cells/rtl/ (bd_fork, bd_join, bd_link,
// bd_arbiter, bd_steer, bd_delay_gated); nothing in cells/rtl/ is changed.  Everything but uloop's combinational body
// is collatz_single.v's, byte for byte but DELAY_ULOOP's default, which the sizes set (module bdc_collatz: the ring uloop -> ulink_a -> ucond_br0 -> ulink_b ->
// ulink_c -> uloop, three storage stages, the entry join and the exit outside the ring; names are bdc's, so
// cells/hw/gen_bench.py, the sizing rule and the GLS read it as an emitted kernel: DELAY_ULOOP ->
// BD_SZ_BRIDGE_I_UDUT_ULOOP, the one matched delay).
//
// The owner's form, one exit test per trip, the second step guarded, not tested:
//     n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1); steps += d1 ? 1 : 2;   loop while n2 != 1
// step(n) = (n & 1) == 0 ? n >> 1 : 3 * n + 1 (collatz.c; bdc's own expressions, as collatz_single.v: (n << 1) + n + 1,
// $signed(n) >>> 1).  As in collatz_single.v the loop is rotated: the exit test (n != 1) is made at the head of the
// trip on the merged n, stored in ulink_a with the data and read by the steer, so "loop while n2 != 1" is the next
// trip's head test, and an entry with n == 1 leaves with steps = 0 (collatz.c's while, not a do-while).  A trip that
// continues adds d1 ? 1 : 2; the trip that exits adds 0 and its step values are dropped.  d1 is computed beside the
// second step (it selects the final mux), so the trip's chain is: header mux, step, step, the final mux.
// Trips per call: ceil(steps / 2) + 1 (the +1 is the exiting test trip, as x1's steps + 1).
`default_nettype none

// The one stage: bdc_amerge2's arbiter merge (bd_arbiter unconditionally, CLAUDE.md), the loop body as plain
// combinational logic between the merged data and z_data, and ONE matched delay (uor + udly, bd_delay_gated: rises
// through DELAY elements, falls in one) on the request.  As collatz_single.v but for the body.
(* keep_hierarchy *)
module bdc_fused_uloop #(parameter DELAY = 44)
    (input  wire             rst,
     input  wire             in0_req,      // entry: n (steps = 0)
     output wire             in0_ack,
     input  wire [31:0]      in0_data,
     input  wire             in1_req,      // loop-back: {steps, n}
     output wire             in1_ack,
     input  wire [63:0]      in1_data,
     output wire             z_req,
     input  wire             z_ack,
     output wire [64:0]      z_data);      // {n != 1, steps + increment, n after the trip}
    wire r0, g1, g2;
    bd_arbiter uarb1 (
        .rst(rst),
        .r1(in0_req), .A1(in0_ack),
        .r2(in1_req), .A2(in1_ack),
        .R0(r0),      .A0(z_ack),
        .g1(g1),      .g2(g2));
    // bdc_amerge2's select: rises with the grant, falls only once the acknowledge has gone too (bd_merge.v's rule)
    wire won = g2 | in1_ack;
    // the header mux
    wire [31:0] n     = won ? in1_data[31:0]  : in0_data;
    wire [31:0] steps = won ? in1_data[63:32] : 32'h0;
    // the exit test, once per trip, on the trip's input: the steer's select, stored in ulink_a
    wire        w_cont = n != 32'h1;
    // step 1
    wire [31:0] w1_shl = n << 32'h1;
    wire [31:0] w1_tri = n + w1_shl;
    wire [31:0] w1_add = w1_tri + 32'h1;
    wire        w1_even = (n & 32'h1) == 32'h0;
    wire [31:0] w1_shr = $signed(n) >>> 32'h1;
    wire [31:0] n1 = w1_even ? w1_shr : w1_add;
    // the guard: n reached 1 after step 1, so step 2 must not run (n holds) and the trip counts 1
    wire        d1 = n1 == 32'h1;
    // step 2, computed always, kept only when d1 is low
    wire [31:0] w2_shl = n1 << 32'h1;
    wire [31:0] w2_tri = n1 + w2_shl;
    wire [31:0] w2_add = w2_tri + 32'h1;
    wire        w2_even = (n1 & 32'h1) == 32'h0;
    wire [31:0] w2_shr = $signed(n1) >>> 32'h1;
    wire [31:0] n2s = w2_even ? w2_shr : w2_add;
    wire [31:0] n2 = n2s;   // NEGATIVE CONTROL: the guard does not hold n
    // steps += d1 ? 1 : 2 when the loop goes on; steps itself (the result) when it exits
    wire [31:0] w_inc = w_cont ? (d1 ? 32'h1 : 32'h2) : 32'h0;
    assign z_data = {w_cont, steps + w_inc, n2};
    // the one matched delay
    wire either;
    (* keep *) LUT1 #(.INIT(2'h2)) uor (.I0(r0), .O(either));
    bd_delay_gated #(.N(DELAY)) udly (.a(either), .gate(r0), .z(z_req));
    wire unused_g1 = g1;
endmodule

(* keep_hierarchy *)
module bdc_collatz #(parameter DELAY_ULOOP = 44,
                     parameter DELAY_ULINK_E = 0, parameter DELAY_ULINK_E_UACK = 6,
                     parameter DELAY_ULINK_A = 0, parameter DELAY_ULINK_A_UACK = 6,
                     parameter DELAY_ULINK_B = 0, parameter DELAY_ULINK_B_UACK = 6,
                     parameter DELAY_ULINK_C = 0, parameter DELAY_ULINK_C_UACK = 6) (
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

    // entry, outside the ring
    wire s0_req, s0_ack;
    bd_fork #(.N(2)) ufork0 (
        .rst(rst), .req(start_req), .ack(start_ack),
        .req_out({p_end_req, s0_req}), .ack_in({p_end_ack, s0_ack}));
    wire e_req, e_ack;
    bd_join #(.N(2)) ujoin0 (
        .rst(rst), .req_in({s0_req, n_req}), .ack_out({s0_ack, n_ack}),
        .req(e_req), .ack(e_ack));
    wire ee_req, ee_ack;
    wire [31:0] ee_data;
    bd_link #(.W(32), .DELAY(DELAY_ULINK_E), .DACK(DELAY_ULINK_E_UACK)) ulink_e (
        .rst(rst),
        .req_in(e_req), .ack_in(e_ack), .data_in(n_data),
        .req_out(ee_req), .ack_out(ee_ack), .data_out(ee_data));

    // the one stage
    wire l_req, l_ack;
    wire [64:0] l_data;
    wire c_req, c_ack;
    wire [63:0] c_data;
    bdc_fused_uloop #(.DELAY(DELAY_ULOOP)) uloop (
        .rst(rst),
        .in0_req(ee_req), .in0_ack(ee_ack), .in0_data(ee_data),
        .in1_req(c_req),  .in1_ack(c_ack),  .in1_data(c_data),
        .z_req(l_req), .z_ack(l_ack), .z_data(l_data));

    // the stage's storage: {n != 1, steps', n'}
    wire a_req, a_ack;
    wire [64:0] a_data;
    bd_link #(.W(65), .DELAY(DELAY_ULINK_A), .DACK(DELAY_ULINK_A_UACK)) ulink_a (
        .rst(rst),
        .req_in(l_req), .ack_in(l_ack), .data_in(l_data),
        .req_out(a_req), .ack_out(a_ack), .data_out(a_data));

    // n != 1: around the ring; n == 1: out (the exit, outside the ring)
    wire ab_req, ab_ack;
    bd_steer ucond_br0 (
        .req(a_req), .s(a_data[64]), .ack(a_ack),
        .req0(out0_req), .ack0(out0_ack),
        .req1(ab_req),   .ack1(ab_ack));
    assign out0_data = a_data[63:32];

    // the two other storage stages of the ring's one simple cycle
    wire bc_req, bc_ack;
    wire [63:0] b_data;
    bd_link #(.W(64), .DELAY(DELAY_ULINK_B), .DACK(DELAY_ULINK_B_UACK)) ulink_b (
        .rst(rst),
        .req_in(ab_req), .ack_in(ab_ack), .data_in(a_data[63:0]),
        .req_out(bc_req), .ack_out(bc_ack), .data_out(b_data));
    bd_link #(.W(64), .DELAY(DELAY_ULINK_C), .DACK(DELAY_ULINK_C_UACK)) ulink_c (
        .rst(rst),
        .req_in(bc_req), .ack_in(bc_ack), .data_in(b_data),
        .req_out(c_req), .ack_out(c_ack), .data_out(c_data));
endmodule
`default_nettype wire
