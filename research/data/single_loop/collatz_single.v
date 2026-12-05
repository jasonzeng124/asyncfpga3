// collatz_single.v -- kernels/collatz/collatz.c's loop with ALL of its logic in ONE stage
// (research/data/single_loop/README.md; PROGRAM, Owner 2026-12-03 21:40 UTC).  Hand-written from the frozen cells in
// cells/rtl/ (bd_fork, bd_join, bd_link, bd_arbiter, bd_steer, bd_delay_gated); nothing in cells/rtl/ is changed.
// Module, port and instance names follow bdc/emit.py's (bdc_collatz; uloop is a bdc_fused_* region with uor + udly;
// ulink_* links; ucond_br0 a steer), so cells/hw/gen_bench.py, the sizing rule (research/tools/corner_audit.py,
// CA_SIZERULE=1) and the GLS read it as they read an emitted kernel:
//   DELAY_ULOOP  -> BD_SZ_BRIDGE_I_UDUT_ULOOP   (bridge_i.udut.uloop.udly: THE one matched delay)
//   DELAY_ULINK_X / _UACK -> BD_SZ_BRIDGE_I_UDUT_ULINK_X / _UACK (link request pad / ack-fall hold, rule H)
//
//   start --fork--> p_end                      (as bdc's collatz: p_end is start, forked)
//        \--join(n)--> ulink_e --in0--+
//                                     uloop: arbiter merge, header mux, n&1, n>>1, n+2n+1, select, n!=1,
//        ulink_c --in1----------------+       steps + (n != 1) -- one delay chain (udly) on the request
//          ^                                  |
//          |                               ulink_a {n != 1, steps', n'}
//          |                                  |
//      ulink_b <------- continue ---- ucond_br0 (steer, select = the stored n != 1) ---- exit ---> out0 (steps)
//
// The ring (uloop -> ulink_a -> ulink_b -> ulink_c -> uloop) has three storage stages, all its logic in one segment
// (ulink_c -> uloop -> ulink_a) and the other two segments empty but for the steer's one LUT (req . s / req . ~s),
// whose select is the exit test computed in the logic segment and stored in ulink_a with the data.  The state is
// {steps, n} and the request (the control token); the entry (join + ulink_e) and the exit (the steer's exit branch)
// are outside the ring.
//
// v2 (2026-12-04 01:3x UTC): v1 had the steer straight behind uloop, its select combinational from the header mux.
// The rule (skew.py rule E) then times the select through bdc_amerge2's held select (won = g2 | in1_ack: in1_ack is
// the arbiter's A2 C-element, which rises only after the steer's own downstream acknowledged), i.e. through the chain
// and back, and calls it 4.2-4.8 ns late, unfixable (padding the chain moves both sides): a false path (A2 rises only
// while g2 is already high, so it never moves won), but one the rule cannot see.  With the select stored in a link,
// as bdc builds every steer, rule E's walk stops at the latch's d input and the false path is gone.
`default_nettype none

// The one stage.  bdc_amerge2's arbiter merge (bd_arbiter unconditionally, CLAUDE.md), with the loop body as plain
// combinational logic between the merged data and z_data, and ONE matched delay (uor + udly, bd_delay_gated: rises
// through DELAY elements, falls in one) on the request.  The expressions are bdc's own for collatz's fused regions
// (uaddi0: (n << 1) + n + 1; uselect0: even ? n >>> 1 : that; ucmpi: n != 1), so the datapath yosys builds is the
// same function in the same form.
(* keep_hierarchy *)
module bdc_fused_uloop #(parameter DELAY = 24)
    (input  wire             rst,
     input  wire             in0_req,      // entry: n (steps = 0)
     output wire             in0_ack,
     input  wire [31:0]      in0_data,
     input  wire             in1_req,      // loop-back: {steps, n}
     output wire             in1_ack,
     input  wire [63:0]      in1_data,
     output wire             z_req,
     input  wire             z_ack,
     output wire [64:0]      z_data);      // {n != 1, steps + (n != 1), next n}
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
    // the loop body
    wire [31:0] w_shl = n << 32'h1;
    wire [31:0] w_tri = n + w_shl;
    wire [31:0] w_add = w_tri + 32'h1;
    wire        w_even = (n & 32'h1) == 32'h0;
    wire [31:0] w_shr = $signed(n) >>> 32'h1;
    wire [31:0] n_next = w_even ? w_shr : w_add;
    wire        w_cont = n != 32'h1;           // the exit test: the steer's select, stored in ulink_a
    // steps + 1 when the loop goes on; steps itself (the result) when it exits
    assign z_data = {w_cont, steps + {31'h0, w_cont}, n_next};
    // the one matched delay
    wire either;
    (* keep *) LUT1 #(.INIT(2'h2)) uor (.I0(r0), .O(either));
    bd_delay_gated #(.N(DELAY)) udly (.a(either), .gate(r0), .z(z_req));
    wire unused_g1 = g1;
endmodule

(* keep_hierarchy *)
module bdc_collatz #(parameter DELAY_ULOOP = 24,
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
