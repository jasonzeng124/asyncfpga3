module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["a_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%3, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %result_10 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %3 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant1", value = 2 : i32} : <>, <i32>
    %4 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%1, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 100 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 456784 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 123456 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 16 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 15 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 14 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 13 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = 9 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = 6 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = 18 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant30", value = 17 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source13"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant31", value = 11 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source14"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source15"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %38 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%39] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %40 = addi %5, %4 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %41 = addi %40, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %42 = muli %41, %4 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %43 = muli %42, %13 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %44 = shli %dataResult, %27 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %45 = shli %dataResult, %25 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %46 = shli %dataResult, %23 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %47 = addi %45, %46 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %48 = addi %44, %47 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %49 = shli %dataResult, %21 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %50 = shli %dataResult, %19 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %51 = shli %dataResult, %17 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %52 = addi %50, %51 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %53 = addi %49, %52 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %54 = addi %48, %53 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %55 = muli %54, %4 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %56 = addi %43, %55 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %57 = shli %dataResult, %9 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %58 = shli %dataResult, %37 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %59 = addi %57, %58 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %60 = shli %dataResult, %35 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %61 = shli %dataResult, %33 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %62 = addi %60, %61 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %63 = addi %59, %62 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %64 = shli %dataResult, %21 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %65 = shli %dataResult, %19 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %66 = addi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %67 = shli %dataResult, %31 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %68 = shli %dataResult, %29 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %69 = addi %67, %68 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %70 = addi %66, %69 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %71 = addi %63, %70 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %72 = muli %71, %41 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %73 = addi %56, %72 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %74 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %75 = trunci %74 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_0, %dataResult_1 = store[%75] %73 {handshake.bb = 1 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %76 = addi %4, %11 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %77 = extui %76 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %78 = trunci %77 {handshake.bb = 1 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_2, %dataResult_3 = load[%78] %outputs#1 {handshake.bb = 1 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %79 = addi %41, %76 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %80 = addi %79, %15 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %81 = muli %80, %76 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %82 = muli %81, %13 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %83 = shli %dataResult_3, %27 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i32>
    %84 = shli %dataResult_3, %25 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i32>
    %85 = shli %dataResult_3, %23 {handshake.bb = 1 : ui32, handshake.name = "shli16"} : <i32>
    %86 = addi %84, %85 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %87 = addi %83, %86 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %88 = shli %dataResult_3, %21 {handshake.bb = 1 : ui32, handshake.name = "shli17"} : <i32>
    %89 = shli %dataResult_3, %19 {handshake.bb = 1 : ui32, handshake.name = "shli18"} : <i32>
    %90 = shli %dataResult_3, %17 {handshake.bb = 1 : ui32, handshake.name = "shli19"} : <i32>
    %91 = addi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "addi24"} : <i32>
    %92 = addi %88, %91 {handshake.bb = 1 : ui32, handshake.name = "addi25"} : <i32>
    %93 = addi %87, %92 {handshake.bb = 1 : ui32, handshake.name = "addi26"} : <i32>
    %94 = muli %93, %76 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %95 = addi %82, %94 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %96 = shli %dataResult_3, %9 {handshake.bb = 1 : ui32, handshake.name = "shli20"} : <i32>
    %97 = shli %dataResult_3, %37 {handshake.bb = 1 : ui32, handshake.name = "shli21"} : <i32>
    %98 = addi %96, %97 {handshake.bb = 1 : ui32, handshake.name = "addi27"} : <i32>
    %99 = shli %dataResult_3, %35 {handshake.bb = 1 : ui32, handshake.name = "shli22"} : <i32>
    %100 = shli %dataResult_3, %33 {handshake.bb = 1 : ui32, handshake.name = "shli23"} : <i32>
    %101 = addi %99, %100 {handshake.bb = 1 : ui32, handshake.name = "addi28"} : <i32>
    %102 = addi %98, %101 {handshake.bb = 1 : ui32, handshake.name = "addi29"} : <i32>
    %103 = shli %dataResult_3, %21 {handshake.bb = 1 : ui32, handshake.name = "shli24"} : <i32>
    %104 = shli %dataResult_3, %19 {handshake.bb = 1 : ui32, handshake.name = "shli25"} : <i32>
    %105 = addi %103, %104 {handshake.bb = 1 : ui32, handshake.name = "addi30"} : <i32>
    %106 = shli %dataResult_3, %31 {handshake.bb = 1 : ui32, handshake.name = "shli26"} : <i32>
    %107 = shli %dataResult_3, %29 {handshake.bb = 1 : ui32, handshake.name = "shli27"} : <i32>
    %108 = addi %106, %107 {handshake.bb = 1 : ui32, handshake.name = "addi31"} : <i32>
    %109 = addi %105, %108 {handshake.bb = 1 : ui32, handshake.name = "addi32"} : <i32>
    %110 = addi %102, %109 {handshake.bb = 1 : ui32, handshake.name = "addi33"} : <i32>
    %111 = muli %110, %80 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %112 = addi %95, %111 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %113 = extui %76 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %114 = trunci %113 {handshake.bb = 1 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_4, %dataResult_5 = store[%114] %112 {handshake.bb = 1 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %115 = addi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %116 = cmpi ult, %115, %7 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %116, %115 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %116, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %116, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %arg2 : <>, <>
  }
}

