module {
  handshake.func @test_flatten_array(%arg0: memref<512xi32>, %arg1: memref<512xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["input", "output", "input_start", "output_start", "start"], resNames = ["input_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<512xi32>] %arg3 (%64, %addressResult_5, %dataResult_6, %addressResult_9, %dataResult_10) %135#1 {connectedBlocks = [3 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i9>, !handshake.channel<i32>, !handshake.channel<i9>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg0 : memref<512xi32>] %arg2 (%addressResult, %addressResult_7) %135#0 {connectedBlocks = [3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%3, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%4, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i1>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %11 = br %6#2 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %12 = br %6#0 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %13 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %14 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %15 = mux %20#2 [%10, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:3 = fork [3] %15 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %17 = mux %20#3 [%11, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %20#0 [%12, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %20#1 [%13, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_1, %index_2 = control_merge [%14, %trueResult_35]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index_2 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %21:2 = fork [2] %result_1 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %22 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %23 = constant %22 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %24 = subi %23, %16#2 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %26 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i1>
    %27 = extui %26 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i1> to <i4>
    %28 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %29 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %30 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %31 = br %16#1 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %32 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i32>
    %33 = br %16#0 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i32>
    %34 = br %21#1 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <>
    %35 = mux %62#2 [%27, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i4>, <i4>] to <i4>
    %36:5 = fork [5] %35 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i4>
    %37 = extui %36#0 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i4> to <i9>
    %38 = extui %36#1 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i4> to <i5>
    %39 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i5} : <>, <i5>
    %40 = extui %36#2 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i4> to <i5>
    %41 = extui %36#3 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i4> to <i5>
    %42 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i5} : <>, <i5>
    %43 = extui %36#4 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i4> to <i5>
    %44 = mux %62#5 [%28, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %62#0 [%29, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %47 = extui %46#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %49 = mux %62#1 [%30, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %51 = extui %50#1 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i32> to <i64>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %53 = mux %62#6 [%31, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %62#3 [%32, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %56 = extsi %55#1 {handshake.bb = 3 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %58 = mux %62#4 [%33, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %60 = extui %59#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %result_3, %index_4 = control_merge [%34, %trueResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:7 = fork [7] %index_4 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %63:2 = fork [2] %result_3 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %64 = constant %63#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i64} : <>, <i64>
    %71:4 = fork [4] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i64} : <>, <i64>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %76 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 15 : i5} : <>, <i5>
    %77 = subi %76, %43 {handshake.bb = 3 : ui32, handshake.name = "subi1"} : <i5>
    %78 = extsi %77 {handshake.bb = 3 : ui32, handshake.name = "extsi4"} : <i5> to <i9>
    %79 = shli %48#0, %71#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %81 = shli %57#0, %74#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %83 = addi %82, %78 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i9>
    %84 = addi %80, %83 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %addressResult, %dataResult = load[%84] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i9>, <i32>, <i9>, <i32>
    %85 = shli %52#0, %71#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i9>
    %87 = shli %61#0, %74#2 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %89 = addi %88, %37 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i9>
    %90 = addi %86, %89 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i9>
    %addressResult_5, %dataResult_6 = store[%90] %dataResult {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i9>, <i32>, <i9>, <i32>
    %91 = addi %41, %42 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i5>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i5> to <i9>
    %93 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 14 : i5} : <>, <i5>
    %94 = subi %93, %40 {handshake.bb = 3 : ui32, handshake.name = "subi2"} : <i5>
    %95 = extsi %94 {handshake.bb = 3 : ui32, handshake.name = "extsi5"} : <i5> to <i9>
    %96 = shli %48#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %98 = shli %57#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %99 = trunci %98 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i9>
    %100 = addi %99, %95 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i9>
    %101 = addi %97, %100 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i9>
    %addressResult_7, %dataResult_8 = load[%101] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i9>, <i32>, <i9>, <i32>
    %102 = shli %52#1, %71#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %103 = trunci %102 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i9>
    %104 = shli %61#1, %74#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %105 = trunci %104 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i9>
    %106 = addi %105, %92 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i9>
    %107 = addi %103, %106 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i9>
    %addressResult_9, %dataResult_10 = store[%107] %dataResult_8 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i9>, <i32>, <i9>, <i32>
    %108 = addi %38, %39 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i5>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i5>
    %110 = trunci %109#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i5> to <i4>
    %111 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -16 : i5} : <>, <i5>
    %112 = cmpi ult, %109#1, %111 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i5>
    %113:8 = fork [8] %112 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %113#0, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i4>
    sink %falseResult {handshake.name = "sink0"} : <i4>
    %trueResult_11, %falseResult_12 = cond_br %113#3, %44 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_13, %falseResult_14 = cond_br %113#1, %46#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %113#2, %50#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %113#4, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %113#7, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_20 {handshake.name = "sink1"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %113#6, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_22 {handshake.name = "sink2"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %113#5, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %114 = merge %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %115 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %116 = merge %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %117 = merge %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %result_25, %index_26 = control_merge [%falseResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_26 {handshake.name = "sink3"} : <i1>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %122 = addi %117, %121 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %124 = cmpi ne, %123#1, %119 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %125:5 = fork [5] %124 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_27, %falseResult_28 = cond_br %125#4, %123#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_28 {handshake.name = "sink4"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %125#3, %114 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_31, %falseResult_32 = cond_br %125#0, %115 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_32 {handshake.name = "sink5"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %125#1, %116 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink6"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %125#2, %result_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %126 = merge %falseResult_30 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %result_37, %index_38 = control_merge [%falseResult_36]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_38 {handshake.name = "sink7"} : <i1>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %128 = constant %127 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 4 : i32} : <>, <i32>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %130 = constant %129 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %131 = addi %126, %130 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %133 = cmpi ne, %132#1, %128 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %134#1, %132#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink8"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %134#0, %result_37 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %result_43, %index_44 = control_merge [%falseResult_42]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_44 {handshake.name = "sink9"} : <i1>
    %135:2 = fork [2] %result_43 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

