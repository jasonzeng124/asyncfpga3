// uloop_x1.v -- the one-step loop body of the fix round's two-phase collatz (research/data/twophase/ring_2p5.v;
// README RESULT 2): collatz_2p.v's bdc_fused_uloop, unchanged (header mux on sel, collatz_single.v's expressions, the one
// symmetric matched delay udly).  research/tools/twophase/build2.sh concatenates ring_2p5.v, this file and cells/.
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

`default_nettype wire
