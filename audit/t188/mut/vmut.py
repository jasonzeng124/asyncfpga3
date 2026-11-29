#!/usr/bin/env python3
"""T188: Verilog-level mutations of bdc's emitted kernel (v13local arm), each written to OUTDIR/<name>.v.
Each mutation is one textual edit; the script asserts the edit applied exactly once."""
import sys, re
src, out = sys.argv[1], sys.argv[2]
V = open(src).read()
M = {
 # fused datapath: d >> 3 becomes d >> 4 inside bdc_fused_uaddi1 (t = a + (b ^ c) + (d >> 3))
 'm1_shr3to4': ("wire [31:0] w_n48 = e3_data >> 32'h3;", "wire [31:0] w_n48 = e3_data >> 32'h4;"),
 # constant c0 = 0xbb67ae85 becomes 0xbb67ae84
 'm2_const': ("assign n3_data = 32'hbb67ae85;", "assign n3_data = 32'hbb67ae84;"),
 # mux2 (a's loop mux): init and loop inputs swapped (request, ack and data together)
 'm3_muxswap': (".x_req(n_trueResult_2_req), .x_ack(n_trueResult_2_ack), .x_data(n_trueResult_2_data),\n        .y_req(n_trueResult_16_req), .y_ack(n_trueResult_16_ack), .y_data(n_trueResult_16_data),",
                ".x_req(n_trueResult_16_req), .x_ack(n_trueResult_16_ack), .x_data(n_trueResult_16_data),\n        .y_req(n_trueResult_2_req), .y_ack(n_trueResult_2_ack), .y_data(n_trueResult_2_data),"),
 # a data wire only: cond_br11's true output carries c (25#0) instead of b (23#0); requests untouched
 'm4_dataonly': ("assign n_trueResult_16_u_data = n23__0_data;", "assign n_trueResult_16_u_data = n25__0_data;"),
 # cond_br12 steer outputs swapped
 'm5_steerswap': (".req0(n_falseResult_19_u_req), .ack0(n_falseResult_19_u_ack),\n        .req1(n_trueResult_18_u_req), .ack1(n_trueResult_18_u_ack));",
                  ".req0(n_trueResult_18_u_req), .ack0(n_trueResult_18_u_ack),\n        .req1(n_falseResult_19_u_req), .ack1(n_falseResult_19_u_ack));"),
 # control_merge0 inputs swapped (entry and back edge exchange index 0 / 1)
 'm6_cmswap': (".in0_req(n_trueResult_10_req), .in0_ack(n_trueResult_10_ack), .in0_data(1'b0),\n        .in1_req(n_trueResult_24_req), .in1_ack(n_trueResult_24_ack), .in1_data(1'b0),",
               ".in0_req(n_trueResult_24_req), .in0_ack(n_trueResult_24_ack), .in0_data(1'b0),\n        .in1_req(n_trueResult_10_req), .in1_ack(n_trueResult_10_ack), .in1_data(1'b0),"),
 # a depth change only: the depth-2 pipe on trueResult_16 made depth 3 (token-level identity either way)
 'm7_depth3': ("bd_pipe #(.W(32), .N(2), .DELAY(DELAY_ULINK_N_TRUERESULT_16)", "bd_pipe #(.W(32), .N(3), .DELAY(DELAY_ULINK_N_TRUERESULT_16)"),
}
for k, (a, b) in M.items():
    assert V.count(a) == 1, (k, V.count(a))
    open(f'{out}/{k}.v', 'w').write(V.replace(a, b))
    print(k, 'written')
