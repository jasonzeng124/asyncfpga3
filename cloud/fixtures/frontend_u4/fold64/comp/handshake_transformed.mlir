module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %8 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %9 = cmpi ugt, %7#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i64>
    %14 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i8>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %16 = extui %15#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %17 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %18 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %19 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %20:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %25 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %26 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %27 = cmpi ult, %24, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %31 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %28#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %28#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %33 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i64>
    %34 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i8>
    %35 = extui %34 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %36 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i2>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = extui %37#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %39:3 = fork [3] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = subi %35, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %41 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %44 = br %33 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i64>
    %45 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %46 = br %45 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i57>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %48 = br %37#1 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i2>
    %49 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i9>
    %50 = br %39#2 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %51 = mux %60#2 [%43, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %60#3 [%44, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %53:5 = fork [5] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %54 = mux %60#4 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %56 = mux %60#1 [%48, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %57 = mux %60#0 [%49, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %59 = extsi %58#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_20, %index_21 = control_merge [%50, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %68:4 = fork [4] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %71:4 = fork [4] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %72 = shli %55#1, %71#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %73 = xori %53#4, %72 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %74 = addi %55#0, %73 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %76 = cmpi ult, %75#2, %53#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %77 = shrui %53#2, %68#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %78 = addi %75#1, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %79 = select %76[%78, %75#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %81 = shrui %53#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %82 = xori %53#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %83:5 = fork [5] %82 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %84 = shli %80#1, %71#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = xori %83#4, %84 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %86 = addi %80#0, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %88 = cmpi ult, %87#2, %83#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %89 = shrui %83#2, %68#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %90 = addi %87#1, %89 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %91 = select %88[%90, %87#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %93 = shrui %83#1, %65#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %94 = xori %83#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %95:5 = fork [5] %94 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %96 = shli %92#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %97 = xori %95#4, %96 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %98 = addi %92#0, %97 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %100 = cmpi ult, %99#2, %95#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %101 = shrui %95#2, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %102 = addi %99#1, %101 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %103 = select %100[%102, %99#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %105 = shrui %95#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %106 = xori %95#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %107:5 = fork [5] %106 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %108 = shli %104#1, %71#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %109 = xori %107#4, %108 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %110 = addi %104#0, %109 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %112 = cmpi ult, %111#2, %107#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %113 = shrui %107#2, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %114 = addi %111#1, %113 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %115 = select %112[%114, %111#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %116 = shrui %107#1, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %117 = xori %107#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %118 = addi %51, %62 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %120 = cmpi ne, %119#1, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %121:6 = fork [6] %120 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %121#5, %119#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %121#4, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %121#3, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %122:2 = fork [2] %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %trueResult_28, %falseResult_29 = cond_br %121#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_30, %falseResult_31 = cond_br %121#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_31 {handshake.name = "sink9"} : <i9>
    %trueResult_32, %falseResult_33 = cond_br %121#2, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %123 = mux %128#1 [%30, %122#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %124 = mux %128#2 [%trueResult_8, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %125 = mux %128#3 [%32, %122#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %126 = mux %128#0 [%trueResult_12, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %127:2 = fork [2] %126 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_34, %index_35 = control_merge [%trueResult_14, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %128:4 = fork [4] %index_35 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %129:3 = fork [3] %result_34 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %130 = constant %129#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %131 = cmpi ne, %127#1, %130 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %132:6 = fork [6] %131 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %132#1, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_37 {handshake.name = "sink10"} : <i64>
    %trueResult_38, %falseResult_39 = cond_br %132#2, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_39 {handshake.name = "sink11"} : <i64>
    %133 = constant %129#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_40, %falseResult_41 = cond_br %132#5, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_41 {handshake.name = "sink12"} : <i1>
    %134 = extui %trueResult_40 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_42, %falseResult_43 = cond_br %132#0, %127#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink13"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %132#3, %129#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %132#4, %123 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_46 {handshake.name = "sink14"} : <i64>
    %135 = mux %143#1 [%trueResult_36, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %136:5 = fork [5] %135 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %137 = mux %143#2 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %138:2 = fork [2] %137 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %139 = mux %143#3 [%134, %trueResult_54] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %143#0 [%trueResult_42, %trueResult_56] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %141:2 = fork [2] %140 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %142 = extui %141#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_58]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %143:4 = fork [4] %index_49 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %145 = constant %144 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %146 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %147 = constant %146 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %149 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %152 = shli %138#1, %151 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %153 = xori %136#4, %152 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %154 = addi %138#0, %153 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %155:3 = fork [3] %154 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %156 = cmpi ult, %155#2, %136#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %157 = shrui %136#2, %149 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %158 = addi %155#1, %157 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %159 = select %156[%158, %155#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %160 = shrui %136#1, %147 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %161 = xori %136#0, %160 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %162 = addi %139, %145 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %164 = cmpi ne, %163#1, %142 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %165:5 = fork [5] %164 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %165#4, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_51 {handshake.name = "sink15"} : <i64>
    %trueResult_52, %falseResult_53 = cond_br %165#3, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_54, %falseResult_55 = cond_br %165#2, %163#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink16"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %165#0, %141#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink17"} : <i2>
    %trueResult_58, %falseResult_59 = cond_br %165#1, %result_48 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %166 = mux %index_61 [%12, %falseResult_47, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %167:2 = fork [2] %166 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_45, %falseResult_59]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink18"} : <>
    %168 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %169 = constant %168 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %170 = shrui %167#1, %169 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %171 = xori %167#0, %170 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %172 = trunci %171 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %172, %0#1 : <i32>, <>
  }
}

