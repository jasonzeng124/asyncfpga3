module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %6 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %25 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %26 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -2 : i32} : <>, <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = addi %36#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %38 = shrui %37, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = shli %38, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %40 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %41 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %44 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i1>
    %urcmpi20s = source {handshake.bb = 2 : ui32, handshake.name = "sourceurcmpi20"} : <>
    %urcmpi20c = constant %urcmpi20s {handshake.bb = 2 : ui32, handshake.name = "constanturcmpi20", value = -2 : i32} : <>, <i32>
    %urcmpi20d = addi %36#0, %urcmpi20c {handshake.bb = 2 : ui32, handshake.name = "addiurcmpi20"} : <i32>
    %45 = br %urcmpi20d {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %46 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %47 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <>
    %48 = mux %56#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %56#2 [%43, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = mux %56#0 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %53 = mux %56#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %56#4 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %64 = shli %49#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %65 = xori %49#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %66 = addi %65, %51#2 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %68 = addi %51#1, %63 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69 = shli %67#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %70 = xori %67#0, %69 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %71 = addi %70, %68 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %urcmpi2f:2 = fork [2] %51#0 {handshake.bb = 3 : ui32, handshake.name = "forkurcmpi2f"} : <i32>
    %72 = addi %urcmpi2f#0, %58 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %74 = cmpi ne, %urcmpi2f#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %75:6 = fork [6] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %75#5, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %75#4, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %75#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %75#3, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink6"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %75#2, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %75#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %76 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %77 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i1>
    %78 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %80 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i32} : <>, <i32>
    %81 = addi %78, %80 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %82 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %84 = br %81 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %85 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i1>
    %86 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %87 = mux %92#1 [%23#0, %83#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = mux %92#2 [%trueResult_6, %83#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %89:2 = fork [2] %88 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %90 = mux %92#3 [%23#1, %84] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %92#0 [%trueResult_8, %85] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_10, %86]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %92:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %93 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %94 = constant %93 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 7 : i32} : <>, <i32>
    %95 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %96 = constant %95 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %97 = cmpi ne, %91, %96 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %98 = shli %89#1, %94 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %99 = xori %89#0, %98 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %100 = addi %99, %90 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %101 = select %97[%100, %87] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %102 = br %101 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i32>
    %103 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <>
    %104 = mux %index_35 [%falseResult, %102] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %105:2 = fork [2] %104 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i32>
    %106 = trunci %105#0 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %107 = constant %108 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = -1 : i8} : <>, <i8>
    %result_34, %index_35 = control_merge [%falseResult_3, %103]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %108 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %109 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %110 = andi %106, %107 {handshake.bb = 6 : ui32, handshake.name = "andi1"} : <i8>
    %111:2 = fork [2] %110 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i8>
    %112 = constant %109 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 0 : i8} : <>, <i8>
    %113 = cmpi ugt, %111#1, %112 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %114:3 = fork [3] %113 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %114#1, %105#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %114#0, %111#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i8>
    sink %falseResult_39 {handshake.name = "sink8"} : <i8>
    %trueResult_40, %falseResult_41 = cond_br %114#2, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %115 = merge %trueResult_36 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %116 = merge %trueResult_38 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i8>
    %117:3 = fork [3] %116 {handshake.bb = 7 : ui32, handshake.name = "fork26"} : <i8>
    %118 = extui %117#2 {handshake.bb = 7 : ui32, handshake.name = "extui3"} : <i8> to <i10>
    %119 = constant %125 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = -1 : i10} : <>, <i10>
    %120 = trunci %117#0 {handshake.bb = 7 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %121 = constant %124#1 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%trueResult_40]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink9"} : <i1>
    %122:2 = fork [2] %result_42 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <>
    %123 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %124:2 = fork [2] %123 {handshake.bb = 7 : ui32, handshake.name = "fork28"} : <>
    %125 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %126 = addi %118, %119 {handshake.bb = 7 : ui32, handshake.name = "addi8"} : <i10>
    %127 = andi %120, %121 {handshake.bb = 7 : ui32, handshake.name = "andi2"} : <i1>
    %128 = constant %124#0 {handshake.bb = 7 : ui32, handshake.name = "constant33", value = 1 : i10} : <>, <i10>
    %129 = cmpi ult, %126, %128 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i10>
    %130:5 = fork [5] %129 {handshake.bb = 7 : ui32, handshake.name = "fork29"} : <i1>
    %131 = constant %122#0 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_44, %falseResult_45 = cond_br %130#3, %131 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_45 {handshake.name = "sink10"} : <i1>
    %132 = extui %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_46, %falseResult_47 = cond_br %130#1, %115 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %130#4, %127 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i1>
    %trueResult_50, %falseResult_51 = cond_br %130#2, %122#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %130#0, %117#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i8>
    sink %trueResult_52 {handshake.name = "sink11"} : <i8>
    %133 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %134 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge11"} : <i8>
    %135 = extui %134 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %136 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge12"} : <i1>
    %137:2 = fork [2] %136 {handshake.bb = 8 : ui32, handshake.name = "fork30"} : <i1>
    %138 = extui %137#0 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i9>
    %result_54, %index_55 = control_merge [%falseResult_51]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_55 {handshake.name = "sink12"} : <i1>
    %139:2 = fork [2] %result_54 {handshake.bb = 8 : ui32, handshake.name = "fork31"} : <>
    %140 = subi %135, %138 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i9>
    %141 = constant %139#0 {handshake.bb = 8 : ui32, handshake.name = "constant35", value = false} : <>, <i1>
    %142 = br %141 {handshake.bb = 8 : ui32, handshake.name = "br17"} : <i1>
    %143 = extui %142 {handshake.bb = 8 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %144 = br %133 {handshake.bb = 8 : ui32, handshake.name = "br18"} : <i32>
    %145 = br %137#1 {handshake.bb = 8 : ui32, handshake.name = "br19"} : <i1>
    %146 = br %140 {handshake.bb = 8 : ui32, handshake.name = "br20"} : <i9>
    %147 = br %139#1 {handshake.bb = 8 : ui32, handshake.name = "br21"} : <>
    %148 = mux %155#2 [%143, %trueResult_58] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %155#3 [%144, %trueResult_60] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %150:2 = fork [2] %149 {handshake.bb = 9 : ui32, handshake.name = "fork32"} : <i32>
    %151 = mux %155#1 [%145, %trueResult_62] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i1>, <i1>] to <i1>
    %152 = mux %155#0 [%146, %trueResult_64] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i9>, <i9>] to <i9>
    %153:2 = fork [2] %152 {handshake.bb = 9 : ui32, handshake.name = "fork33"} : <i9>
    %154 = extsi %153#1 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_56, %index_57 = control_merge [%147, %trueResult_66]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %155:4 = fork [4] %index_57 {handshake.bb = 9 : ui32, handshake.name = "fork34"} : <i1>
    %156 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %157 = constant %156 {handshake.bb = 9 : ui32, handshake.name = "constant27", value = 40503 : i32} : <>, <i32>
    %158:2 = fork [2] %157 {handshake.bb = 9 : ui32, handshake.name = "fork35"} : <i32>
    %159 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %160 = constant %159 {handshake.bb = 9 : ui32, handshake.name = "constant28", value = 3 : i32} : <>, <i32>
    %161:2 = fork [2] %160 {handshake.bb = 9 : ui32, handshake.name = "fork36"} : <i32>
    %162 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %163 = constant %162 {handshake.bb = 9 : ui32, handshake.name = "constant29", value = 2 : i32} : <>, <i32>
    %164 = shrui %150#1, %161#1 {handshake.bb = 9 : ui32, handshake.name = "shrui1"} : <i32>
    %165 = xori %150#0, %164 {handshake.bb = 9 : ui32, handshake.name = "xori3"} : <i32>
    %166 = addi %165, %158#1 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 9 : ui32, handshake.name = "fork37"} : <i32>
    %168 = shrui %167#1, %161#0 {handshake.bb = 9 : ui32, handshake.name = "shrui2"} : <i32>
    %169 = xori %167#0, %168 {handshake.bb = 9 : ui32, handshake.name = "xori4"} : <i32>
    %170 = addi %169, %158#0 {handshake.bb = 9 : ui32, handshake.name = "addi10"} : <i32>
    %171 = addi %148, %163 {handshake.bb = 9 : ui32, handshake.name = "addi11"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %173 = cmpi ne, %172#1, %154 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %174:5 = fork [5] %173 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %174#4, %172#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_59 {handshake.name = "sink13"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %174#3, %170 {handshake.bb = 9 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %175:2 = fork [2] %falseResult_61 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %174#1, %151 {handshake.bb = 9 : ui32, handshake.name = "cond_br30"} : <i1>, <i1>
    %trueResult_64, %falseResult_65 = cond_br %174#0, %153#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i9>
    sink %falseResult_65 {handshake.name = "sink14"} : <i9>
    %trueResult_66, %falseResult_67 = cond_br %174#2, %result_56 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %176 = mux %180#1 [%132, %175#1] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %180#2 [%trueResult_46, %175#0] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %178:2 = fork [2] %177 {handshake.bb = 10 : ui32, handshake.name = "fork41"} : <i32>
    %179 = mux %180#0 [%trueResult_48, %falseResult_63] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i1>, <i1>] to <i1>
    %result_68, %index_69 = control_merge [%trueResult_50, %falseResult_67]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %180:3 = fork [3] %index_69 {handshake.bb = 10 : ui32, handshake.name = "fork42"} : <i1>
    %181 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %182 = constant %181 {handshake.bb = 10 : ui32, handshake.name = "constant30", value = 40503 : i32} : <>, <i32>
    %183 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %184 = constant %183 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 3 : i32} : <>, <i32>
    %185 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %186 = constant %185 {handshake.bb = 10 : ui32, handshake.name = "constant36", value = false} : <>, <i1>
    %187 = cmpi ne, %179, %186 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i1>
    %188 = shrui %178#1, %184 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %189 = xori %178#0, %188 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %190 = addi %189, %182 {handshake.bb = 10 : ui32, handshake.name = "addi12"} : <i32>
    %191 = select %187[%190, %176] {handshake.bb = 10 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %192 = br %191 {handshake.bb = 10 : ui32, handshake.name = "br22"} : <i32>
    %193 = br %result_68 {handshake.bb = 10 : ui32, handshake.name = "br23"} : <>
    %194 = mux %index_71 [%falseResult_37, %192] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%falseResult_41, %193]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    sink %result_70 {handshake.name = "sink15"} : <>
    end {handshake.bb = 11 : ui32, handshake.name = "end0"} %194, %0#0 : <i32>, <>
  }
}

