module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_26) %281#1 {connectedBlocks = [5 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_28) %281#0 {connectedBlocks = [4 : i32, 5 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i3>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br7"} : <>
    %6 = mux %9#0 [%3, %trueResult_80] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %8 = mux %9#1 [%4, %trueResult_82] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_84]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %12 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i3>
    %14 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %15 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i3>
    %16 = br %7#0 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i3>
    %17 = br %10#1 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %18 = mux %23#2 [%13, %trueResult_68] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %20 = mux %23#3 [%14, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %23#1 [%15, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %22 = mux %23#0 [%16, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%17, %trueResult_76]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %34 = mux %41#4 [%27, %trueResult_52] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %36 = mux %41#5 [%28, %trueResult_54] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %41#1 [%29, %trueResult_56] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %38 = mux %41#0 [%30, %trueResult_58] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = mux %41#3 [%31, %trueResult_60] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %40 = mux %41#2 [%32, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %result_4, %index_5 = control_merge [%33, %trueResult_64]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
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
    %54 = mux %76#6 [%45, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %55:2 = fork [2] %54 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i3>
    %56 = extui %55#0 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i3> to <i10>
    %57 = mux %76#7 [%46, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %59 = mux %76#1 [%47, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i3>, <i3>] to <i3>
    %60 = mux %76#0 [%48, %trueResult_38] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %61:3 = fork [3] %60 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i3>
    %62 = extui %61#0 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i10>
    %63 = extui %61#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i64>
    %64:5 = fork [5] %63 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %65 = mux %76#3 [%49, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %66 = mux %76#2 [%50, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %67:3 = fork [3] %66 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i3>
    %68 = extui %67#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %69 = extui %67#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i64>
    %71 = mux %76#5 [%51, %trueResult_44] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %72 = mux %76#4 [%52, %trueResult_46] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %73:3 = fork [3] %72 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i3>
    %74 = extui %73#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %75 = extui %73#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%53, %trueResult_48]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %76:8 = fork [8] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source0"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source1"} : <>
    %80 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %81 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %82 = constant %81 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i64>
    %84 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %85 = constant %84 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i64>
    %87 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %88 = constant %87 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %90 = shli %64#0, %89#1 {handshake.bb = 4 : ui32, handshake.name = "shli0"} : <i64>
    %91 = trunci %90 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %92 = shli %64#1, %86#1 {handshake.bb = 4 : ui32, handshake.name = "shli1"} : <i64>
    %93 = trunci %92 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %95 = addi %62, %94 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %96 = shli %64#2, %83#1 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %97 = trunci %96 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %98 = shli %64#3, %78 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %99 = trunci %98 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %100 = shli %64#4, %80 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %101 = trunci %100 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 4 : ui32, handshake.name = "addi16"} : <i10>
    %103 = addi %97, %102 {handshake.bb = 4 : ui32, handshake.name = "addi17"} : <i10>
    %104 = addi %95, %103 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i10>
    %105 = shli %70#0, %86#0 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %106 = trunci %105 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %107 = shli %70#1, %83#0 {handshake.bb = 4 : ui32, handshake.name = "shli6"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 4 : ui32, handshake.name = "addi19"} : <i10>
    %110 = addi %68, %109 {handshake.bb = 4 : ui32, handshake.name = "addi20"} : <i10>
    %111 = shli %75, %89#0 {handshake.bb = 4 : ui32, handshake.name = "shli7"} : <i64>
    %112 = trunci %111 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %113 = addi %74, %112 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %114 = addi %104, %110 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i10>
    %115 = addi %113, %56 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i10>
    %116 = addi %114, %115 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%116] %outputs_0#0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %117 = cmpi eq, %dataResult, %58#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i32>
    %118:9 = fork [9] %117 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult, %falseResult = cond_br %118#1, %59 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %trueResult_8, %falseResult_9 = cond_br %118#3, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %118#5, %71 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %118#6, %55#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %118#8, %result_6 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %118#7, %58#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink0"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %118#0, %61#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    sink %trueResult_18 {handshake.name = "sink1"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %118#2, %67#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_20 {handshake.name = "sink2"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %118#4, %73#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %119 = merge %trueResult {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i3>
    %120:4 = fork [4] %119 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i3>
    %121 = extui %120#0 {handshake.bb = 5 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %122 = extui %120#1 {handshake.bb = 5 : ui32, handshake.name = "extui24"} : <i3> to <i10>
    %123 = merge %trueResult_8 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i3>
    %124:4 = fork [4] %123 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i3>
    %125 = extui %124#0 {handshake.bb = 5 : ui32, handshake.name = "extui25"} : <i3> to <i10>
    %126 = extui %124#1 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %127 = merge %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i3>
    %128:4 = fork [4] %127 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i3>
    %129 = extui %128#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %130 = extui %128#1 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %131 = merge %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i3>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i3>
    %133 = extui %132#0 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %134 = extui %132#1 {handshake.bb = 5 : ui32, handshake.name = "extui30"} : <i3> to <i10>
    %result_24, %index_25 = control_merge [%trueResult_14]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_25 {handshake.name = "sink4"} : <i1>
    %135 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %136 = constant %135 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 5 : i64} : <>, <i64>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %138 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %139 = constant %138 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 6 : i64} : <>, <i64>
    %140:2 = fork [2] %139 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %141 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %142 = constant %141 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 4 : i64} : <>, <i64>
    %143:4 = fork [4] %142 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %145 = constant %144 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %146:4 = fork [4] %145 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i64>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %148 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %149:4 = fork [4] %148 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i64>
    %150 = extui %120#3 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %151:5 = fork [5] %150 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i64>
    %152 = extui %124#3 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %153:2 = fork [2] %152 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i64>
    %154 = extui %128#3 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %155 = shli %151#4, %149#3 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i64>
    %156 = trunci %155 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %157 = shli %151#3, %146#3 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i64>
    %158 = trunci %157 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %159 = addi %156, %158 {handshake.bb = 5 : ui32, handshake.name = "addi22"} : <i10>
    %160 = addi %121, %159 {handshake.bb = 5 : ui32, handshake.name = "addi23"} : <i10>
    %161 = shli %151#2, %143#3 {handshake.bb = 5 : ui32, handshake.name = "shli10"} : <i64>
    %162 = trunci %161 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %163 = shli %151#1, %137#1 {handshake.bb = 5 : ui32, handshake.name = "shli11"} : <i64>
    %164 = trunci %163 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %165 = shli %151#0, %140#1 {handshake.bb = 5 : ui32, handshake.name = "shli12"} : <i64>
    %166 = trunci %165 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 5 : ui32, handshake.name = "addi24"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 5 : ui32, handshake.name = "addi25"} : <i10>
    %169 = addi %160, %168 {handshake.bb = 5 : ui32, handshake.name = "addi26"} : <i10>
    %170 = shli %153#1, %146#2 {handshake.bb = 5 : ui32, handshake.name = "shli13"} : <i64>
    %171 = trunci %170 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %172 = shli %153#0, %143#2 {handshake.bb = 5 : ui32, handshake.name = "shli14"} : <i64>
    %173 = trunci %172 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %174 = addi %171, %173 {handshake.bb = 5 : ui32, handshake.name = "addi27"} : <i10>
    %175 = addi %125, %174 {handshake.bb = 5 : ui32, handshake.name = "addi28"} : <i10>
    %176 = shli %154, %149#2 {handshake.bb = 5 : ui32, handshake.name = "shli15"} : <i64>
    %177 = trunci %176 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %178 = addi %129, %177 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %179 = addi %169, %175 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i10>
    %180 = addi %178, %133 {handshake.bb = 5 : ui32, handshake.name = "addi4"} : <i10>
    %181 = addi %179, %180 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_26, %dataResult_27 = load[%181] %outputs {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %182 = extui %120#2 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i3> to <i64>
    %183:5 = fork [5] %182 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i64>
    %184 = extui %124#2 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i3> to <i64>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %186 = extui %128#2 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i64>
    %187 = shli %183#4, %149#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %188 = trunci %187 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %189 = shli %183#3, %146#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %190 = trunci %189 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %191 = addi %188, %190 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %192 = addi %122, %191 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %193 = shli %183#2, %143#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %194 = trunci %193 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %195 = shli %183#1, %137#0 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %196 = trunci %195 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %197 = shli %183#0, %140#0 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %200 = addi %194, %199 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %201 = addi %192, %200 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %202 = shli %185#1, %146#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %203 = trunci %202 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %204 = shli %185#0, %143#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %205 = trunci %204 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %206 = addi %203, %205 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %207 = addi %126, %206 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %208 = shli %186, %149#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %209 = trunci %208 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %210 = addi %130, %209 {handshake.bb = 5 : ui32, handshake.name = "addi37"} : <i10>
    %211 = addi %201, %207 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %212 = addi %210, %134 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %213 = addi %211, %212 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_28, %dataResult_29 = load[%213] %outputs_0#1 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %214 = addi %dataResult_27, %dataResult_29 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %215 = br %214 {handshake.bb = 5 : ui32, handshake.name = "br29"} : <i32>
    %216 = br %result_24 {handshake.bb = 5 : ui32, handshake.name = "br30"} : <>
    %217 = merge %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %218 = merge %falseResult {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i3>
    %219 = merge %falseResult_19 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i3>
    %220 = merge %falseResult_9 {handshake.bb = 6 : ui32, handshake.name = "merge7"} : <i3>
    %221 = merge %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i3>
    %222 = merge %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i3>
    %223 = merge %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i3>
    %224 = merge %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i3>
    %225 = extui %224 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %226 = constant %228 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %result_30, %index_31 = control_merge [%falseResult_15]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink5"} : <i1>
    %227 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %228 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %229 = addi %225, %226 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i4>
    %230:2 = fork [2] %229 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i4>
    %231 = trunci %230#0 {handshake.bb = 6 : ui32, handshake.name = "trunci24"} : <i4> to <i3>
    %232 = constant %227 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %233 = cmpi ult, %230#1, %232 {handshake.bb = 6 : ui32, handshake.name = "cmpi1"} : <i4>
    %234:9 = fork [9] %233 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %234#0, %231 {handshake.bb = 6 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %falseResult_33 {handshake.name = "sink6"} : <i3>
    %trueResult_34, %falseResult_35 = cond_br %234#7, %217 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %234#2, %218 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %234#1, %219 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_40, %falseResult_41 = cond_br %234#4, %220 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_42, %falseResult_43 = cond_br %234#3, %221 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i3>
    %trueResult_44, %falseResult_45 = cond_br %234#6, %222 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_46, %falseResult_47 = cond_br %234#5, %223 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink7"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %234#8, %result_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %235 = merge %falseResult_35 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i32>
    %236 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge13"} : <i3>
    %237 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge14"} : <i3>
    %238 = merge %falseResult_41 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i3>
    %239 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i3>
    %240 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i3>
    %241 = extui %240 {handshake.bb = 7 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %242 = constant %244 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %result_50, %index_51 = control_merge [%falseResult_49]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink8"} : <i1>
    %243 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %244 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %245 = addi %241, %242 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %246:2 = fork [2] %245 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i4>
    %247 = trunci %246#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %248 = constant %243 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %249 = cmpi ult, %246#1, %248 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %250:7 = fork [7] %249 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %250#0, %247 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    sink %falseResult_53 {handshake.name = "sink9"} : <i3>
    %trueResult_54, %falseResult_55 = cond_br %250#5, %235 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %250#2, %236 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_58, %falseResult_59 = cond_br %250#1, %237 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    %trueResult_60, %falseResult_61 = cond_br %250#4, %238 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    %trueResult_62, %falseResult_63 = cond_br %250#3, %239 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_63 {handshake.name = "sink10"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %250#6, %result_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %251 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i32>
    %252 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i3>
    %253 = merge %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i3>
    %254 = merge %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i3>
    %255 = extui %254 {handshake.bb = 8 : ui32, handshake.name = "extui33"} : <i3> to <i4>
    %256 = constant %258 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %result_66, %index_67 = control_merge [%falseResult_65]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink11"} : <i1>
    %257 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %258 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %259 = addi %255, %256 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %260:2 = fork [2] %259 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <i4>
    %261 = trunci %260#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %262 = constant %257 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %263 = cmpi ult, %260#1, %262 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %264:5 = fork [5] %263 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %264#0, %261 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    sink %falseResult_69 {handshake.name = "sink12"} : <i3>
    %trueResult_70, %falseResult_71 = cond_br %264#3, %251 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %264#2, %252 {handshake.bb = 8 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_74, %falseResult_75 = cond_br %264#1, %253 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_75 {handshake.name = "sink13"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %264#4, %result_66 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %265 = merge %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "merge22"} : <i32>
    %266 = merge %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "merge23"} : <i3>
    %267 = extui %266 {handshake.bb = 9 : ui32, handshake.name = "extui34"} : <i3> to <i4>
    %268 = constant %271 {handshake.bb = 9 : ui32, handshake.name = "constant33", value = 1 : i4} : <>, <i4>
    %result_78, %index_79 = control_merge [%falseResult_77]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_79 {handshake.name = "sink14"} : <i1>
    %269:2 = fork [2] %result_78 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <>
    %270 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %271 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %272 = addi %267, %268 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %273:2 = fork [2] %272 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i4>
    %274 = trunci %273#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %275 = constant %270 {handshake.bb = 9 : ui32, handshake.name = "constant34", value = 5 : i4} : <>, <i4>
    %276 = cmpi ult, %273#1, %275 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %277:4 = fork [4] %276 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %277#0, %274 {handshake.bb = 9 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_81 {handshake.name = "sink15"} : <i3>
    %trueResult_82, %falseResult_83 = cond_br %277#1, %265 {handshake.bb = 9 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink16"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %277#2, %269#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %278 = constant %269#0 {handshake.bb = 9 : ui32, handshake.name = "constant35", value = true} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %277#3, %278 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %trueResult_86 {handshake.name = "sink17"} : <i1>
    %279 = extsi %falseResult_87 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %280 = mux %index_89 [%215, %279] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_88, %index_89 = control_merge [%216, %falseResult_85]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %281:2 = fork [2] %result_88 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %280, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

