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
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i64>
    %14 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i8>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %16 = extui %15#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %17 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %18 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %19 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %20:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %25 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %26 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %27 = cmpi ult, %24, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %31 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %28#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#5, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %28#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %28#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %33 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i64>
    %34 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i8>
    %35 = extui %34 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %36 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %38 = extui %37#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i9>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %39:3 = fork [3] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = subi %35, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %41 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %44 = br %33 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i64>
    %45 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant26", value = -62129658859368977 : i57} : <>, <i57>
    %46 = br %45 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i57>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %48 = br %37#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %49 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i9>
    %50 = br %39#2 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %51 = mux %60#2 [%43, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %60#3 [%44, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %53:5 = fork [5] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %54 = mux %60#4 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %56 = mux %60#1 [%48, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %57 = mux %60#0 [%49, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %59 = extsi %58#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_20, %index_21 = control_merge [%50, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 11 : i64} : <>, <i64>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 7 : i64} : <>, <i64>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %72 = shli %55#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %73 = xori %53#4, %72 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %74 = addi %55#0, %73 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %76 = cmpi ult, %75#2, %53#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %77 = shrui %53#2, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %78 = addi %75#1, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %79 = select %76[%78, %75#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %81 = shrui %53#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %82 = xori %53#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %83:5 = fork [5] %82 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %84 = shli %80#1, %71#0 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = xori %83#4, %84 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %86 = addi %80#0, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %88 = cmpi ult, %87#2, %83#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %89 = shrui %83#2, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %90 = addi %87#1, %89 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %91 = select %88[%90, %87#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %92 = shrui %83#1, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %93 = xori %83#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %94 = addi %51, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %96 = cmpi ne, %95#1, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %97:6 = fork [6] %96 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %97#5, %95#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %97#4, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %97#3, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %98:2 = fork [2] %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %trueResult_28, %falseResult_29 = cond_br %97#1, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %97#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_31 {handshake.name = "sink9"} : <i9>
    %trueResult_32, %falseResult_33 = cond_br %97#2, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %99 = mux %103#1 [%30, %98#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %100 = mux %103#2 [%trueResult_8, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %101 = mux %103#3 [%32, %98#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %102 = mux %103#0 [%trueResult_12, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_34, %index_35 = control_merge [%trueResult_14, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %103:4 = fork [4] %index_35 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %104 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %105 = constant %104 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %106 = cmpi ne, %102, %105 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %107:4 = fork [4] %106 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %107#0, %100 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_37 {handshake.name = "sink10"} : <i64>
    %trueResult_38, %falseResult_39 = cond_br %107#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_39 {handshake.name = "sink11"} : <i64>
    %trueResult_40, %falseResult_41 = cond_br %107#2, %result_34 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %107#3, %99 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink12"} : <i64>
    %108 = merge %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i64>
    %109:3 = fork [3] %108 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %110 = merge %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i64>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink13"} : <i1>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 3 : i64} : <>, <i64>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 7 : i64} : <>, <i64>
    %116 = shli %111#1, %115 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %117 = xori %109#2, %116 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %118 = addi %111#0, %117 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i64>
    %119:3 = fork [3] %118 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %120 = cmpi ult, %119#2, %109#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %121 = shrui %109#0, %113 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %122 = addi %119#1, %121 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %123 = select %120[%122, %119#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %124 = br %123 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <i64>
    %125 = br %result_44 {handshake.bb = 5 : ui32, handshake.name = "br9"} : <>
    %126 = mux %index_47 [%12, %falseResult_43, %124] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_41, %125]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink14"} : <>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 32 : i64} : <>, <i64>
    %130 = shrui %127#1, %129 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %131 = xori %127#0, %130 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %132 = trunci %131 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %132, %0#1 : <i32>, <>
  }
}

