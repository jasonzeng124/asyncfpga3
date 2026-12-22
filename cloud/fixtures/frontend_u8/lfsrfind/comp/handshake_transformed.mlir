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
    %16 = mux %22#1 [%11, %trueResult_92] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %17 = mux %22#2 [%13, %trueResult_94] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %19 = mux %22#0 [%14, %trueResult_96] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%15, %trueResult_98]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %18#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %24#1, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i8>
    %25 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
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
    %40 = constant %39#2 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = shrui %34#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = andi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %46 = cmpi eq, %44, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 0 : i16} : <>, <i16>
    %48 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = -19456 : i16} : <>, <i16>
    %49 = select %46[%47, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %51 = xori %43, %50 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %54 = cmpi eq, %52#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %55#2, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i9>
    sink %falseResult_9 {handshake.name = "sink3"} : <i9>
    %trueResult_10, %falseResult_11 = cond_br %55#4, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %55#0, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i16>
    sink %trueResult_12 {handshake.name = "sink4"} : <i16>
    %trueResult_14, %falseResult_15 = cond_br %55#1, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i8>
    sink %trueResult_14 {handshake.name = "sink5"} : <i8>
    %trueResult_16, %falseResult_17 = cond_br %55#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %56 = merge %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i16>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %58 = extui %57#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %59 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i8>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %61 = extui %60#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %62 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i9} : <>, <i9>
    %63 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %66 = constant %70#0 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %result_18, %index_19 = control_merge [%falseResult_11]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %71 = constant %70#1 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %74 = shrui %64#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %75 = andi %65, %66 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %76 = constant %73#0 {handshake.bb = 3 : ui32, handshake.name = "constant44", value = false} : <>, <i1>
    %77 = cmpi eq, %75, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %78 = constant %73#1 {handshake.bb = 3 : ui32, handshake.name = "constant45", value = 0 : i16} : <>, <i16>
    %79 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant46", value = -19456 : i16} : <>, <i16>
    %80 = select %77[%78, %79] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %81 = extui %80 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %82 = xori %74, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %84 = addi %61, %62 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %85 = cmpi eq, %83#1, %58 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %86#2, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i9>
    sink %falseResult_21 {handshake.name = "sink8"} : <i9>
    %trueResult_22, %falseResult_23 = cond_br %86#4, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %86#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i16>
    sink %trueResult_24 {handshake.name = "sink9"} : <i16>
    %trueResult_26, %falseResult_27 = cond_br %86#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i8>
    sink %trueResult_26 {handshake.name = "sink10"} : <i8>
    %trueResult_28, %falseResult_29 = cond_br %86#3, %83#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink11"} : <i32>
    %87 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i16>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %89 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %90 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i8>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %92 = extui %91#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %93 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant47", value = 3 : i9} : <>, <i9>
    %94 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %97 = constant %101#0 {handshake.bb = 4 : ui32, handshake.name = "constant48", value = true} : <>, <i1>
    %result_30, %index_31 = control_merge [%falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink12"} : <i1>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %102 = constant %101#1 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %105 = shrui %95#1, %102 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %106 = andi %96, %97 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %107 = constant %104#0 {handshake.bb = 4 : ui32, handshake.name = "constant49", value = false} : <>, <i1>
    %108 = cmpi eq, %106, %107 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %109 = constant %104#1 {handshake.bb = 4 : ui32, handshake.name = "constant50", value = 0 : i16} : <>, <i16>
    %110 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant51", value = -19456 : i16} : <>, <i16>
    %111 = select %108[%109, %110] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %112 = extui %111 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %113 = xori %105, %112 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %115 = addi %92, %93 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %116 = cmpi eq, %114#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %117:5 = fork [5] %116 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %117#2, %115 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i9>
    sink %falseResult_33 {handshake.name = "sink13"} : <i9>
    %trueResult_34, %falseResult_35 = cond_br %117#4, %result_30 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %117#0, %88#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i16>
    sink %trueResult_36 {handshake.name = "sink14"} : <i16>
    %trueResult_38, %falseResult_39 = cond_br %117#1, %91#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_38 {handshake.name = "sink15"} : <i8>
    %trueResult_40, %falseResult_41 = cond_br %117#3, %114#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_40 {handshake.name = "sink16"} : <i32>
    %118 = merge %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "merge9"} : <i16>
    %119:2 = fork [2] %118 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i16>
    %120 = extui %119#1 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i16> to <i32>
    %121 = merge %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "merge10"} : <i8>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i8>
    %123 = extui %122#1 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i8> to <i9>
    %124 = constant %129 {handshake.bb = 5 : ui32, handshake.name = "constant52", value = 4 : i9} : <>, <i9>
    %125 = merge %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %127 = trunci %126#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %128 = constant %132#0 {handshake.bb = 5 : ui32, handshake.name = "constant53", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%falseResult_35]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink17"} : <i1>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %131 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %133 = constant %132#1 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %134 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %135:2 = fork [2] %134 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <>
    %136 = shrui %126#1, %133 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %137 = andi %127, %128 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %138 = constant %135#0 {handshake.bb = 5 : ui32, handshake.name = "constant54", value = false} : <>, <i1>
    %139 = cmpi eq, %137, %138 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %140 = constant %135#1 {handshake.bb = 5 : ui32, handshake.name = "constant55", value = 0 : i16} : <>, <i16>
    %141 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant56", value = -19456 : i16} : <>, <i16>
    %142 = select %139[%140, %141] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %143 = extui %142 {handshake.bb = 5 : ui32, handshake.name = "extui15"} : <i16> to <i32>
    %144 = xori %136, %143 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i32>
    %146 = addi %123, %124 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %147 = cmpi eq, %145#1, %120 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i32>
    %148:5 = fork [5] %147 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %148#2, %146 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %falseResult_45 {handshake.name = "sink18"} : <i9>
    %trueResult_46, %falseResult_47 = cond_br %148#4, %result_42 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %148#0, %119#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i16>
    sink %trueResult_48 {handshake.name = "sink19"} : <i16>
    %trueResult_50, %falseResult_51 = cond_br %148#1, %122#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i8>
    sink %trueResult_50 {handshake.name = "sink20"} : <i8>
    %trueResult_52, %falseResult_53 = cond_br %148#3, %145#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_52 {handshake.name = "sink21"} : <i32>
    %149 = merge %falseResult_49 {handshake.bb = 6 : ui32, handshake.name = "merge12"} : <i16>
    %150:2 = fork [2] %149 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i16>
    %151 = extui %150#1 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i16> to <i32>
    %152 = merge %falseResult_51 {handshake.bb = 6 : ui32, handshake.name = "merge13"} : <i8>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i8>
    %154 = extui %153#1 {handshake.bb = 6 : ui32, handshake.name = "extui17"} : <i8> to <i9>
    %155 = constant %160 {handshake.bb = 6 : ui32, handshake.name = "constant57", value = 5 : i9} : <>, <i9>
    %156 = merge %falseResult_53 {handshake.bb = 6 : ui32, handshake.name = "merge14"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %158 = trunci %157#0 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %159 = constant %163#0 {handshake.bb = 6 : ui32, handshake.name = "constant58", value = true} : <>, <i1>
    %result_54, %index_55 = control_merge [%falseResult_47]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_55 {handshake.name = "sink22"} : <i1>
    %160 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %161 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %162 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %163:2 = fork [2] %162 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <>
    %164 = constant %163#1 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %165 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <>
    %167 = shrui %157#1, %164 {handshake.bb = 6 : ui32, handshake.name = "shrui4"} : <i32>
    %168 = andi %158, %159 {handshake.bb = 6 : ui32, handshake.name = "andi6"} : <i1>
    %169 = constant %166#0 {handshake.bb = 6 : ui32, handshake.name = "constant59", value = false} : <>, <i1>
    %170 = cmpi eq, %168, %169 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i1>
    %171 = constant %166#1 {handshake.bb = 6 : ui32, handshake.name = "constant60", value = 0 : i16} : <>, <i16>
    %172 = constant %161 {handshake.bb = 6 : ui32, handshake.name = "constant61", value = -19456 : i16} : <>, <i16>
    %173 = select %170[%171, %172] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %174 = extui %173 {handshake.bb = 6 : ui32, handshake.name = "extui18"} : <i16> to <i32>
    %175 = xori %167, %174 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %177 = addi %154, %155 {handshake.bb = 6 : ui32, handshake.name = "addi4"} : <i9>
    %178 = cmpi eq, %176#1, %151 {handshake.bb = 6 : ui32, handshake.name = "cmpi10"} : <i32>
    %179:5 = fork [5] %178 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %179#2, %177 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i9>
    sink %falseResult_57 {handshake.name = "sink23"} : <i9>
    %trueResult_58, %falseResult_59 = cond_br %179#4, %result_54 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %trueResult_60, %falseResult_61 = cond_br %179#0, %150#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i16>
    sink %trueResult_60 {handshake.name = "sink24"} : <i16>
    %trueResult_62, %falseResult_63 = cond_br %179#1, %153#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %trueResult_62 {handshake.name = "sink25"} : <i8>
    %trueResult_64, %falseResult_65 = cond_br %179#3, %176#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink26"} : <i32>
    %180 = merge %falseResult_61 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i16>
    %181:2 = fork [2] %180 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i16>
    %182 = extui %181#1 {handshake.bb = 7 : ui32, handshake.name = "extui19"} : <i16> to <i32>
    %183 = merge %falseResult_63 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i8>
    %184:2 = fork [2] %183 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i8>
    %185 = extui %184#1 {handshake.bb = 7 : ui32, handshake.name = "extui20"} : <i8> to <i9>
    %186 = constant %191 {handshake.bb = 7 : ui32, handshake.name = "constant62", value = 6 : i9} : <>, <i9>
    %187 = merge %falseResult_65 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 7 : ui32, handshake.name = "fork43"} : <i32>
    %189 = trunci %188#0 {handshake.bb = 7 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %190 = constant %194#0 {handshake.bb = 7 : ui32, handshake.name = "constant63", value = true} : <>, <i1>
    %result_66, %index_67 = control_merge [%falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_67 {handshake.name = "sink27"} : <i1>
    %191 = source {handshake.bb = 7 : ui32, handshake.name = "source20"} : <>
    %192 = source {handshake.bb = 7 : ui32, handshake.name = "source21"} : <>
    %193 = source {handshake.bb = 7 : ui32, handshake.name = "source22"} : <>
    %194:2 = fork [2] %193 {handshake.bb = 7 : ui32, handshake.name = "fork44"} : <>
    %195 = constant %194#1 {handshake.bb = 7 : ui32, handshake.name = "constant33", value = 1 : i32} : <>, <i32>
    %196 = source {handshake.bb = 7 : ui32, handshake.name = "source23"} : <>
    %197:2 = fork [2] %196 {handshake.bb = 7 : ui32, handshake.name = "fork45"} : <>
    %198 = shrui %188#1, %195 {handshake.bb = 7 : ui32, handshake.name = "shrui5"} : <i32>
    %199 = andi %189, %190 {handshake.bb = 7 : ui32, handshake.name = "andi7"} : <i1>
    %200 = constant %197#0 {handshake.bb = 7 : ui32, handshake.name = "constant64", value = false} : <>, <i1>
    %201 = cmpi eq, %199, %200 {handshake.bb = 7 : ui32, handshake.name = "cmpi11"} : <i1>
    %202 = constant %197#1 {handshake.bb = 7 : ui32, handshake.name = "constant65", value = 0 : i16} : <>, <i16>
    %203 = constant %192 {handshake.bb = 7 : ui32, handshake.name = "constant66", value = -19456 : i16} : <>, <i16>
    %204 = select %201[%202, %203] {handshake.bb = 7 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %205 = extui %204 {handshake.bb = 7 : ui32, handshake.name = "extui21"} : <i16> to <i32>
    %206 = xori %198, %205 {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 7 : ui32, handshake.name = "fork46"} : <i32>
    %208 = addi %185, %186 {handshake.bb = 7 : ui32, handshake.name = "addi5"} : <i9>
    %209 = cmpi eq, %207#1, %182 {handshake.bb = 7 : ui32, handshake.name = "cmpi12"} : <i32>
    %210:5 = fork [5] %209 {handshake.bb = 7 : ui32, handshake.name = "fork47"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %210#2, %208 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i9>
    sink %falseResult_69 {handshake.name = "sink28"} : <i9>
    %trueResult_70, %falseResult_71 = cond_br %210#4, %result_66 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %210#0, %181#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i16>
    sink %trueResult_72 {handshake.name = "sink29"} : <i16>
    %trueResult_74, %falseResult_75 = cond_br %210#1, %184#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i8>
    sink %trueResult_74 {handshake.name = "sink30"} : <i8>
    %trueResult_76, %falseResult_77 = cond_br %210#3, %207#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_76 {handshake.name = "sink31"} : <i32>
    %211 = merge %falseResult_73 {handshake.bb = 8 : ui32, handshake.name = "merge18"} : <i16>
    %212:2 = fork [2] %211 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i16>
    %213 = extui %212#1 {handshake.bb = 8 : ui32, handshake.name = "extui22"} : <i16> to <i32>
    %214 = merge %falseResult_75 {handshake.bb = 8 : ui32, handshake.name = "merge19"} : <i8>
    %215:2 = fork [2] %214 {handshake.bb = 8 : ui32, handshake.name = "fork49"} : <i8>
    %216 = extui %215#1 {handshake.bb = 8 : ui32, handshake.name = "extui23"} : <i8> to <i9>
    %217 = constant %222 {handshake.bb = 8 : ui32, handshake.name = "constant67", value = 7 : i9} : <>, <i9>
    %218 = merge %falseResult_77 {handshake.bb = 8 : ui32, handshake.name = "merge20"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 8 : ui32, handshake.name = "fork50"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 8 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %221 = constant %225#0 {handshake.bb = 8 : ui32, handshake.name = "constant68", value = true} : <>, <i1>
    %result_78, %index_79 = control_merge [%falseResult_71]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_79 {handshake.name = "sink32"} : <i1>
    %222 = source {handshake.bb = 8 : ui32, handshake.name = "source24"} : <>
    %223 = source {handshake.bb = 8 : ui32, handshake.name = "source25"} : <>
    %224 = source {handshake.bb = 8 : ui32, handshake.name = "source26"} : <>
    %225:2 = fork [2] %224 {handshake.bb = 8 : ui32, handshake.name = "fork51"} : <>
    %226 = constant %225#1 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 1 : i32} : <>, <i32>
    %227 = source {handshake.bb = 8 : ui32, handshake.name = "source27"} : <>
    %228:2 = fork [2] %227 {handshake.bb = 8 : ui32, handshake.name = "fork52"} : <>
    %229 = shrui %219#1, %226 {handshake.bb = 8 : ui32, handshake.name = "shrui6"} : <i32>
    %230 = andi %220, %221 {handshake.bb = 8 : ui32, handshake.name = "andi8"} : <i1>
    %231 = constant %228#0 {handshake.bb = 8 : ui32, handshake.name = "constant69", value = false} : <>, <i1>
    %232 = cmpi eq, %230, %231 {handshake.bb = 8 : ui32, handshake.name = "cmpi13"} : <i1>
    %233 = constant %228#1 {handshake.bb = 8 : ui32, handshake.name = "constant70", value = 0 : i16} : <>, <i16>
    %234 = constant %223 {handshake.bb = 8 : ui32, handshake.name = "constant71", value = -19456 : i16} : <>, <i16>
    %235 = select %232[%233, %234] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %236 = extui %235 {handshake.bb = 8 : ui32, handshake.name = "extui24"} : <i16> to <i32>
    %237 = xori %229, %236 {handshake.bb = 8 : ui32, handshake.name = "xori6"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 8 : ui32, handshake.name = "fork53"} : <i32>
    %239 = addi %216, %217 {handshake.bb = 8 : ui32, handshake.name = "addi6"} : <i9>
    %240 = cmpi eq, %238#1, %213 {handshake.bb = 8 : ui32, handshake.name = "cmpi14"} : <i32>
    %241:5 = fork [5] %240 {handshake.bb = 8 : ui32, handshake.name = "fork54"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %241#2, %239 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <i9>
    sink %falseResult_81 {handshake.name = "sink33"} : <i9>
    %trueResult_82, %falseResult_83 = cond_br %241#4, %result_78 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_84, %falseResult_85 = cond_br %241#0, %212#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <i16>
    sink %trueResult_84 {handshake.name = "sink34"} : <i16>
    %trueResult_86, %falseResult_87 = cond_br %241#1, %215#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i8>
    sink %trueResult_86 {handshake.name = "sink35"} : <i8>
    %trueResult_88, %falseResult_89 = cond_br %241#3, %238#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_88 {handshake.name = "sink36"} : <i32>
    %242 = merge %falseResult_85 {handshake.bb = 9 : ui32, handshake.name = "merge21"} : <i16>
    %243 = merge %falseResult_87 {handshake.bb = 9 : ui32, handshake.name = "merge22"} : <i8>
    %244 = extui %243 {handshake.bb = 9 : ui32, handshake.name = "extui25"} : <i8> to <i9>
    %245 = constant %251 {handshake.bb = 9 : ui32, handshake.name = "constant72", value = 8 : i9} : <>, <i9>
    %246 = merge %falseResult_89 {handshake.bb = 9 : ui32, handshake.name = "merge23"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 9 : ui32, handshake.name = "fork55"} : <i32>
    %248 = trunci %247#0 {handshake.bb = 9 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %249 = constant %254#0 {handshake.bb = 9 : ui32, handshake.name = "constant73", value = true} : <>, <i1>
    %result_90, %index_91 = control_merge [%falseResult_83]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_91 {handshake.name = "sink37"} : <i1>
    %250:3 = fork [3] %result_90 {handshake.bb = 9 : ui32, handshake.name = "fork56"} : <>
    %251 = source {handshake.bb = 9 : ui32, handshake.name = "source28"} : <>
    %252 = source {handshake.bb = 9 : ui32, handshake.name = "source29"} : <>
    %253 = source {handshake.bb = 9 : ui32, handshake.name = "source30"} : <>
    %254:2 = fork [2] %253 {handshake.bb = 9 : ui32, handshake.name = "fork57"} : <>
    %255 = constant %254#1 {handshake.bb = 9 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %256 = source {handshake.bb = 9 : ui32, handshake.name = "source31"} : <>
    %257:2 = fork [2] %256 {handshake.bb = 9 : ui32, handshake.name = "fork58"} : <>
    %258 = shrui %247#1, %255 {handshake.bb = 9 : ui32, handshake.name = "shrui7"} : <i32>
    %259 = andi %248, %249 {handshake.bb = 9 : ui32, handshake.name = "andi9"} : <i1>
    %260 = constant %257#0 {handshake.bb = 9 : ui32, handshake.name = "constant74", value = false} : <>, <i1>
    %261 = cmpi eq, %259, %260 {handshake.bb = 9 : ui32, handshake.name = "cmpi15"} : <i1>
    %262 = constant %257#1 {handshake.bb = 9 : ui32, handshake.name = "constant75", value = 0 : i16} : <>, <i16>
    %263 = constant %252 {handshake.bb = 9 : ui32, handshake.name = "constant76", value = -19456 : i16} : <>, <i16>
    %264 = select %261[%262, %263] {handshake.bb = 9 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %265 = extui %264 {handshake.bb = 9 : ui32, handshake.name = "extui26"} : <i16> to <i32>
    %266 = xori %258, %265 {handshake.bb = 9 : ui32, handshake.name = "xori7"} : <i32>
    %267 = addi %244, %245 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i9>
    %268:2 = fork [2] %267 {handshake.bb = 9 : ui32, handshake.name = "fork59"} : <i9>
    %269 = trunci %268#0 {handshake.bb = 9 : ui32, handshake.name = "trunci10"} : <i9> to <i8>
    %270 = constant %250#0 {handshake.bb = 9 : ui32, handshake.name = "constant77", value = -256 : i9} : <>, <i9>
    %271 = cmpi ult, %268#1, %270 {handshake.bb = 9 : ui32, handshake.name = "cmpi16"} : <i9>
    %272:5 = fork [5] %271 {handshake.bb = 9 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_92, %falseResult_93 = cond_br %272#0, %269 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i8>
    sink %falseResult_93 {handshake.name = "sink38"} : <i8>
    %trueResult_94, %falseResult_95 = cond_br %272#2, %266 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %falseResult_95 {handshake.name = "sink39"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %272#1, %242 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i16>
    sink %falseResult_97 {handshake.name = "sink40"} : <i16>
    %trueResult_98, %falseResult_99 = cond_br %272#3, %250#2 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %273 = constant %250#1 {handshake.bb = 9 : ui32, handshake.name = "constant78", value = -256 : i9} : <>, <i9>
    %trueResult_100, %falseResult_101 = cond_br %272#4, %273 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i9>
    sink %trueResult_100 {handshake.name = "sink41"} : <i9>
    %274 = mux %index_103 [%25, %trueResult_8, %trueResult_20, %trueResult_32, %trueResult_44, %trueResult_56, %trueResult_68, %trueResult_80, %falseResult_101] {handshake.bb = 10 : ui32, handshake.name = "mux3"} : <i4>, [<i9>, <i9>, <i9>, <i9>, <i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %275 = extui %274 {handshake.bb = 10 : ui32, handshake.name = "extui27"} : <i9> to <i32>
    %result_102, %index_103 = control_merge [%trueResult_0, %trueResult_10, %trueResult_22, %trueResult_34, %trueResult_46, %trueResult_58, %trueResult_70, %trueResult_82, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_102 {handshake.name = "sink42"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %275, %0#1 : <i32>, <>
  }
}

