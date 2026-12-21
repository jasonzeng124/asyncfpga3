module {
  handshake.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["Array", "result", "Array_start", "result_start", "start"], resNames = ["Array_end", "result_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%159, %addressResult_59, %dataResult_60, %addressResult_61, %dataResult_62, %addressResult_63, %dataResult_64, %addressResult_65, %dataResult_66) %158#5 {connectedBlocks = [7 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg0 : memref<400xi32>] %arg2 (%addressResult, %addressResult_19, %addressResult_23) %158#4 {connectedBlocks = [2 : i32, 3 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %6 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %7 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %8 = mux %14#1 [%5#0, %trueResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %14#2 [%5#1, %trueResult_47] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %14#0 [%6, %trueResult_49] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %14#3 [%5#2, %trueResult_51] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %14#4 [%5#3, %trueResult_53] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%7, %trueResult_55]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %17 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %18 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %19 = br %18 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i1>
    %20 = extui %19 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %21 = br %12 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %22 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i32>
    %23 = br %11#1 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i5>
    %24 = br %11#0 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <i5>
    %25 = br %15#1 {handshake.bb = 1 : ui32, handshake.name = "br13"} : <>
    %26 = mux %38#3 [%16, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %38#4 [%17, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %38#2 [%20, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %30 = extui %29#0 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i9>
    %31 = mux %38#5 [%21, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %38#6 [%22, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %38#1 [%23, %trueResult_37] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = mux %38#0 [%24, %trueResult_39] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i64>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_1, %index_2 = control_merge [%25, %trueResult_41]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %38:7 = fork [7] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %45 = shli %37#0, %44 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %46 = trunci %45 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %47 = shli %37#1, %42 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %48 = trunci %47 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %49 = addi %46, %48 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i9>
    %50 = addi %49, %30 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult, %dataResult = load[%50] %outputs#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %51 = cmpi sgt, %dataResult, %40 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %52:8 = fork [8] %51 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult, %falseResult = cond_br %52#1, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %trueResult_3, %falseResult_4 = cond_br %52#0, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_5, %falseResult_6 = cond_br %52#7, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_7, %falseResult_8 = cond_br %52#6, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_9, %falseResult_10 = cond_br %52#2, %29#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %trueResult_11, %falseResult_12 = cond_br %52#5, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %52#4, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %52#3, %result_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %53 = merge %trueResult {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i5>
    %55 = merge %trueResult_3 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i5>
    %56 = merge %trueResult_5 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %57 = merge %trueResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %58 = merge %trueResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i5>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i5>
    %60 = extui %59#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %61 = merge %trueResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %62 = merge %trueResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %result_17, %index_18 = control_merge [%trueResult_15]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_18 {handshake.name = "sink0"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %69 = extui %54#1 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i5> to <i64>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %71 = shli %70#1, %68 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %73 = shli %70#0, %66 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %75 = addi %72, %74 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i9>
    %76 = addi %75, %60 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult_19, %dataResult_20 = load[%76] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %77 = addi %61, %dataResult_20 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %78 = addi %57, %64 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = br %62 {handshake.bb = 3 : ui32, handshake.name = "br14"} : <i32>
    %80 = br %77 {handshake.bb = 3 : ui32, handshake.name = "br15"} : <i32>
    %81 = br %78 {handshake.bb = 3 : ui32, handshake.name = "br16"} : <i32>
    %82 = br %56 {handshake.bb = 3 : ui32, handshake.name = "br17"} : <i32>
    %83 = br %54#0 {handshake.bb = 3 : ui32, handshake.name = "br18"} : <i5>
    %84 = br %55 {handshake.bb = 3 : ui32, handshake.name = "br19"} : <i5>
    %85 = br %59#1 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i5>
    %86 = br %result_17 {handshake.bb = 3 : ui32, handshake.name = "br21"} : <>
    %87 = merge %falseResult {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i5>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i5>
    %89 = merge %falseResult_4 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i5>
    %90 = merge %falseResult_6 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %91 = merge %falseResult_8 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %92 = merge %falseResult_10 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i5>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i5>
    %94 = extui %93#0 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i5> to <i9>
    %95 = merge %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %96 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %result_21, %index_22 = control_merge [%falseResult_16]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_22 {handshake.name = "sink1"} : <i1>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %103 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i64>
    %105 = shli %104#1, %102 {handshake.bb = 4 : ui32, handshake.name = "shli4"} : <i64>
    %106 = trunci %105 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %107 = shli %104#0, %100 {handshake.bb = 4 : ui32, handshake.name = "shli5"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %109 = addi %106, %108 {handshake.bb = 4 : ui32, handshake.name = "addi11"} : <i9>
    %110 = addi %109, %94 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i9>
    %addressResult_23, %dataResult_24 = load[%110] %outputs#2 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %111 = addi %96, %dataResult_24 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %112 = addi %90, %98 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %113 = br %111 {handshake.bb = 4 : ui32, handshake.name = "br22"} : <i32>
    %114 = br %95 {handshake.bb = 4 : ui32, handshake.name = "br23"} : <i32>
    %115 = br %91 {handshake.bb = 4 : ui32, handshake.name = "br24"} : <i32>
    %116 = br %112 {handshake.bb = 4 : ui32, handshake.name = "br25"} : <i32>
    %117 = br %88#0 {handshake.bb = 4 : ui32, handshake.name = "br26"} : <i5>
    %118 = br %89 {handshake.bb = 4 : ui32, handshake.name = "br27"} : <i5>
    %119 = br %93#1 {handshake.bb = 4 : ui32, handshake.name = "br28"} : <i5>
    %120 = br %result_21 {handshake.bb = 4 : ui32, handshake.name = "br29"} : <>
    %121 = mux %130#3 [%79, %113] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %130#4 [%80, %114] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %130#5 [%81, %115] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %130#6 [%82, %116] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %130#1 [%83, %117] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i5>, <i5>] to <i5>
    %126 = mux %130#0 [%84, %118] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i5>, <i5>] to <i5>
    %127 = mux %130#2 [%85, %119] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i5>, <i5>] to <i5>
    %128 = extui %127 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %129 = constant %132 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 1 : i6} : <>, <i6>
    %result_25, %index_26 = control_merge [%86, %120]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %130:7 = fork [7] %index_26 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    %131 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %132 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %133 = addi %128, %129 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i6>
    %134:2 = fork [2] %133 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i6>
    %135 = trunci %134#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %136 = constant %131 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = 20 : i6} : <>, <i6>
    %137 = cmpi ult, %134#1, %136 {handshake.bb = 5 : ui32, handshake.name = "cmpi1"} : <i6>
    %138:8 = fork [8] %137 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_27, %falseResult_28 = cond_br %138#3, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_29, %falseResult_30 = cond_br %138#4, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_31, %falseResult_32 = cond_br %138#0, %135 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink2"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %138#5, %122 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %138#6, %121 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_37, %falseResult_38 = cond_br %138#2, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    %trueResult_39, %falseResult_40 = cond_br %138#1, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i5>
    sink %falseResult_40 {handshake.name = "sink3"} : <i5>
    %trueResult_41, %falseResult_42 = cond_br %138#7, %result_25 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %139 = merge %falseResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge14"} : <i32>
    %140 = merge %falseResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge15"} : <i32>
    %141 = merge %falseResult_30 {handshake.bb = 6 : ui32, handshake.name = "merge16"} : <i32>
    %142 = merge %falseResult_28 {handshake.bb = 6 : ui32, handshake.name = "merge17"} : <i32>
    %143 = merge %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge18"} : <i5>
    %144 = extui %143 {handshake.bb = 6 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %145 = constant %147 {handshake.bb = 6 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %result_43, %index_44 = control_merge [%falseResult_42]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_44 {handshake.name = "sink4"} : <i1>
    %146 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %147 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %148 = addi %144, %145 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i6>
    %149:2 = fork [2] %148 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i6>
    %150 = trunci %149#0 {handshake.bb = 6 : ui32, handshake.name = "trunci7"} : <i6> to <i5>
    %151 = constant %146 {handshake.bb = 6 : ui32, handshake.name = "constant8", value = 20 : i6} : <>, <i6>
    %152 = cmpi ult, %149#1, %151 {handshake.bb = 6 : ui32, handshake.name = "cmpi2"} : <i6>
    %153:6 = fork [6] %152 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_45, %falseResult_46 = cond_br %153#1, %142 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_47, %falseResult_48 = cond_br %153#2, %141 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_49, %falseResult_50 = cond_br %153#0, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i5>
    sink %falseResult_50 {handshake.name = "sink5"} : <i5>
    %trueResult_51, %falseResult_52 = cond_br %153#3, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_53, %falseResult_54 = cond_br %153#4, %139 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_55, %falseResult_56 = cond_br %153#5, %result_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %154 = merge %falseResult_54 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i32>
    %155 = merge %falseResult_52 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i32>
    %156 = merge %falseResult_48 {handshake.bb = 7 : ui32, handshake.name = "merge21"} : <i32>
    %157 = merge %falseResult_46 {handshake.bb = 7 : ui32, handshake.name = "merge22"} : <i32>
    %result_57, %index_58 = control_merge [%falseResult_56]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_58 {handshake.name = "sink6"} : <i1>
    %158:7 = fork [7] %result_57 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <>
    %159 = constant %158#6 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 4 : i32} : <>, <i32>
    %160 = constant %158#0 {handshake.bb = 7 : ui32, handshake.name = "constant9", value = 0 : i2} : <>, <i2>
    %addressResult_59, %dataResult_60 = store[%160] %155 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %161 = constant %158#1 {handshake.bb = 7 : ui32, handshake.name = "constant10", value = 1 : i2} : <>, <i2>
    %addressResult_61, %dataResult_62 = store[%161] %156 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %162 = constant %158#3 {handshake.bb = 7 : ui32, handshake.name = "constant29", value = -2 : i2} : <>, <i2>
    %addressResult_63, %dataResult_64 = store[%162] %154 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %163 = constant %158#2 {handshake.bb = 7 : ui32, handshake.name = "constant30", value = -1 : i2} : <>, <i2>
    %addressResult_65, %dataResult_66 = store[%163] %157 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i2>, <i32>, <i2>, <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

