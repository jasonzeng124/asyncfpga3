module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%15, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %result_26 {connectedBlocks = [2 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %3 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %4 = mux %index [%1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %7 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %8 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %9 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %10 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %11 = br %4 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %12 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i64>
    %13 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i64>
    %14 = br %result {handshake.bb = 1 : ui32, handshake.name = "br10"} : <>
    %15 = constant %result_0 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = 2 : i32} : <>, <i32>
    %16 = mux %index_1 [%9, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_1 [%10, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_1 [%11, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %index_1 [%12, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = mux %index_1 [%13, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %result_0, %index_1 = control_merge [%14, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 30 : i32} : <>, <i32>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %35 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %36 = shli %19, %34 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %37 = shli %19, %32 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %38 = addi %36, %37 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i64>
    %39 = shli %19, %30 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %40 = shli %19, %28 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %41 = addi %39, %40 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i64>
    %42 = addi %38, %41 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i64>
    %43 = addi %42, %35 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i64>
    %44 = trunci %43 {handshake.bb = 2 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%44] %outputs#0 {handshake.bb = 2 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %45 = subi %17, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %46 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %47 = shli %20, %34 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %48 = shli %20, %32 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %49 = addi %47, %48 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i64>
    %50 = shli %20, %30 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %51 = shli %20, %28 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %52 = addi %50, %51 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i64>
    %53 = addi %49, %52 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i64>
    %54 = addi %53, %46 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %55 = trunci %54 {handshake.bb = 2 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_2, %dataResult_3 = store[%55] %45 {handshake.bb = 2 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %56 = addi %16, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %58 = shli %19, %34 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %59 = shli %19, %32 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %60 = addi %58, %59 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i64>
    %61 = shli %19, %30 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %62 = shli %19, %28 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %63 = addi %61, %62 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i64>
    %64 = addi %60, %63 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i64>
    %65 = addi %64, %57 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %66 = trunci %65 {handshake.bb = 2 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_4, %dataResult_5 = load[%66] %outputs#1 {handshake.bb = 2 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %67 = subi %17, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %68 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %69 = shli %20, %34 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %70 = shli %20, %32 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %71 = addi %69, %70 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i64>
    %72 = shli %20, %30 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %73 = shli %20, %28 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %74 = addi %72, %73 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i64>
    %75 = addi %71, %74 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i64>
    %76 = addi %75, %68 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_6, %dataResult_7 = store[%77] %67 {handshake.bb = 2 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %78 = addi %16, %24 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %79 = cmpi ult, %78, %22 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %79, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %79, %17 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %79, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %79, %19 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %79, %20 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %79, %result_0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %80 = merge %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %81 = merge %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_17]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %86 = addi %81, %85 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %87 = cmpi ne, %86, %83 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %87, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %87, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %87, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %result_26, %index_27 = control_merge [%falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %arg3 : <>, <>
  }
}

