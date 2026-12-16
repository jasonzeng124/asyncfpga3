module {
  handshake.func @stencil_2d(%arg0: memref<900xi32>, %arg1: memref<10xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["orig", "filter", "sol", "orig_start", "filter_start", "sol_start", "start"], resNames = ["out0", "orig_end", "filter_end", "sol_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%120, %addressResult_41, %dataResult_42) %130#2 {connectedBlocks = [6 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<10xi32>] %arg4 (%addressResult, %addressResult_25) %130#1 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult_7, %addressResult_27) %130#0 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %5 = mux %index [%3, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%4, %trueResult_45]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %11 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %12 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <>
    %13 = mux %18#0 [%10#0, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:7 = fork [7] %13 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %18#1 [%10#1, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %18#2 [%11, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i32>
    %result_3, %index_4 = control_merge [%12, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %19:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %21 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %23 = constant %22 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %29 = shli %14#6, %24#1 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %30 = addi %14#5, %29 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i32>
    %31 = shli %14#4, %24#0 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %32 = shli %14#3, %21 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i32>
    %33 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i32>
    %34 = shli %14#2, %26 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i32>
    %35 = shli %14#1, %28 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i32>
    %36 = addi %34, %35 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i32>
    %37 = addi %33, %36 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i32>
    %38 = addi %37, %17#1 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %39 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %40 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %42 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i32>
    %43 = br %17#0 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %44 = br %14#0 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %45 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %46 = br %38 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %47 = br %19#1 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <>
    %48 = mux %61#0 [%41, %96] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %49:4 = fork [4] %48 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i4>
    %51 = trunci %49#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %52 = mux %61#1 [%42, %97] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %61#2 [%43, %98] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %61#3 [%44, %99] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %61#4 [%45, %100] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %57 = trunci %56#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i4>
    %58 = mux %61#5 [%46, %101] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%47, %102]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:6 = fork [6] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %66 = addi %57, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i4>
    %addressResult, %dataResult = load[%66] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i4>, <i32>, <i4>, <i32>
    %67 = addi %60, %51 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_7, %dataResult_8 = load[%67] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %68 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %69 = addi %52, %68 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %70 = addi %49#3, %63 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %73 = cmpi ult, %71#1, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i32>
    %74:8 = fork [8] %73 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult, %falseResult = cond_br %74#7, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %74#6, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_11, %falseResult_12 = cond_br %74#5, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_12 {handshake.name = "sink0"} : <i32>
    %trueResult_13, %falseResult_14 = cond_br %74#4, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_14 {handshake.name = "sink1"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %74#3, %49#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_16 {handshake.name = "sink2"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %74#2, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %74#0, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i2>
    sink %falseResult_20 {handshake.name = "sink3"} : <i2>
    %trueResult_21, %falseResult_22 = cond_br %74#1, %result_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %75 = merge %trueResult {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %76 = merge %trueResult_9 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %77 = merge %trueResult_11 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i32>
    %79 = trunci %78#0 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i32> to <i4>
    %80 = merge %trueResult_13 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i32> to <i10>
    %83 = merge %trueResult_15 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %84 = merge %trueResult_17 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %85 = merge %trueResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i2>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i2>
    %87 = extui %86#0 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i2> to <i4>
    %88 = extui %86#1 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i2> to <i10>
    %result_23, %index_24 = control_merge [%trueResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_24 {handshake.name = "sink4"} : <i1>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %91 = addi %79, %87 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i4>
    %addressResult_25, %dataResult_26 = load[%91] %outputs#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i4>, <i32>, <i4>, <i32>
    %92 = addi %82, %88 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i10>
    %addressResult_27, %dataResult_28 = load[%92] %outputs_1#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %93 = muli %dataResult_26, %dataResult_28 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %94 = addi %84, %93 {handshake.bb = 4 : ui32, handshake.name = "addi7"} : <i32>
    %95 = addi %83, %90 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %96 = br %95 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %97 = br %94 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %98 = br %75 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %99 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <i32>
    %100 = br %78#1 {handshake.bb = 4 : ui32, handshake.name = "br20"} : <i32>
    %101 = br %81#1 {handshake.bb = 4 : ui32, handshake.name = "br21"} : <i32>
    %102 = br %result_23 {handshake.bb = 4 : ui32, handshake.name = "br22"} : <>
    %103 = merge %falseResult_18 {handshake.bb = 5 : ui32, handshake.name = "merge7"} : <i32>
    %104 = merge %falseResult {handshake.bb = 5 : ui32, handshake.name = "merge8"} : <i32>
    %105 = merge %falseResult_10 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i32>
    %result_29, %index_30 = control_merge [%falseResult_22]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_30 {handshake.name = "sink5"} : <i1>
    %106 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %107 = constant %106 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %108 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %109 = constant %108 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %110 = addi %105, %107 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i32>
    %112 = cmpi ne, %111#1, %109 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %113#3, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_32 {handshake.name = "sink6"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %113#2, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %113#1, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_37, %falseResult_38 = cond_br %113#0, %result_29 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %114 = merge %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 6 : ui32, handshake.name = "fork19"} : <i32>
    %116 = merge %falseResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i32>
    %118 = trunci %117#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i32> to <i10>
    %result_39, %index_40 = control_merge [%falseResult_38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_40 {handshake.name = "sink7"} : <i1>
    %119:2 = fork [2] %result_39 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <>
    %120 = constant %119#0 {handshake.bb = 6 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %121 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %122 = constant %121 {handshake.bb = 6 : ui32, handshake.name = "constant18", value = 28 : i32} : <>, <i32>
    %123 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %124 = constant %123 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %addressResult_41, %dataResult_42 = store[%118] %115#0 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %125 = addi %117#1, %124 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %127 = cmpi ne, %126#1, %122 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_43, %falseResult_44 = cond_br %128#2, %126#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_44 {handshake.name = "sink8"} : <i32>
    %trueResult_45, %falseResult_46 = cond_br %128#1, %119#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_47, %falseResult_48 = cond_br %128#0, %115#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_47 {handshake.name = "sink9"} : <i32>
    %129 = merge %falseResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge12"} : <i32>
    %result_49, %index_50 = control_merge [%falseResult_46]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_50 {handshake.name = "sink10"} : <i1>
    %130:3 = fork [3] %result_49 {handshake.bb = 7 : ui32, handshake.name = "fork24"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %129, %memEnd_2, %memEnd_0, %memEnd, %0#1 : <i32>, <>, <>, <>, <>
  }
}

