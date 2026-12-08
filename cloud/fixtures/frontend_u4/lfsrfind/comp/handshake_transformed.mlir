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
    %16 = mux %22#1 [%11, %trueResult_44] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %17 = mux %22#2 [%13, %trueResult_46] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %19 = mux %22#0 [%14, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%15, %trueResult_50]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %18#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %24#1, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %25 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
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
    %36 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %result_6, %index_7 = control_merge [%falseResult_1]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink2"} : <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39:3 = fork [3] %38 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = constant %39#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = shrui %34#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = andi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %46 = cmpi eq, %44, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %48 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %49 = select %46[%47, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %51 = xori %43, %50 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %54 = cmpi eq, %52#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %55#2, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_9 {handshake.name = "sink3"} : <i9>
    %trueResult_10, %falseResult_11 = cond_br %55#4, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %55#0, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_12 {handshake.name = "sink4"} : <i16>
    %trueResult_14, %falseResult_15 = cond_br %55#1, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_14 {handshake.name = "sink5"} : <i8>
    %trueResult_16, %falseResult_17 = cond_br %55#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %56 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i16>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %58 = extui %57#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %59 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i8>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %61 = extui %60#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %62 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %63 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %66 = constant %70#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %result_18, %index_19 = control_merge [%falseResult_11]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %71 = constant %70#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %74 = shrui %64#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %75 = andi %65, %66 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %76 = constant %73#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %77 = cmpi eq, %75, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %78 = constant %73#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %79 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %80 = select %77[%78, %79] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %81 = extui %80 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %82 = xori %74, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %84 = addi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %85 = cmpi eq, %83#1, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %86#2, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_21 {handshake.name = "sink8"} : <i9>
    %trueResult_22, %falseResult_23 = cond_br %86#4, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %86#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_24 {handshake.name = "sink9"} : <i16>
    %trueResult_26, %falseResult_27 = cond_br %86#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_26 {handshake.name = "sink10"} : <i8>
    %trueResult_28, %falseResult_29 = cond_br %86#3, %83#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink11"} : <i32>
    %87 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i16>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %89 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %90 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i8>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %92 = extui %91#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %93 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %94 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %97 = constant %101#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %result_30, %index_31 = control_merge [%falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink12"} : <i1>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %102 = constant %101#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %105 = shrui %95#1, %102 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %106 = andi %96, %97 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %107 = constant %104#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %108 = cmpi eq, %106, %107 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %109 = constant %104#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %110 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %111 = select %108[%109, %110] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %112 = extui %111 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %113 = xori %105, %112 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %115 = addi %92, %93 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %116 = cmpi eq, %114#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %117:5 = fork [5] %116 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %117#2, %115 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_33 {handshake.name = "sink13"} : <i9>
    %trueResult_34, %falseResult_35 = cond_br %117#4, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %117#0, %88#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_36 {handshake.name = "sink14"} : <i16>
    %trueResult_38, %falseResult_39 = cond_br %117#1, %91#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_38 {handshake.name = "sink15"} : <i8>
    %trueResult_40, %falseResult_41 = cond_br %117#3, %114#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_40 {handshake.name = "sink16"} : <i32>
    %118 = merge %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i16>
    %119 = merge %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i8>
    %120 = extui %119 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %121 = constant %127 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %122 = merge %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %125 = constant %130#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%falseResult_35]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink17"} : <i1>
    %126:3 = fork [3] %result_42 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %128 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %130:2 = fork [2] %129 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %131 = constant %130#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %132 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %134 = shrui %123#1, %131 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %135 = andi %124, %125 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %136 = constant %133#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %137 = cmpi eq, %135, %136 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %138 = constant %133#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %139 = constant %128 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %140 = select %137[%138, %139] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %141 = extui %140 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %142 = xori %134, %141 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %143 = addi %120, %121 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %145 = trunci %144#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %146 = constant %126#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %147 = cmpi ult, %144#1, %146 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %148:5 = fork [5] %147 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %148#0, %145 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_45 {handshake.name = "sink18"} : <i8>
    %trueResult_46, %falseResult_47 = cond_br %148#2, %142 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink19"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %148#1, %118 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_49 {handshake.name = "sink20"} : <i16>
    %trueResult_50, %falseResult_51 = cond_br %148#3, %126#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %149 = constant %126#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_52, %falseResult_53 = cond_br %148#4, %149 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_52 {handshake.name = "sink21"} : <i9>
    %150 = mux %index_55 [%25, %trueResult_8, %trueResult_20, %trueResult_32, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %151 = extui %150 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_54, %index_55 = control_merge [%trueResult_0, %trueResult_10, %trueResult_22, %trueResult_34, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_54 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %151, %0#1 : <i32>, <>
  }
}

