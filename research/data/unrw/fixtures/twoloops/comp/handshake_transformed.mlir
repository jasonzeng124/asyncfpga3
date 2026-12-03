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
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = subi %25, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %38 = addi %37#1, %32#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %35#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %35#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = addi %37#0, %32#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %42 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %43 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %44 = br %43 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %46 = br %27#0 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i1>
    %47 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %48 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %49 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <>
    %50 = mux %58#1 [%42, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = mux %58#2 [%45, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = mux %58#0 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %55 = mux %58#3 [%47, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = mux %58#4 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %result_16, %index_17 = control_merge [%49, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %66 = shli %51#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %67 = xori %51#0, %66 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %68 = addi %67, %53#3 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %70 = addi %53#2, %65 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %71 = shli %69#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %72 = xori %69#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %73 = addi %72, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %74 = addi %53#1, %60 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %75 = cmpi ne, %53#0, %57#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %76:6 = fork [6] %75 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %76#5, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %76#4, %74 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %76#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %76#3, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %76#2, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink6"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %76#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %77 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %78 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i1>
    %79 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink7"} : <i1>
    %80 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %81 = constant %80 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 2 : i32} : <>, <i32>
    %82 = addi %79, %81 {handshake.bb = 4 : ui32, handshake.name = "addi7"} : <i32>
    %83 = br %77 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %85 = br %82 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %86 = br %78 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i1>
    %87 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %88 = mux %93#1 [%23#0, %84#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %93#2 [%trueResult_6, %84#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %90:2 = fork [2] %89 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i32>
    %91 = mux %93#3 [%23#1, %85] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %93#0 [%trueResult_8, %86] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_10, %87]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %93:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %94 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %95 = constant %94 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 7 : i32} : <>, <i32>
    %96 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %97 = constant %96 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %98 = cmpi ne, %92, %97 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %99 = shli %90#1, %95 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %100 = xori %90#0, %99 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %101 = addi %100, %91 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %102 = select %98[%101, %88] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %103 = br %102 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <i32>
    %104 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br16"} : <>
    %105 = mux %index_35 [%falseResult, %103] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %106:2 = fork [2] %105 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i32>
    %107 = trunci %106#0 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %108 = constant %109 {handshake.bb = 6 : ui32, handshake.name = "constant5", value = -1 : i8} : <>, <i8>
    %result_34, %index_35 = control_merge [%falseResult_3, %104]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %109 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %110 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %111 = andi %107, %108 {handshake.bb = 6 : ui32, handshake.name = "andi1"} : <i8>
    %112:2 = fork [2] %111 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i8>
    %113 = constant %110 {handshake.bb = 6 : ui32, handshake.name = "constant6", value = 0 : i8} : <>, <i8>
    %114 = cmpi ugt, %112#1, %113 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %115:3 = fork [3] %114 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %115#1, %106#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %115#0, %112#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i8>
    sink %falseResult_39 {handshake.name = "sink8"} : <i8>
    %trueResult_40, %falseResult_41 = cond_br %115#2, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %116 = merge %trueResult_36 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %117 = merge %trueResult_38 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i8>
    %118:3 = fork [3] %117 {handshake.bb = 7 : ui32, handshake.name = "fork26"} : <i8>
    %119 = extui %118#2 {handshake.bb = 7 : ui32, handshake.name = "extui3"} : <i8> to <i10>
    %120 = constant %126 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = -1 : i10} : <>, <i10>
    %121 = trunci %118#0 {handshake.bb = 7 : ui32, handshake.name = "trunci2"} : <i8> to <i1>
    %122 = constant %125#1 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %result_42, %index_43 = control_merge [%trueResult_40]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink9"} : <i1>
    %123:2 = fork [2] %result_42 {handshake.bb = 7 : ui32, handshake.name = "fork27"} : <>
    %124 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %125:2 = fork [2] %124 {handshake.bb = 7 : ui32, handshake.name = "fork28"} : <>
    %126 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %127 = addi %119, %120 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i10>
    %128 = andi %121, %122 {handshake.bb = 7 : ui32, handshake.name = "andi2"} : <i1>
    %129 = constant %125#0 {handshake.bb = 7 : ui32, handshake.name = "constant34", value = 1 : i10} : <>, <i10>
    %130 = cmpi ult, %127, %129 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i10>
    %131:5 = fork [5] %130 {handshake.bb = 7 : ui32, handshake.name = "fork29"} : <i1>
    %132 = constant %123#0 {handshake.bb = 7 : ui32, handshake.name = "constant35", value = false} : <>, <i1>
    %trueResult_44, %falseResult_45 = cond_br %131#3, %132 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_45 {handshake.name = "sink10"} : <i1>
    %133 = extui %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_46, %falseResult_47 = cond_br %131#1, %116 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %131#4, %128 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i1>
    %trueResult_50, %falseResult_51 = cond_br %131#2, %123#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_52, %falseResult_53 = cond_br %131#0, %118#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br27"} : <i1>, <i8>
    sink %trueResult_52 {handshake.name = "sink11"} : <i8>
    %134 = merge %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %135 = merge %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "merge11"} : <i8>
    %136 = extui %135 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %137 = merge %falseResult_49 {handshake.bb = 8 : ui32, handshake.name = "merge12"} : <i1>
    %138:2 = fork [2] %137 {handshake.bb = 8 : ui32, handshake.name = "fork30"} : <i1>
    %139 = extui %138#0 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i9>
    %result_54, %index_55 = control_merge [%falseResult_51]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_55 {handshake.name = "sink12"} : <i1>
    %140:2 = fork [2] %result_54 {handshake.bb = 8 : ui32, handshake.name = "fork31"} : <>
    %141 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %142 = subi %136, %139 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i9>
    %143 = extsi %142 {handshake.bb = 8 : ui32, handshake.name = "extsi0"} : <i9> to <i10>
    %144 = constant %141 {handshake.bb = 8 : ui32, handshake.name = "constant36", value = -2 : i10} : <>, <i10>
    %145 = addi %143, %144 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i10>
    %146 = constant %140#0 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = false} : <>, <i1>
    %147 = br %146 {handshake.bb = 8 : ui32, handshake.name = "br17"} : <i1>
    %148 = extui %147 {handshake.bb = 8 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %149 = br %134 {handshake.bb = 8 : ui32, handshake.name = "br18"} : <i32>
    %150 = br %138#1 {handshake.bb = 8 : ui32, handshake.name = "br19"} : <i1>
    %151 = br %145 {handshake.bb = 8 : ui32, handshake.name = "br20"} : <i10>
    %152 = br %140#1 {handshake.bb = 8 : ui32, handshake.name = "br21"} : <>
    %153 = mux %161#2 [%148, %trueResult_58] {handshake.bb = 9 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %154:2 = fork [2] %153 {handshake.bb = 9 : ui32, handshake.name = "fork32"} : <i32>
    %155 = mux %161#3 [%149, %trueResult_60] {handshake.bb = 9 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %156:2 = fork [2] %155 {handshake.bb = 9 : ui32, handshake.name = "fork33"} : <i32>
    %157 = mux %161#1 [%150, %trueResult_62] {handshake.bb = 9 : ui32, handshake.name = "mux12"} : <i1>, [<i1>, <i1>] to <i1>
    %158 = mux %161#0 [%151, %trueResult_64] {handshake.bb = 9 : ui32, handshake.name = "mux13"} : <i1>, [<i10>, <i10>] to <i10>
    %159:2 = fork [2] %158 {handshake.bb = 9 : ui32, handshake.name = "fork34"} : <i10>
    %160 = extsi %159#1 {handshake.bb = 9 : ui32, handshake.name = "extsi1"} : <i10> to <i32>
    %result_56, %index_57 = control_merge [%152, %trueResult_66]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %161:4 = fork [4] %index_57 {handshake.bb = 9 : ui32, handshake.name = "fork35"} : <i1>
    %162 = source {handshake.bb = 9 : ui32, handshake.name = "source16"} : <>
    %163 = constant %162 {handshake.bb = 9 : ui32, handshake.name = "constant28", value = 40503 : i32} : <>, <i32>
    %164:2 = fork [2] %163 {handshake.bb = 9 : ui32, handshake.name = "fork36"} : <i32>
    %165 = source {handshake.bb = 9 : ui32, handshake.name = "source17"} : <>
    %166 = constant %165 {handshake.bb = 9 : ui32, handshake.name = "constant29", value = 3 : i32} : <>, <i32>
    %167:2 = fork [2] %166 {handshake.bb = 9 : ui32, handshake.name = "fork37"} : <i32>
    %168 = source {handshake.bb = 9 : ui32, handshake.name = "source18"} : <>
    %169 = constant %168 {handshake.bb = 9 : ui32, handshake.name = "constant30", value = 2 : i32} : <>, <i32>
    %170 = shrui %156#1, %167#1 {handshake.bb = 9 : ui32, handshake.name = "shrui1"} : <i32>
    %171 = xori %156#0, %170 {handshake.bb = 9 : ui32, handshake.name = "xori3"} : <i32>
    %172 = addi %171, %164#1 {handshake.bb = 9 : ui32, handshake.name = "addi11"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %174 = shrui %173#1, %167#0 {handshake.bb = 9 : ui32, handshake.name = "shrui2"} : <i32>
    %175 = xori %173#0, %174 {handshake.bb = 9 : ui32, handshake.name = "xori4"} : <i32>
    %176 = addi %175, %164#0 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %177 = addi %154#1, %169 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i32>
    %178 = cmpi ne, %154#0, %160 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %179:5 = fork [5] %178 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %179#4, %177 {handshake.bb = 9 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_59 {handshake.name = "sink13"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %179#3, %176 {handshake.bb = 9 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %180:2 = fork [2] %falseResult_61 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %179#1, %157 {handshake.bb = 9 : ui32, handshake.name = "cond_br30"} : <i1>, <i1>
    %trueResult_64, %falseResult_65 = cond_br %179#0, %159#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br31"} : <i1>, <i10>
    sink %falseResult_65 {handshake.name = "sink14"} : <i10>
    %trueResult_66, %falseResult_67 = cond_br %179#2, %result_56 {handshake.bb = 9 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %181 = mux %185#1 [%133, %180#1] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = mux %185#2 [%trueResult_46, %180#0] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %183:2 = fork [2] %182 {handshake.bb = 10 : ui32, handshake.name = "fork41"} : <i32>
    %184 = mux %185#0 [%trueResult_48, %falseResult_63] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i1>, <i1>] to <i1>
    %result_68, %index_69 = control_merge [%trueResult_50, %falseResult_67]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %185:3 = fork [3] %index_69 {handshake.bb = 10 : ui32, handshake.name = "fork42"} : <i1>
    %186 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %187 = constant %186 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %188 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %189 = constant %188 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 3 : i32} : <>, <i32>
    %190 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %191 = constant %190 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %192 = cmpi ne, %184, %191 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i1>
    %193 = shrui %183#1, %189 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %194 = xori %183#0, %193 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %195 = addi %194, %187 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %196 = select %192[%195, %181] {handshake.bb = 10 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %197 = br %196 {handshake.bb = 10 : ui32, handshake.name = "br22"} : <i32>
    %198 = br %result_68 {handshake.bb = 10 : ui32, handshake.name = "br23"} : <>
    %199 = mux %index_71 [%falseResult_37, %197] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %result_70, %index_71 = control_merge [%falseResult_41, %198]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    sink %result_70 {handshake.name = "sink15"} : <>
    end {handshake.bb = 11 : ui32, handshake.name = "end0"} %199, %0#0 : <i32>, <>
  }
}

