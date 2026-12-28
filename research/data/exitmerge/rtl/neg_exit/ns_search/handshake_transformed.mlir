module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_48) %284#1 {connectedBlocks = [6 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_50) %284#0 {connectedBlocks = [4 : i32, 6 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br7"} : <>
    %6 = mux %9#0 [%3, %trueResult_82] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %8 = mux %9#1 [%4, %trueResult_84] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_86]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %12 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %14 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %15 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i3>
    %16 = br %7#0 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i3>
    %17 = br %10#1 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %18 = mux %23#2 [%13, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %20 = mux %23#3 [%14, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %23#1 [%15, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %22 = mux %23#0 [%16, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%17, %trueResult_78]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %25 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i1>
    %27 = extui %26 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i1> to <i3>
    %28 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %29 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i3>
    %30 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i3>
    %31 = br %19#1 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <i3>
    %32 = br %19#0 {handshake.bb = 2 : ui32, handshake.name = "br18"} : <i3>
    %33 = br %24#1 {handshake.bb = 2 : ui32, handshake.name = "br19"} : <>
    %34 = mux %41#4 [%27, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %36 = mux %41#5 [%28, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %41#1 [%29, %trueResult_58] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = mux %41#0 [%30, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = mux %41#3 [%31, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %40 = mux %41#2 [%32, %trueResult_64] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%33, %trueResult_66]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %41:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %42:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %43 = constant %42#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = br %43 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i1>
    %45 = extui %44 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i1> to <i3>
    %46 = br %36 {handshake.bb = 3 : ui32, handshake.name = "br21"} : <i32>
    %47 = br %37 {handshake.bb = 3 : ui32, handshake.name = "br22"} : <i3>
    %48 = br %38 {handshake.bb = 3 : ui32, handshake.name = "br23"} : <i3>
    %49 = br %39 {handshake.bb = 3 : ui32, handshake.name = "br24"} : <i3>
    %50 = br %40 {handshake.bb = 3 : ui32, handshake.name = "br25"} : <i3>
    %51 = br %35#1 {handshake.bb = 3 : ui32, handshake.name = "br26"} : <i3>
    %52 = br %35#0 {handshake.bb = 3 : ui32, handshake.name = "br27"} : <i3>
    %53 = br %42#1 {handshake.bb = 3 : ui32, handshake.name = "br28"} : <>
    %54 = mux %78#6 [%45, %trueResult] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %55:3 = fork [3] %54 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %56 = extui %55#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %57 = extui %55#2 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i4>
    %58 = constant %80 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %59 = mux %78#7 [%46, %trueResult_8] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %60:3 = fork [3] %59 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %61 = mux %78#1 [%47, %trueResult_10] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = mux %78#0 [%48, %trueResult_12] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %63:3 = fork [3] %62 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %64 = extui %63#0 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i10>
    %65 = extui %63#2 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i64>
    %66:5 = fork [5] %65 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %67 = mux %78#3 [%49, %trueResult_14] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %68 = mux %78#2 [%50, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %69:3 = fork [3] %68 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %70 = extui %69#0 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i10>
    %71 = extui %69#2 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i64>
    %72:2 = fork [2] %71 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %73 = mux %78#5 [%51, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %74 = mux %78#4 [%52, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %75:3 = fork [3] %74 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %76 = extui %75#0 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i10>
    %77 = extui %75#2 {handshake.bb = 4 : ui32, handshake.name = "extui23"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%53, %trueResult_22]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %78:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %80 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %82 = constant %81 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 5 : i64} : <>, <i64>
    %83 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %84 = constant %83 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 6 : i64} : <>, <i64>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %94 = shli %66#0, %93#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %95 = trunci %94 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %96 = shli %66#1, %90#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %97 = trunci %96 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %99 = addi %64, %98 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %100 = shli %66#2, %87#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %101 = trunci %100 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %102 = shli %66#3, %82 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %103 = trunci %102 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %104 = shli %66#4, %84 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %105 = trunci %104 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %107 = addi %101, %106 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %108 = addi %99, %107 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %109 = shli %72#0, %90#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %110 = trunci %109 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %111 = shli %72#1, %87#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %112 = trunci %111 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %114 = addi %70, %113 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %115 = shli %77, %93#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %116 = trunci %115 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %117 = addi %76, %116 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %118 = addi %108, %114 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %119 = addi %117, %56 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %120 = addi %118, %119 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%120] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %121:2 = fork [2] %dataResult {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %122 = cmpi eq, %121#0, %60#2 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %123 = addi %57, %58 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i4>
    %124:2 = fork [2] %123 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i4>
    %125 = trunci %124#0 {handshake.bb = 4 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %126 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %127 = cmpi ult, %124#1, %126 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i4>
    %128 = cmpi ne, %121#1, %60#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %129 = andi %128, %127 {handshake.bb = 4 : ui32, handshake.name = "andi0"} : <i1>
    %130:11 = fork [11] %129 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult, %falseResult = cond_br %130#0, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    sink %falseResult {handshake.name = "sink0"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %130#10, %60#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %130#2, %61 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %130#1, %63#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %130#4, %67 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i3>
    %trueResult_16, %falseResult_17 = cond_br %130#3, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_18, %falseResult_19 = cond_br %130#6, %73 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %130#5, %75#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %falseResult_21 {handshake.name = "sink1"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %130#9, %result_6 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %130#7, %55#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %trueResult_24 {handshake.name = "sink2"} : <i3>
    %trueResult_26, %falseResult_27 = cond_br %130#8, %122 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %trueResult_26 {handshake.name = "sink3"} : <i1>
    %131 = merge %falseResult_9 {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i32>
    %132 = merge %falseResult_11 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i3>
    %133 = merge %falseResult_13 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i3>
    %134 = merge %falseResult_15 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i3>
    %135 = merge %falseResult_17 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i3>
    %136 = merge %falseResult_19 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i3>
    %137 = merge %falseResult_25 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i3>
    %138 = merge %falseResult_27 {handshake.bb = 5 : ui32, handshake.name = "merge7"} : <i1>
    %139:8 = fork [8] %138 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %result_28, %index_29 = control_merge [%falseResult_23]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink4"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %139#7, %131 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink5"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %139#1, %132 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_34, %falseResult_35 = cond_br %139#0, %133 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink6"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %139#3, %134 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %139#2, %135 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_39 {handshake.name = "sink7"} : <i3>
    %trueResult_40, %falseResult_41 = cond_br %139#4, %136 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %139#6, %result_28 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %139#5, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %trueResult_44 {handshake.name = "sink8"} : <i3>
    %140 = merge %falseResult_33 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i3>
    %141:4 = fork [4] %140 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i3>
    %142 = extui %141#0 {handshake.bb = 6 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %143 = extui %141#1 {handshake.bb = 6 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %144 = merge %falseResult_37 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i3>
    %145:4 = fork [4] %144 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i3>
    %146 = extui %145#0 {handshake.bb = 6 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %147 = extui %145#1 {handshake.bb = 6 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %148 = merge %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i3>
    %149:4 = fork [4] %148 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i3>
    %150 = extui %149#0 {handshake.bb = 6 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %151 = extui %149#1 {handshake.bb = 6 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %152 = merge %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i3>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i3>
    %154 = extui %153#0 {handshake.bb = 6 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %155 = extui %153#1 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i10>
    %result_46, %index_47 = control_merge [%falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_47 {handshake.name = "sink9"} : <i1>
    %156 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %157 = constant %156 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 5 : i64} : <>, <i64>
    %158:2 = fork [2] %157 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %159 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %160 = constant %159 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 6 : i64} : <>, <i64>
    %161:2 = fork [2] %160 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i64>
    %162 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %163 = constant %162 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 4 : i64} : <>, <i64>
    %164:4 = fork [4] %163 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i64>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %166 = constant %165 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 3 : i64} : <>, <i64>
    %167:4 = fork [4] %166 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i64>
    %168 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %169 = constant %168 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i64} : <>, <i64>
    %170:4 = fork [4] %169 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i64>
    %171 = extui %141#3 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %172:5 = fork [5] %171 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i64>
    %173 = extui %145#3 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %174:2 = fork [2] %173 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i64>
    %175 = extui %149#3 {handshake.bb = 6 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %176 = shli %172#4, %170#3 {handshake.bb = 6 : ui32, handshake.name = "shli8"} : <i64>
    %177 = trunci %176 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %178 = shli %172#3, %167#3 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i64>
    %179 = trunci %178 {handshake.bb = 6 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %180 = addi %177, %179 {handshake.bb = 6 : ui32, handshake.name = "addi22"} : <i10>
    %181 = addi %142, %180 {handshake.bb = 6 : ui32, handshake.name = "addi23"} : <i10>
    %182 = shli %172#2, %164#3 {handshake.bb = 6 : ui32, handshake.name = "shli10"} : <i64>
    %183 = trunci %182 {handshake.bb = 6 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %184 = shli %172#1, %158#1 {handshake.bb = 6 : ui32, handshake.name = "shli11"} : <i64>
    %185 = trunci %184 {handshake.bb = 6 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %186 = shli %172#0, %161#1 {handshake.bb = 6 : ui32, handshake.name = "shli12"} : <i64>
    %187 = trunci %186 {handshake.bb = 6 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %188 = addi %185, %187 {handshake.bb = 6 : ui32, handshake.name = "addi24"} : <i10>
    %189 = addi %183, %188 {handshake.bb = 6 : ui32, handshake.name = "addi25"} : <i10>
    %190 = addi %181, %189 {handshake.bb = 6 : ui32, handshake.name = "addi26"} : <i10>
    %191 = shli %174#1, %167#2 {handshake.bb = 6 : ui32, handshake.name = "shli13"} : <i64>
    %192 = trunci %191 {handshake.bb = 6 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %193 = shli %174#0, %164#2 {handshake.bb = 6 : ui32, handshake.name = "shli14"} : <i64>
    %194 = trunci %193 {handshake.bb = 6 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 6 : ui32, handshake.name = "addi27"} : <i10>
    %196 = addi %146, %195 {handshake.bb = 6 : ui32, handshake.name = "addi28"} : <i10>
    %197 = shli %175, %170#2 {handshake.bb = 6 : ui32, handshake.name = "shli15"} : <i64>
    %198 = trunci %197 {handshake.bb = 6 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %199 = addi %150, %198 {handshake.bb = 6 : ui32, handshake.name = "addi29"} : <i10>
    %200 = addi %190, %196 {handshake.bb = 6 : ui32, handshake.name = "addi4"} : <i10>
    %201 = addi %199, %154 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i10>
    %202 = addi %200, %201 {handshake.bb = 6 : ui32, handshake.name = "addi6"} : <i10>
    %addressResult_48, %dataResult_49 = load[%202] %outputs {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %203 = extui %141#2 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %204:5 = fork [5] %203 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i64>
    %205 = extui %145#2 {handshake.bb = 6 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %206:2 = fork [2] %205 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i64>
    %207 = extui %149#2 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %208 = shli %204#4, %170#1 {handshake.bb = 6 : ui32, handshake.name = "shli16"} : <i64>
    %209 = trunci %208 {handshake.bb = 6 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %210 = shli %204#3, %167#1 {handshake.bb = 6 : ui32, handshake.name = "shli17"} : <i64>
    %211 = trunci %210 {handshake.bb = 6 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %212 = addi %209, %211 {handshake.bb = 6 : ui32, handshake.name = "addi30"} : <i10>
    %213 = addi %143, %212 {handshake.bb = 6 : ui32, handshake.name = "addi31"} : <i10>
    %214 = shli %204#2, %164#1 {handshake.bb = 6 : ui32, handshake.name = "shli18"} : <i64>
    %215 = trunci %214 {handshake.bb = 6 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %216 = shli %204#1, %158#0 {handshake.bb = 6 : ui32, handshake.name = "shli19"} : <i64>
    %217 = trunci %216 {handshake.bb = 6 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %218 = shli %204#0, %161#0 {handshake.bb = 6 : ui32, handshake.name = "shli20"} : <i64>
    %219 = trunci %218 {handshake.bb = 6 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %220 = addi %217, %219 {handshake.bb = 6 : ui32, handshake.name = "addi32"} : <i10>
    %221 = addi %215, %220 {handshake.bb = 6 : ui32, handshake.name = "addi33"} : <i10>
    %222 = addi %213, %221 {handshake.bb = 6 : ui32, handshake.name = "addi34"} : <i10>
    %223 = shli %206#1, %167#0 {handshake.bb = 6 : ui32, handshake.name = "shli21"} : <i64>
    %224 = trunci %223 {handshake.bb = 6 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %225 = shli %206#0, %164#0 {handshake.bb = 6 : ui32, handshake.name = "shli22"} : <i64>
    %226 = trunci %225 {handshake.bb = 6 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %227 = addi %224, %226 {handshake.bb = 6 : ui32, handshake.name = "addi35"} : <i10>
    %228 = addi %147, %227 {handshake.bb = 6 : ui32, handshake.name = "addi36"} : <i10>
    %229 = shli %207, %170#0 {handshake.bb = 6 : ui32, handshake.name = "shli23"} : <i64>
    %230 = trunci %229 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %231 = addi %151, %230 {handshake.bb = 6 : ui32, handshake.name = "addi37"} : <i10>
    %232 = addi %222, %228 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i10>
    %233 = addi %231, %155 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i10>
    %234 = addi %232, %233 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_50, %dataResult_51 = load[%234] %outputs_0#1 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %235 = addi %dataResult_49, %dataResult_51 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %236 = br %235 {handshake.bb = 6 : ui32, handshake.name = "br29"} : <i32>
    %237 = br %result_46 {handshake.bb = 6 : ui32, handshake.name = "br30"} : <>
    %238 = merge %trueResult_30 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i32>
    %239 = merge %trueResult_32 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i3>
    %240 = merge %trueResult_34 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i3>
    %241 = merge %trueResult_36 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i3>
    %242 = merge %trueResult_38 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i3>
    %243 = merge %trueResult_40 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i3>
    %244 = extui %243 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %245 = constant %247 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %result_52, %index_53 = control_merge [%trueResult_42]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_53 {handshake.name = "sink10"} : <i1>
    %246 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %247 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %248 = addi %244, %245 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %249:2 = fork [2] %248 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i4>
    %250 = trunci %249#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %251 = constant %246 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %252 = cmpi ult, %249#1, %251 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %253:7 = fork [7] %252 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %253#0, %250 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink11"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %253#5, %238 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %253#2, %239 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_60, %falseResult_61 = cond_br %253#1, %240 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_62, %falseResult_63 = cond_br %253#4, %241 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    %trueResult_64, %falseResult_65 = cond_br %253#3, %242 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i3>
    sink %falseResult_65 {handshake.name = "sink12"} : <i3>
    %trueResult_66, %falseResult_67 = cond_br %253#6, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %254 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %255 = merge %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i3>
    %256 = merge %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i3>
    %257 = merge %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i3>
    %258 = extui %257 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %259 = constant %261 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %result_68, %index_69 = control_merge [%falseResult_67]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink13"} : <i1>
    %260 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %261 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %262 = addi %258, %259 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %263:2 = fork [2] %262 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i4>
    %264 = trunci %263#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %265 = constant %260 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %266 = cmpi ult, %263#1, %265 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %267:5 = fork [5] %266 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %267#0, %264 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i3>
    sink %falseResult_71 {handshake.name = "sink14"} : <i3>
    %trueResult_72, %falseResult_73 = cond_br %267#3, %254 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %267#2, %255 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    %trueResult_76, %falseResult_77 = cond_br %267#1, %256 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i3>
    sink %falseResult_77 {handshake.name = "sink15"} : <i3>
    %trueResult_78, %falseResult_79 = cond_br %267#4, %result_68 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %268 = merge %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "merge22"} : <i32>
    %269 = merge %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "merge23"} : <i3>
    %270 = extui %269 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %271 = constant %274 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %result_80, %index_81 = control_merge [%falseResult_79]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_81 {handshake.name = "sink16"} : <i1>
    %272:2 = fork [2] %result_80 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %273 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %274 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %275 = addi %270, %271 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %276:2 = fork [2] %275 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i4>
    %277 = trunci %276#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %278 = constant %273 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %279 = cmpi ult, %276#1, %278 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %280:4 = fork [4] %279 {handshake.bb = 9 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %280#0, %277 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i3>
    sink %falseResult_83 {handshake.name = "sink17"} : <i3>
    %trueResult_84, %falseResult_85 = cond_br %280#1, %268 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink18"} : <i32>
    %trueResult_86, %falseResult_87 = cond_br %280#2, %272#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <>
    %281 = constant %272#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_88, %falseResult_89 = cond_br %280#3, %281 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <i1>
    sink %trueResult_88 {handshake.name = "sink19"} : <i1>
    %282 = extsi %falseResult_89 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %283 = mux %index_91 [%236, %282] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_90, %index_91 = control_merge [%237, %falseResult_87]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %284:2 = fork [2] %result_90 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %283, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

