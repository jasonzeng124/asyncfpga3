module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%40, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %result_26 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %6 = mux %9#0 [%3, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %9#1 [%4, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %12 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %14 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %15 = br %7#2 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %16 = br %7#0 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %17 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %18 = br %10#1 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <>
    %19 = mux %38#0 [%13, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %20:4 = fork [4] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %21 = extui %20#0 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %22 = extui %20#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %23 = extui %20#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %24 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %25 = extui %20#3 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %26 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %27 = mux %38#3 [%14, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %28:3 = fork [3] %27 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %29 = mux %38#4 [%15, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %38#1 [%16, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %33:8 = fork [8] %32 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %34 = mux %38#2 [%17, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %37:8 = fork [8] %36 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%18, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %38:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %39:2 = fork [2] %result_0 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %40 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %49:4 = fork [4] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %56 = shli %33#0, %55#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %57 = trunci %56 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %58 = shli %33#1, %52#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %60 = addi %57, %59 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %61 = shli %33#2, %49#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %62 = trunci %61 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %63 = shli %33#3, %46#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %65 = addi %62, %64 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %66 = addi %60, %65 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %67 = addi %66, %21 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%67] %outputs#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %68 = subi %28#2, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %69 = shli %37#0, %55#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %70 = trunci %69 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %71 = shli %37#1, %52#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %72 = trunci %71 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %74 = shli %37#2, %49#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %75 = trunci %74 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %76 = shli %37#3, %46#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %80 = addi %79, %22 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%80] %68 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %81 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %83 = extui %82#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %84 = extui %82#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %85 = shli %33#4, %55#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %87 = shli %33#5, %52#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %90 = shli %33#6, %49#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %92 = shli %33#7, %46#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %95 = addi %89, %94 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %96 = addi %95, %83 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%96] %outputs#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %97 = subi %28#1, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %98 = shli %37#4, %55#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %100 = shli %37#5, %52#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %103 = shli %37#6, %49#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %105 = shli %37#7, %46#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %108 = addi %102, %107 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %109 = addi %108, %84 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_6, %dataResult_7 = store[%109] %97 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %110 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %111:2 = fork [2] %110 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %112 = trunci %111#0 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %113 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %114 = cmpi ult, %111#1, %113 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %115:6 = fork [6] %114 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %115#0, %112 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_8, %falseResult_9 = cond_br %115#1, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %115#2, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %115#5, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %115#4, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %115#3, %39#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %116 = merge %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %117 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink3"} : <i1>
    %118 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %119 = constant %118 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %120 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %121 = constant %120 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %122 = addi %117, %121 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %124 = cmpi ne, %123#1, %119 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %125#2, %123#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink4"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %125#1, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink5"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %125#0, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %result_26, %index_27 = control_merge [%falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink6"} : <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

