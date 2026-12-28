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
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = -62129658859368977 : i57} : <>, <i57>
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
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = subi %35, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %42 = extsi %41 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i9> to <i10>
    %43 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -2 : i10} : <>, <i10>
    %44 = addi %42, %43 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %45 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant27", value = false} : <>, <i1>
    %46 = br %45 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %48 = br %33 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i64>
    %49 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %50 = br %49 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i57>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %52 = br %37#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %53 = br %44 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i10>
    %54 = br %39#2 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %55 = mux %65#2 [%47, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %57 = mux %65#3 [%48, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %58:5 = fork [5] %57 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %59 = mux %65#4 [%51, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %61 = mux %65#1 [%52, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %62 = mux %65#0 [%53, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i10>, <i10>] to <i10>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i10>
    %64 = extsi %63#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i10> to <i32>
    %result_20, %index_21 = control_merge [%54, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:5 = fork [5] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 11 : i64} : <>, <i64>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 7 : i64} : <>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %77 = shli %60#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %78 = xori %58#4, %77 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %79 = addi %60#0, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %81 = cmpi ult, %80#2, %58#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %82 = shrui %58#2, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %83 = addi %80#1, %82 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %84 = select %81[%83, %80#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %86 = shrui %58#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %87 = xori %58#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %88:5 = fork [5] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %89 = shli %85#1, %76#0 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %90 = xori %88#4, %89 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %91 = addi %85#0, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %93 = cmpi ult, %92#2, %88#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %94 = shrui %88#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %95 = addi %92#1, %94 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %96 = select %93[%95, %92#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %97 = shrui %88#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %98 = xori %88#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %99 = addi %56#1, %67 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %100 = cmpi ne, %56#0, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %101:6 = fork [6] %100 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %101#5, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %101#4, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %101#3, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %102:2 = fork [2] %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %trueResult_28, %falseResult_29 = cond_br %101#1, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %101#0, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i10>
    sink %falseResult_31 {handshake.name = "sink9"} : <i10>
    %trueResult_32, %falseResult_33 = cond_br %101#2, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %103 = mux %107#1 [%30, %102#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %104 = mux %107#2 [%trueResult_8, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %105 = mux %107#3 [%32, %102#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %106 = mux %107#0 [%trueResult_12, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_34, %index_35 = control_merge [%trueResult_14, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %107:4 = fork [4] %index_35 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %108 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %109 = constant %108 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = false} : <>, <i1>
    %110 = cmpi ne, %106, %109 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %111#0, %104 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    sink %falseResult_37 {handshake.name = "sink10"} : <i64>
    %trueResult_38, %falseResult_39 = cond_br %111#1, %105 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_39 {handshake.name = "sink11"} : <i64>
    %trueResult_40, %falseResult_41 = cond_br %111#2, %result_34 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %111#3, %103 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink12"} : <i64>
    %112 = merge %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i64>
    %113:3 = fork [3] %112 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i64>
    %114 = merge %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "merge6"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i64>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink13"} : <i1>
    %116 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %117 = constant %116 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i64} : <>, <i64>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %119 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 7 : i64} : <>, <i64>
    %120 = shli %115#1, %119 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i64>
    %121 = xori %113#2, %120 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i64>
    %122 = addi %115#0, %121 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i64>
    %123:3 = fork [3] %122 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i64>
    %124 = cmpi ult, %123#2, %113#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi6"} : <i64>
    %125 = shrui %113#0, %117 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i64>
    %126 = addi %123#1, %125 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i64>
    %127 = select %124[%126, %123#0] {handshake.bb = 5 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %128 = br %127 {handshake.bb = 5 : ui32, handshake.name = "br8"} : <i64>
    %129 = br %result_44 {handshake.bb = 5 : ui32, handshake.name = "br9"} : <>
    %130 = mux %index_47 [%12, %falseResult_43, %128] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %131:2 = fork [2] %130 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i64>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_41, %129]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink14"} : <>
    %132 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %133 = constant %132 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 32 : i64} : <>, <i64>
    %134 = shrui %131#1, %133 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i64>
    %135 = xori %131#0, %134 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i64>
    %136 = trunci %135 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %136, %0#1 : <i32>, <>
  }
}

