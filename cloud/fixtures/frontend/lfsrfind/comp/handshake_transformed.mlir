module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = trunci %arg0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i16>
    %2 = constant %6#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i16} : <>, <i16>
    %3 = trunci %arg1 {handshake.bb = 0 : ui32, handshake.name = "trunci1"} : <i32> to <i16>
    %4 = constant %6#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i16} : <>, <i16>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <>
    %7 = andi %1, %2 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i16>
    %8 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i16>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = br %9 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %12 = br %7 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i16>
    %13 = extui %12 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i16> to <i32>
    %14 = br %8 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i16>
    %15 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %16 = mux %22#1 [%11, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %17 = mux %22#2 [%13, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %19 = mux %22#0 [%14, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%15, %trueResult_26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %18#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %24#1, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %25 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %26 = merge %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i16>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %29 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i8>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %32 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %33 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %35 = trunci %34#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %36 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %result_6, %index_7 = control_merge [%falseResult_1]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink2"} : <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39:3 = fork [3] %38 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = constant %39#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = shrui %34#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = andi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %46 = cmpi eq, %44, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %48 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %49 = select %46[%47, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %51 = xori %43, %50 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %54 = cmpi eq, %52#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %55#2, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_9 {handshake.name = "sink3"} : <i9>
    %trueResult_10, %falseResult_11 = cond_br %55#4, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %55#0, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_12 {handshake.name = "sink4"} : <i16>
    %trueResult_14, %falseResult_15 = cond_br %55#1, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_14 {handshake.name = "sink5"} : <i8>
    %trueResult_16, %falseResult_17 = cond_br %55#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %56 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i16>
    %57 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i8>
    %58 = extui %57 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %59 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %60 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %63 = constant %68#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %result_18, %index_19 = control_merge [%falseResult_11]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %64:3 = fork [3] %result_18 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %69 = constant %68#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %72 = shrui %61#1, %69 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %73 = andi %62, %63 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %74 = constant %71#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %75 = cmpi eq, %73, %74 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %76 = constant %71#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %77 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %78 = select %75[%76, %77] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %79 = extui %78 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %80 = xori %72, %79 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %81 = addi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %83 = trunci %82#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %84 = constant %64#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %85 = cmpi ult, %82#1, %84 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %86#0, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_21 {handshake.name = "sink8"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %86#2, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink9"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %86#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_25 {handshake.name = "sink10"} : <i16>
    %trueResult_26, %falseResult_27 = cond_br %86#3, %64#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %87 = constant %64#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %trueResult_28, %falseResult_29 = cond_br %86#4, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_28 {handshake.name = "sink11"} : <i9>
    %88 = mux %index_31 [%25, %trueResult_8, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %89 = extui %88 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_30, %index_31 = control_merge [%trueResult_0, %trueResult_10, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_30 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %89, %0#1 : <i32>, <>
  }
}

