module collatz(
  input clk,
  input rst,
  input [31:0] n,
  input n_valid,
  output n_ready,
  input start_valid,
  output start_ready,
  output [31:0] out0,
  output out0_valid,
  input out0_ready,
  output end_valid,
  input end_ready
);

  wire fork0_outs_0_valid;
  wire fork0_outs_0_ready;
  wire fork0_outs_1_valid;
  wire fork0_outs_1_ready;
  wire fork0_outs_2_valid;
  wire fork0_outs_2_ready;
  wire [31:0] fork1_outs_0;
  wire fork1_outs_0_valid;
  wire fork1_outs_0_ready;
  wire [31:0] fork1_outs_1;
  wire fork1_outs_1_valid;
  wire fork1_outs_1_ready;
  wire source0_outs_valid;
  wire source0_outs_ready;
  wire [31:0] constant0_outs;
  wire constant0_outs_valid;
  wire constant0_outs_ready;
  wire [0:0] cmpi0_result;
  wire cmpi0_result_valid;
  wire cmpi0_result_ready;
  wire [0:0] fork2_outs_0;
  wire fork2_outs_0_valid;
  wire fork2_outs_0_ready;
  wire [0:0] fork2_outs_1;
  wire fork2_outs_1_valid;
  wire fork2_outs_1_ready;
  wire [0:0] fork2_outs_2;
  wire fork2_outs_2_valid;
  wire fork2_outs_2_ready;
  wire [0:0] constant2_outs;
  wire constant2_outs_valid;
  wire constant2_outs_ready;
  wire [0:0] cond_br2_trueOut;
  wire cond_br2_trueOut_valid;
  wire cond_br2_trueOut_ready;
  wire [0:0] cond_br2_falseOut;
  wire cond_br2_falseOut_valid;
  wire cond_br2_falseOut_ready;
  wire [31:0] extui0_outs;
  wire extui0_outs_valid;
  wire extui0_outs_ready;
  wire [31:0] extui1_outs;
  wire extui1_outs_valid;
  wire extui1_outs_ready;
  wire cond_br3_trueOut_valid;
  wire cond_br3_trueOut_ready;
  wire cond_br3_falseOut_valid;
  wire cond_br3_falseOut_ready;
  wire [31:0] cond_br4_trueOut;
  wire cond_br4_trueOut_valid;
  wire cond_br4_trueOut_ready;
  wire [31:0] cond_br4_falseOut;
  wire cond_br4_falseOut_valid;
  wire cond_br4_falseOut_ready;
  wire [31:0] mux0_outs;
  wire mux0_outs_valid;
  wire mux0_outs_ready;
  wire [31:0] buffer0_outs;
  wire buffer0_outs_valid;
  wire buffer0_outs_ready;
  wire [31:0] buffer1_outs;
  wire buffer1_outs_valid;
  wire buffer1_outs_ready;
  wire [31:0] fork3_outs_0;
  wire fork3_outs_0_valid;
  wire fork3_outs_0_ready;
  wire [31:0] fork3_outs_1;
  wire fork3_outs_1_valid;
  wire fork3_outs_1_ready;
  wire [31:0] fork3_outs_2;
  wire fork3_outs_2_valid;
  wire fork3_outs_2_ready;
  wire [31:0] fork3_outs_3;
  wire fork3_outs_3_valid;
  wire fork3_outs_3_ready;
  wire [0:0] trunci0_outs;
  wire trunci0_outs_valid;
  wire trunci0_outs_ready;
  wire [0:0] constant5_outs;
  wire constant5_outs_valid;
  wire constant5_outs_ready;
  wire [31:0] mux1_outs;
  wire mux1_outs_valid;
  wire mux1_outs_ready;
  wire control_merge0_outs_valid;
  wire control_merge0_outs_ready;
  wire [0:0] control_merge0_index;
  wire control_merge0_index_valid;
  wire control_merge0_index_ready;
  wire [0:0] fork4_outs_0;
  wire fork4_outs_0_valid;
  wire fork4_outs_0_ready;
  wire [0:0] fork4_outs_1;
  wire fork4_outs_1_valid;
  wire fork4_outs_1_ready;
  wire source1_outs_valid;
  wire source1_outs_ready;
  wire source2_outs_valid;
  wire source2_outs_ready;
  wire fork5_outs_0_valid;
  wire fork5_outs_0_ready;
  wire fork5_outs_1_valid;
  wire fork5_outs_1_ready;
  wire [31:0] constant4_outs;
  wire constant4_outs_valid;
  wire constant4_outs_ready;
  wire [31:0] fork6_outs_0;
  wire fork6_outs_0_valid;
  wire fork6_outs_0_ready;
  wire [31:0] fork6_outs_1;
  wire fork6_outs_1_valid;
  wire fork6_outs_1_ready;
  wire [31:0] fork6_outs_2;
  wire fork6_outs_2_valid;
  wire fork6_outs_2_ready;
  wire [31:0] fork6_outs_3;
  wire fork6_outs_3_valid;
  wire fork6_outs_3_ready;
  wire [31:0] fork6_outs_4;
  wire fork6_outs_4_valid;
  wire fork6_outs_4_ready;
  wire [0:0] andi0_result;
  wire andi0_result_valid;
  wire andi0_result_ready;
  wire [0:0] constant6_outs;
  wire constant6_outs_valid;
  wire constant6_outs_ready;
  wire [0:0] cmpi1_result;
  wire cmpi1_result_valid;
  wire cmpi1_result_ready;
  wire [31:0] shrsi0_result;
  wire shrsi0_result_valid;
  wire shrsi0_result_ready;
  wire [31:0] shli0_result;
  wire shli0_result_valid;
  wire shli0_result_ready;
  wire [31:0] addi2_result;
  wire addi2_result_valid;
  wire addi2_result_ready;
  wire [31:0] addi0_result;
  wire addi0_result_valid;
  wire addi0_result_ready;
  wire [31:0] select0_result;
  wire select0_result_valid;
  wire select0_result_ready;
  wire [31:0] fork7_outs_0;
  wire fork7_outs_0_valid;
  wire fork7_outs_0_ready;
  wire [31:0] fork7_outs_1;
  wire fork7_outs_1_valid;
  wire fork7_outs_1_ready;
  wire [31:0] buffer2_outs;
  wire buffer2_outs_valid;
  wire buffer2_outs_ready;
  wire [31:0] buffer3_outs;
  wire buffer3_outs_valid;
  wire buffer3_outs_ready;
  wire [31:0] addi1_result;
  wire addi1_result_valid;
  wire addi1_result_ready;
  wire [0:0] cmpi2_result;
  wire cmpi2_result_valid;
  wire cmpi2_result_ready;
  wire [0:0] fork8_outs_0;
  wire fork8_outs_0_valid;
  wire fork8_outs_0_ready;
  wire [0:0] fork8_outs_1;
  wire fork8_outs_1_valid;
  wire fork8_outs_1_ready;
  wire [0:0] fork8_outs_2;
  wire fork8_outs_2_valid;
  wire fork8_outs_2_ready;
  wire [31:0] cond_br5_trueOut;
  wire cond_br5_trueOut_valid;
  wire cond_br5_trueOut_ready;
  wire [31:0] cond_br5_falseOut;
  wire cond_br5_falseOut_valid;
  wire cond_br5_falseOut_ready;
  wire buffer4_outs_valid;
  wire buffer4_outs_ready;
  wire buffer5_outs_valid;
  wire buffer5_outs_ready;
  wire cond_br6_trueOut_valid;
  wire cond_br6_trueOut_ready;
  wire cond_br6_falseOut_valid;
  wire cond_br6_falseOut_ready;
  wire [31:0] cond_br7_trueOut;
  wire cond_br7_trueOut_valid;
  wire cond_br7_trueOut_ready;
  wire [31:0] cond_br7_falseOut;
  wire cond_br7_falseOut_valid;
  wire cond_br7_falseOut_ready;
  wire [31:0] mux2_outs;
  wire mux2_outs_valid;
  wire mux2_outs_ready;
  wire control_merge1_outs_valid;
  wire control_merge1_outs_ready;
  wire [0:0] control_merge1_index;
  wire control_merge1_index_valid;
  wire control_merge1_index_ready;
  wire buffer8_outs_valid;
  wire buffer8_outs_ready;
  wire buffer9_outs_valid;
  wire buffer9_outs_ready;
  wire [31:0] buffer6_outs;
  wire buffer6_outs_valid;
  wire buffer6_outs_ready;
  wire [31:0] buffer7_outs;
  wire buffer7_outs_valid;
  wire buffer7_outs_ready;

  fork_dataless #(.SIZE(3)) fork0 (
    .clk(clk),
    .rst(rst),
    .ins_valid(start_valid),
    .ins_ready(start_ready),
    .outs_valid({fork0_outs_2_valid, fork0_outs_1_valid, fork0_outs_0_valid}),
    .outs_ready({fork0_outs_2_ready, fork0_outs_1_ready, fork0_outs_0_ready})
  );
  fork_type #(.SIZE(2), .DATA_TYPE(32)) fork1 (
    .clk(clk),
    .rst(rst),
    .ins(n),
    .ins_valid(n_valid),
    .ins_ready(n_ready),
    .outs({fork1_outs_1, fork1_outs_0}),
    .outs_valid({fork1_outs_1_valid, fork1_outs_0_valid}),
    .outs_ready({fork1_outs_1_ready, fork1_outs_0_ready})
  );
  source source0 (
    .clk(clk),
    .rst(rst),
    .outs_valid(source0_outs_valid),
    .outs_ready(source0_outs_ready)
  );
  handshake_constant_0 #(.DATA_WIDTH(32)) constant0 (
    .clk(clk),
    .rst(rst),
    .ctrl_valid(source0_outs_valid),
    .ctrl_ready(source0_outs_ready),
    .outs(constant0_outs),
    .outs_valid(constant0_outs_valid),
    .outs_ready(constant0_outs_ready)
  );
  handshake_cmpi_0 #(.DATA_TYPE(32)) cmpi0 (
    .clk(clk),
    .rst(rst),
    .lhs(fork1_outs_1),
    .lhs_valid(fork1_outs_1_valid),
    .lhs_ready(fork1_outs_1_ready),
    .rhs(constant0_outs),
    .rhs_valid(constant0_outs_valid),
    .rhs_ready(constant0_outs_ready),
    .result(cmpi0_result),
    .result_valid(cmpi0_result_valid),
    .result_ready(cmpi0_result_ready)
  );
  fork_type #(.SIZE(3), .DATA_TYPE(1)) fork2 (
    .clk(clk),
    .rst(rst),
    .ins(cmpi0_result),
    .ins_valid(cmpi0_result_valid),
    .ins_ready(cmpi0_result_ready),
    .outs({fork2_outs_2, fork2_outs_1, fork2_outs_0}),
    .outs_valid({fork2_outs_2_valid, fork2_outs_1_valid, fork2_outs_0_valid}),
    .outs_ready({fork2_outs_2_ready, fork2_outs_1_ready, fork2_outs_0_ready})
  );
  handshake_constant_1 #(.DATA_WIDTH(1)) constant2 (
    .clk(clk),
    .rst(rst),
    .ctrl_valid(fork0_outs_0_valid),
    .ctrl_ready(fork0_outs_0_ready),
    .outs(constant2_outs),
    .outs_valid(constant2_outs_valid),
    .outs_ready(constant2_outs_ready)
  );
  cond_br #(.DATA_TYPE(1)) cond_br2 (
    .clk(clk),
    .rst(rst),
    .condition(fork2_outs_0),
    .condition_valid(fork2_outs_0_valid),
    .condition_ready(fork2_outs_0_ready),
    .data(constant2_outs),
    .data_valid(constant2_outs_valid),
    .data_ready(constant2_outs_ready),
    .trueOut(cond_br2_trueOut),
    .trueOut_valid(cond_br2_trueOut_valid),
    .trueOut_ready(cond_br2_trueOut_ready),
    .falseOut(cond_br2_falseOut),
    .falseOut_valid(cond_br2_falseOut_valid),
    .falseOut_ready(cond_br2_falseOut_ready)
  );
  extui #(.INPUT_TYPE(1), .OUTPUT_TYPE(32)) extui0 (
    .clk(clk),
    .rst(rst),
    .ins(cond_br2_falseOut),
    .ins_valid(cond_br2_falseOut_valid),
    .ins_ready(cond_br2_falseOut_ready),
    .outs(extui0_outs),
    .outs_valid(extui0_outs_valid),
    .outs_ready(extui0_outs_ready)
  );
  extui #(.INPUT_TYPE(1), .OUTPUT_TYPE(32)) extui1 (
    .clk(clk),
    .rst(rst),
    .ins(cond_br2_trueOut),
    .ins_valid(cond_br2_trueOut_valid),
    .ins_ready(cond_br2_trueOut_ready),
    .outs(extui1_outs),
    .outs_valid(extui1_outs_valid),
    .outs_ready(extui1_outs_ready)
  );
  cond_br_dataless cond_br3 (
    .clk(clk),
    .rst(rst),
    .condition(fork2_outs_2),
    .condition_valid(fork2_outs_2_valid),
    .condition_ready(fork2_outs_2_ready),
    .data_valid(fork0_outs_2_valid),
    .data_ready(fork0_outs_2_ready),
    .trueOut_valid(cond_br3_trueOut_valid),
    .trueOut_ready(cond_br3_trueOut_ready),
    .falseOut_valid(cond_br3_falseOut_valid),
    .falseOut_ready(cond_br3_falseOut_ready)
  );
  cond_br #(.DATA_TYPE(32)) cond_br4 (
    .clk(clk),
    .rst(rst),
    .condition(fork2_outs_1),
    .condition_valid(fork2_outs_1_valid),
    .condition_ready(fork2_outs_1_ready),
    .data(fork1_outs_0),
    .data_valid(fork1_outs_0_valid),
    .data_ready(fork1_outs_0_ready),
    .trueOut(cond_br4_trueOut),
    .trueOut_valid(cond_br4_trueOut_valid),
    .trueOut_ready(cond_br4_trueOut_ready),
    .falseOut(cond_br4_falseOut),
    .falseOut_valid(cond_br4_falseOut_valid),
    .falseOut_ready(cond_br4_falseOut_ready)
  );
  sink #(.DATA_TYPE(32)) sink0 (
    .clk(clk),
    .rst(rst),
    .ins(cond_br4_trueOut),
    .ins_valid(cond_br4_trueOut_valid),
    .ins_ready(cond_br4_trueOut_ready)
  );
  mux #(.SIZE(2), .DATA_TYPE(32), .SELECT_TYPE(1)) mux0 (
    .clk(clk),
    .rst(rst),
    .index(fork4_outs_0),
    .index_valid(fork4_outs_0_valid),
    .index_ready(fork4_outs_0_ready),
    .ins({cond_br7_falseOut, cond_br4_falseOut}),
    .ins_valid({cond_br7_falseOut_valid, cond_br4_falseOut_valid}),
    .ins_ready({cond_br7_falseOut_ready, cond_br4_falseOut_ready}),
    .outs(mux0_outs),
    .outs_valid(mux0_outs_valid),
    .outs_ready(mux0_outs_ready)
  );
  oehb #(.DATA_TYPE(32)) buffer0 (
    .clk(clk),
    .rst(rst),
    .ins(mux0_outs),
    .ins_valid(mux0_outs_valid),
    .ins_ready(mux0_outs_ready),
    .outs(buffer0_outs),
    .outs_valid(buffer0_outs_valid),
    .outs_ready(buffer0_outs_ready)
  );
  tehb #(.DATA_TYPE(32)) buffer1 (
    .clk(clk),
    .rst(rst),
    .ins(buffer0_outs),
    .ins_valid(buffer0_outs_valid),
    .ins_ready(buffer0_outs_ready),
    .outs(buffer1_outs),
    .outs_valid(buffer1_outs_valid),
    .outs_ready(buffer1_outs_ready)
  );
  fork_type #(.SIZE(4), .DATA_TYPE(32)) fork3 (
    .clk(clk),
    .rst(rst),
    .ins(buffer1_outs),
    .ins_valid(buffer1_outs_valid),
    .ins_ready(buffer1_outs_ready),
    .outs({fork3_outs_3, fork3_outs_2, fork3_outs_1, fork3_outs_0}),
    .outs_valid({fork3_outs_3_valid, fork3_outs_2_valid, fork3_outs_1_valid, fork3_outs_0_valid}),
    .outs_ready({fork3_outs_3_ready, fork3_outs_2_ready, fork3_outs_1_ready, fork3_outs_0_ready})
  );
  trunci #(.INPUT_TYPE(32), .OUTPUT_TYPE(1)) trunci0 (
    .clk(clk),
    .rst(rst),
    .ins(fork3_outs_0),
    .ins_valid(fork3_outs_0_valid),
    .ins_ready(fork3_outs_0_ready),
    .outs(trunci0_outs),
    .outs_valid(trunci0_outs_valid),
    .outs_ready(trunci0_outs_ready)
  );
  handshake_constant_2 #(.DATA_WIDTH(1)) constant5 (
    .clk(clk),
    .rst(rst),
    .ctrl_valid(fork5_outs_0_valid),
    .ctrl_ready(fork5_outs_0_ready),
    .outs(constant5_outs),
    .outs_valid(constant5_outs_valid),
    .outs_ready(constant5_outs_ready)
  );
  mux #(.SIZE(2), .DATA_TYPE(32), .SELECT_TYPE(1)) mux1 (
    .clk(clk),
    .rst(rst),
    .index(fork4_outs_1),
    .index_valid(fork4_outs_1_valid),
    .index_ready(fork4_outs_1_ready),
    .ins({cond_br5_falseOut, extui0_outs}),
    .ins_valid({cond_br5_falseOut_valid, extui0_outs_valid}),
    .ins_ready({cond_br5_falseOut_ready, extui0_outs_ready}),
    .outs(mux1_outs),
    .outs_valid(mux1_outs_valid),
    .outs_ready(mux1_outs_ready)
  );
  control_merge_dataless #(.SIZE(2), .INDEX_TYPE(1)) control_merge0 (
    .clk(clk),
    .rst(rst),
    .ins_valid({cond_br6_falseOut_valid, cond_br3_falseOut_valid}),
    .ins_ready({cond_br6_falseOut_ready, cond_br3_falseOut_ready}),
    .outs_valid(control_merge0_outs_valid),
    .outs_ready(control_merge0_outs_ready),
    .index(control_merge0_index),
    .index_valid(control_merge0_index_valid),
    .index_ready(control_merge0_index_ready)
  );
  fork_type #(.SIZE(2), .DATA_TYPE(1)) fork4 (
    .clk(clk),
    .rst(rst),
    .ins(control_merge0_index),
    .ins_valid(control_merge0_index_valid),
    .ins_ready(control_merge0_index_ready),
    .outs({fork4_outs_1, fork4_outs_0}),
    .outs_valid({fork4_outs_1_valid, fork4_outs_0_valid}),
    .outs_ready({fork4_outs_1_ready, fork4_outs_0_ready})
  );
  source source1 (
    .clk(clk),
    .rst(rst),
    .outs_valid(source1_outs_valid),
    .outs_ready(source1_outs_ready)
  );
  source source2 (
    .clk(clk),
    .rst(rst),
    .outs_valid(source2_outs_valid),
    .outs_ready(source2_outs_ready)
  );
  fork_dataless #(.SIZE(2)) fork5 (
    .clk(clk),
    .rst(rst),
    .ins_valid(source2_outs_valid),
    .ins_ready(source2_outs_ready),
    .outs_valid({fork5_outs_1_valid, fork5_outs_0_valid}),
    .outs_ready({fork5_outs_1_ready, fork5_outs_0_ready})
  );
  handshake_constant_0 #(.DATA_WIDTH(32)) constant4 (
    .clk(clk),
    .rst(rst),
    .ctrl_valid(fork5_outs_1_valid),
    .ctrl_ready(fork5_outs_1_ready),
    .outs(constant4_outs),
    .outs_valid(constant4_outs_valid),
    .outs_ready(constant4_outs_ready)
  );
  fork_type #(.SIZE(5), .DATA_TYPE(32)) fork6 (
    .clk(clk),
    .rst(rst),
    .ins(constant4_outs),
    .ins_valid(constant4_outs_valid),
    .ins_ready(constant4_outs_ready),
    .outs({fork6_outs_4, fork6_outs_3, fork6_outs_2, fork6_outs_1, fork6_outs_0}),
    .outs_valid({fork6_outs_4_valid, fork6_outs_3_valid, fork6_outs_2_valid, fork6_outs_1_valid, fork6_outs_0_valid}),
    .outs_ready({fork6_outs_4_ready, fork6_outs_3_ready, fork6_outs_2_ready, fork6_outs_1_ready, fork6_outs_0_ready})
  );
  andi #(.DATA_TYPE(1)) andi0 (
    .clk(clk),
    .rst(rst),
    .lhs(trunci0_outs),
    .lhs_valid(trunci0_outs_valid),
    .lhs_ready(trunci0_outs_ready),
    .rhs(constant5_outs),
    .rhs_valid(constant5_outs_valid),
    .rhs_ready(constant5_outs_ready),
    .result(andi0_result),
    .result_valid(andi0_result_valid),
    .result_ready(andi0_result_ready)
  );
  handshake_constant_1 #(.DATA_WIDTH(1)) constant6 (
    .clk(clk),
    .rst(rst),
    .ctrl_valid(source1_outs_valid),
    .ctrl_ready(source1_outs_ready),
    .outs(constant6_outs),
    .outs_valid(constant6_outs_valid),
    .outs_ready(constant6_outs_ready)
  );
  handshake_cmpi_1 #(.DATA_TYPE(1)) cmpi1 (
    .clk(clk),
    .rst(rst),
    .lhs(andi0_result),
    .lhs_valid(andi0_result_valid),
    .lhs_ready(andi0_result_ready),
    .rhs(constant6_outs),
    .rhs_valid(constant6_outs_valid),
    .rhs_ready(constant6_outs_ready),
    .result(cmpi1_result),
    .result_valid(cmpi1_result_valid),
    .result_ready(cmpi1_result_ready)
  );
  shrsi #(.DATA_TYPE(32)) shrsi0 (
    .clk(clk),
    .rst(rst),
    .lhs(fork3_outs_3),
    .lhs_valid(fork3_outs_3_valid),
    .lhs_ready(fork3_outs_3_ready),
    .rhs(fork6_outs_4),
    .rhs_valid(fork6_outs_4_valid),
    .rhs_ready(fork6_outs_4_ready),
    .result(shrsi0_result),
    .result_valid(shrsi0_result_valid),
    .result_ready(shrsi0_result_ready)
  );
  shli #(.DATA_TYPE(32)) shli0 (
    .clk(clk),
    .rst(rst),
    .lhs(fork3_outs_2),
    .lhs_valid(fork3_outs_2_valid),
    .lhs_ready(fork3_outs_2_ready),
    .rhs(fork6_outs_3),
    .rhs_valid(fork6_outs_3_valid),
    .rhs_ready(fork6_outs_3_ready),
    .result(shli0_result),
    .result_valid(shli0_result_valid),
    .result_ready(shli0_result_ready)
  );
  addi #(.DATA_TYPE(32)) addi2 (
    .clk(clk),
    .rst(rst),
    .lhs(fork3_outs_1),
    .lhs_valid(fork3_outs_1_valid),
    .lhs_ready(fork3_outs_1_ready),
    .rhs(shli0_result),
    .rhs_valid(shli0_result_valid),
    .rhs_ready(shli0_result_ready),
    .result(addi2_result),
    .result_valid(addi2_result_valid),
    .result_ready(addi2_result_ready)
  );
  addi #(.DATA_TYPE(32)) addi0 (
    .clk(clk),
    .rst(rst),
    .lhs(addi2_result),
    .lhs_valid(addi2_result_valid),
    .lhs_ready(addi2_result_ready),
    .rhs(fork6_outs_2),
    .rhs_valid(fork6_outs_2_valid),
    .rhs_ready(fork6_outs_2_ready),
    .result(addi0_result),
    .result_valid(addi0_result_valid),
    .result_ready(addi0_result_ready)
  );
  selector #(.DATA_TYPE(32)) select0 (
    .clk(clk),
    .rst(rst),
    .condition(cmpi1_result),
    .condition_valid(cmpi1_result_valid),
    .condition_ready(cmpi1_result_ready),
    .trueValue(shrsi0_result),
    .trueValue_valid(shrsi0_result_valid),
    .trueValue_ready(shrsi0_result_ready),
    .falseValue(addi0_result),
    .falseValue_valid(addi0_result_valid),
    .falseValue_ready(addi0_result_ready),
    .result(select0_result),
    .result_valid(select0_result_valid),
    .result_ready(select0_result_ready)
  );
  fork_type #(.SIZE(2), .DATA_TYPE(32)) fork7 (
    .clk(clk),
    .rst(rst),
    .ins(select0_result),
    .ins_valid(select0_result_valid),
    .ins_ready(select0_result_ready),
    .outs({fork7_outs_1, fork7_outs_0}),
    .outs_valid({fork7_outs_1_valid, fork7_outs_0_valid}),
    .outs_ready({fork7_outs_1_ready, fork7_outs_0_ready})
  );
  oehb #(.DATA_TYPE(32)) buffer2 (
    .clk(clk),
    .rst(rst),
    .ins(mux1_outs),
    .ins_valid(mux1_outs_valid),
    .ins_ready(mux1_outs_ready),
    .outs(buffer2_outs),
    .outs_valid(buffer2_outs_valid),
    .outs_ready(buffer2_outs_ready)
  );
  tehb #(.DATA_TYPE(32)) buffer3 (
    .clk(clk),
    .rst(rst),
    .ins(buffer2_outs),
    .ins_valid(buffer2_outs_valid),
    .ins_ready(buffer2_outs_ready),
    .outs(buffer3_outs),
    .outs_valid(buffer3_outs_valid),
    .outs_ready(buffer3_outs_ready)
  );
  addi #(.DATA_TYPE(32)) addi1 (
    .clk(clk),
    .rst(rst),
    .lhs(buffer3_outs),
    .lhs_valid(buffer3_outs_valid),
    .lhs_ready(buffer3_outs_ready),
    .rhs(fork6_outs_1),
    .rhs_valid(fork6_outs_1_valid),
    .rhs_ready(fork6_outs_1_ready),
    .result(addi1_result),
    .result_valid(addi1_result_valid),
    .result_ready(addi1_result_ready)
  );
  handshake_cmpi_0 #(.DATA_TYPE(32)) cmpi2 (
    .clk(clk),
    .rst(rst),
    .lhs(fork7_outs_1),
    .lhs_valid(fork7_outs_1_valid),
    .lhs_ready(fork7_outs_1_ready),
    .rhs(fork6_outs_0),
    .rhs_valid(fork6_outs_0_valid),
    .rhs_ready(fork6_outs_0_ready),
    .result(cmpi2_result),
    .result_valid(cmpi2_result_valid),
    .result_ready(cmpi2_result_ready)
  );
  fork_type #(.SIZE(3), .DATA_TYPE(1)) fork8 (
    .clk(clk),
    .rst(rst),
    .ins(cmpi2_result),
    .ins_valid(cmpi2_result_valid),
    .ins_ready(cmpi2_result_ready),
    .outs({fork8_outs_2, fork8_outs_1, fork8_outs_0}),
    .outs_valid({fork8_outs_2_valid, fork8_outs_1_valid, fork8_outs_0_valid}),
    .outs_ready({fork8_outs_2_ready, fork8_outs_1_ready, fork8_outs_0_ready})
  );
  cond_br #(.DATA_TYPE(32)) cond_br5 (
    .clk(clk),
    .rst(rst),
    .condition(fork8_outs_2),
    .condition_valid(fork8_outs_2_valid),
    .condition_ready(fork8_outs_2_ready),
    .data(addi1_result),
    .data_valid(addi1_result_valid),
    .data_ready(addi1_result_ready),
    .trueOut(cond_br5_trueOut),
    .trueOut_valid(cond_br5_trueOut_valid),
    .trueOut_ready(cond_br5_trueOut_ready),
    .falseOut(cond_br5_falseOut),
    .falseOut_valid(cond_br5_falseOut_valid),
    .falseOut_ready(cond_br5_falseOut_ready)
  );
  oehb_dataless buffer4 (
    .clk(clk),
    .rst(rst),
    .ins_valid(control_merge0_outs_valid),
    .ins_ready(control_merge0_outs_ready),
    .outs_valid(buffer4_outs_valid),
    .outs_ready(buffer4_outs_ready)
  );
  tehb_dataless buffer5 (
    .clk(clk),
    .rst(rst),
    .ins_valid(buffer4_outs_valid),
    .ins_ready(buffer4_outs_ready),
    .outs_valid(buffer5_outs_valid),
    .outs_ready(buffer5_outs_ready)
  );
  cond_br_dataless cond_br6 (
    .clk(clk),
    .rst(rst),
    .condition(fork8_outs_1),
    .condition_valid(fork8_outs_1_valid),
    .condition_ready(fork8_outs_1_ready),
    .data_valid(buffer5_outs_valid),
    .data_ready(buffer5_outs_ready),
    .trueOut_valid(cond_br6_trueOut_valid),
    .trueOut_ready(cond_br6_trueOut_ready),
    .falseOut_valid(cond_br6_falseOut_valid),
    .falseOut_ready(cond_br6_falseOut_ready)
  );
  cond_br #(.DATA_TYPE(32)) cond_br7 (
    .clk(clk),
    .rst(rst),
    .condition(fork8_outs_0),
    .condition_valid(fork8_outs_0_valid),
    .condition_ready(fork8_outs_0_ready),
    .data(fork7_outs_0),
    .data_valid(fork7_outs_0_valid),
    .data_ready(fork7_outs_0_ready),
    .trueOut(cond_br7_trueOut),
    .trueOut_valid(cond_br7_trueOut_valid),
    .trueOut_ready(cond_br7_trueOut_ready),
    .falseOut(cond_br7_falseOut),
    .falseOut_valid(cond_br7_falseOut_valid),
    .falseOut_ready(cond_br7_falseOut_ready)
  );
  sink #(.DATA_TYPE(32)) sink1 (
    .clk(clk),
    .rst(rst),
    .ins(cond_br7_trueOut),
    .ins_valid(cond_br7_trueOut_valid),
    .ins_ready(cond_br7_trueOut_ready)
  );
  mux #(.SIZE(2), .DATA_TYPE(32), .SELECT_TYPE(1)) mux2 (
    .clk(clk),
    .rst(rst),
    .index(control_merge1_index),
    .index_valid(control_merge1_index_valid),
    .index_ready(control_merge1_index_ready),
    .ins({cond_br5_trueOut, extui1_outs}),
    .ins_valid({cond_br5_trueOut_valid, extui1_outs_valid}),
    .ins_ready({cond_br5_trueOut_ready, extui1_outs_ready}),
    .outs(mux2_outs),
    .outs_valid(mux2_outs_valid),
    .outs_ready(mux2_outs_ready)
  );
  control_merge_dataless #(.SIZE(2), .INDEX_TYPE(1)) control_merge1 (
    .clk(clk),
    .rst(rst),
    .ins_valid({cond_br6_trueOut_valid, cond_br3_trueOut_valid}),
    .ins_ready({cond_br6_trueOut_ready, cond_br3_trueOut_ready}),
    .outs_valid(control_merge1_outs_valid),
    .outs_ready(control_merge1_outs_ready),
    .index(control_merge1_index),
    .index_valid(control_merge1_index_valid),
    .index_ready(control_merge1_index_ready)
  );
  oehb_dataless buffer8 (
    .clk(clk),
    .rst(rst),
    .ins_valid(control_merge1_outs_valid),
    .ins_ready(control_merge1_outs_ready),
    .outs_valid(buffer8_outs_valid),
    .outs_ready(buffer8_outs_ready)
  );
  tehb_dataless buffer9 (
    .clk(clk),
    .rst(rst),
    .ins_valid(buffer8_outs_valid),
    .ins_ready(buffer8_outs_ready),
    .outs_valid(buffer9_outs_valid),
    .outs_ready(buffer9_outs_ready)
  );
  sink_dataless sink2 (
    .clk(clk),
    .rst(rst),
    .ins_valid(buffer9_outs_valid),
    .ins_ready(buffer9_outs_ready)
  );
  oehb #(.DATA_TYPE(32)) buffer6 (
    .clk(clk),
    .rst(rst),
    .ins(mux2_outs),
    .ins_valid(mux2_outs_valid),
    .ins_ready(mux2_outs_ready),
    .outs(buffer6_outs),
    .outs_valid(buffer6_outs_valid),
    .outs_ready(buffer6_outs_ready)
  );
  tehb #(.DATA_TYPE(32)) buffer7 (
    .clk(clk),
    .rst(rst),
    .ins(buffer6_outs),
    .ins_valid(buffer6_outs_valid),
    .ins_ready(buffer6_outs_ready),
    .outs(buffer7_outs),
    .outs_valid(buffer7_outs_valid),
    .outs_ready(buffer7_outs_ready)
  );
  assign out0 = buffer7_outs;
  assign out0_valid = buffer7_outs_valid;
  assign buffer7_outs_ready = out0_ready;
  assign end_valid = fork0_outs_1_valid;
  assign fork0_outs_1_ready = end_ready;
endmodule
