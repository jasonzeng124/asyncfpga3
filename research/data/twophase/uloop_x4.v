// uloop_x4.v -- the x4 PREDICATED loop body (research/data/unroll_collatz/collatz_x4.v's expressions, unchanged) in the
// fix round's two-phase ring (ring_2p5.v; README RESULT 2, the stack test).  Interface as uloop_x1.v: the header mux on
// the merge's sticky sel, and ONE symmetric matched delay on the request (two-phase: both edges are requests).
// Trips per call: ceil(steps / 4) + 1, as the four-phase x4.
`default_nettype none

(* keep_hierarchy *)
module bdc_fused_uloop #(parameter DELAY = 84, parameter CUTFALL = 0)
    (input  wire             rst,
     input  wire             in_req,       // S2's done: a toggle per token (loop-back or entry)
     input  wire             sel,          // 1: the loop-back's {steps, n}; 0: the entry's n, steps = 0
     input  wire [31:0]      in0_data,
     input  wire [63:0]      in1_data,
     output wire             z_req,
     output wire [64:0]      z_data);      // {n != 1, steps + increment, n after the trip}
    // the header mux
    wire [31:0] n     = sel ? in1_data[31:0]  : in0_data;
    wire [31:0] steps = sel ? in1_data[63:32] : 32'h0;
    // the exit test, once per trip, on the trip's input: the steer's select, stored in ulink_a
    wire        w_cont = n != 32'h1;
    // step 1
    wire [31:0] w1_shl = n << 32'h1;
    wire [31:0] w1_tri = n + w1_shl;
    wire [31:0] w1_add = w1_tri + 32'h1;
    wire        w1_even = (n & 32'h1) == 32'h0;
    wire [31:0] w1_shr = $signed(n) >>> 32'h1;
    wire [31:0] n1 = w1_even ? w1_shr : w1_add;
    wire        d1 = n1 == 32'h1;
    // step 2, kept only when d1 is low
    wire [31:0] w2_shl = n1 << 32'h1;
    wire [31:0] w2_tri = n1 + w2_shl;
    wire [31:0] w2_add = w2_tri + 32'h1;
    wire        w2_even = (n1 & 32'h1) == 32'h0;
    wire [31:0] w2_shr = $signed(n1) >>> 32'h1;
    wire [31:0] n2s = w2_even ? w2_shr : w2_add;
    wire [31:0] n2 = d1 ? n1 : n2s;
    wire        d2 = n2 == 32'h1;
    // step 3, kept only when d2 is low
    wire [31:0] w3_shl = n2 << 32'h1;
    wire [31:0] w3_tri = n2 + w3_shl;
    wire [31:0] w3_add = w3_tri + 32'h1;
    wire        w3_even = (n2 & 32'h1) == 32'h0;
    wire [31:0] w3_shr = $signed(n2) >>> 32'h1;
    wire [31:0] n3s = w3_even ? w3_shr : w3_add;
    wire [31:0] n3 = d2 ? n2 : n3s;
    wire        d3 = n3 == 32'h1;
    // step 4, kept only when d3 is low
    wire [31:0] w4_shl = n3 << 32'h1;
    wire [31:0] w4_tri = n3 + w4_shl;
    wire [31:0] w4_add = w4_tri + 32'h1;
    wire        w4_even = (n3 & 32'h1) == 32'h0;
    wire [31:0] w4_shr = $signed(n3) >>> 32'h1;
    wire [31:0] n4s = w4_even ? w4_shr : w4_add;
    wire [31:0] n4 = d3 ? n3 : n4s;
    // steps += 1..4 (the first guard that fired) when the loop goes on; steps itself (the result) when it exits
    wire [31:0] w_inc = !w_cont ? 32'h0 : d1 ? 32'h1 : d2 ? 32'h2 : d3 ? 32'h3 : 32'h4;
`ifdef TP_RTL_LOGIC_PS
    assign #(`TP_RTL_LOGIC_PS) z_data = {w_cont, steps + w_inc, n4};
`else
    assign z_data = {w_cont, steps + w_inc, n4};
`endif
    // THE matched delay (symmetric; CUTFALL = 1 only for the negative control: rise through DELAY, fall in one)
    bd_delay #(.N(DELAY), .FASTFALL(CUTFALL)) udly (.a(in_req), .z(z_req));
    wire unused_rst = rst;
endmodule
`default_nettype wire
