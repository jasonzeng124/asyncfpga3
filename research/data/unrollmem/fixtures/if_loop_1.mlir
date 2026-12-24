module {
  handshake.func @if_loop_1(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:4 = fork [4] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:3, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%addressResult, %addressResult_16, %addressResult_44) %result_46 {connectedBlocks = [3 : i32, 6 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink1"} : <i1>
    %6 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %7 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_0]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %22:2 = fork [2] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %23 = extui %22#0 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i7>
    %24 = extui %22#1 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %20#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %20#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink4"} : <i32>
    %26 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %27 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %result_12, %index_13 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink5"} : <i1>
    %30:2 = fork [2] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = -2 : i32} : <>, <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = subi %26, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %38 = addi %37#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %35#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %35#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %45 = br %28#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %46 = br %37#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %47 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %48 = br %30#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %49 = mux %60#1 [%44#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %51 = trunci %50#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i7>
    %52 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i7} : <>, <i7>
    %53 = trunci %50#1 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i7>
    %54 = mux %60#2 [%44#1, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %56 = mux %60#0 [%45, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %57 = mux %60#3 [%46, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %59 = mux %60#4 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%48, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index_15 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %63:5 = fork [5] %62 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %addressResult, %dataResult = load[%53] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %65:3 = fork [3] %dataResult {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %66 = cmpi sgt, %65#0, %63#4 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %67 = shli %65#1, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %68 = addi %65#2, %67 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %69 = addi %55#1, %68 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %70 = select %66[%69, %55#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %72 = addi %51, %52 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_16, %dataResult_17 = load[%72] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %73:3 = fork [3] %dataResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %74 = cmpi sgt, %73#0, %63#2 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %75 = shli %73#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %76 = addi %73#2, %75 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %77 = addi %71#1, %76 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %78 = select %74[%77, %71#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %79 = addi %50#2, %63#0 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %81 = cmpi ne, %80#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %82:6 = fork [6] %81 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %82#5, %80#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink6"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %82#4, %78 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %82#0, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %82#3, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink7"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %82#2, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %83 = trunci %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i7>
    %trueResult_28, %falseResult_29 = cond_br %82#1, %result_14 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %84 = merge %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %85 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i1>
    %86 = merge %83 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i7>
    %87 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 2 : i7} : <>, <i7>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink8"} : <i1>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %89 = addi %86, %87 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i7>
    %90 = br %84 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %92 = br %89 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i7>
    %93 = br %85 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i1>
    %94 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <>
    %95 = mux %99#2 [%25#0, %91#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %99#0 [%23, %92] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i7>, <i7>] to <i7>
    %97 = mux %99#3 [%25#1, %91#0] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %98 = mux %99#1 [%trueResult_6, %93] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_8, %94]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %99:4 = fork [4] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i1>
    %100 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %101 = constant %100 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = false} : <>, <i1>
    %102 = cmpi ne, %98, %101 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i1>
    %103:4 = fork [4] %102 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %103#0, %96 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i7>
    sink %falseResult_35 {handshake.name = "sink9"} : <i7>
    %trueResult_36, %falseResult_37 = cond_br %103#1, %97 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink10"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %103#2, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %trueResult_40, %falseResult_41 = cond_br %103#3, %95 {handshake.bb = 5 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_40 {handshake.name = "sink11"} : <i32>
    %104 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i7>
    %105 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge7"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %result_42, %index_43 = control_merge [%trueResult_38]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_43 {handshake.name = "sink12"} : <i1>
    %107 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %108 = constant %107 {handshake.bb = 6 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %109:2 = fork [2] %108 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %addressResult_44, %dataResult_45 = load[%104] %outputs#2 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %110:3 = fork [3] %dataResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %111 = cmpi sgt, %110#0, %109#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i32>
    %112 = shli %110#1, %109#0 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %113 = addi %110#2, %112 {handshake.bb = 6 : ui32, handshake.name = "addi10"} : <i32>
    %114 = addi %106#1, %113 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %115 = select %111[%114, %106#0] {handshake.bb = 6 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %116 = br %115 {handshake.bb = 6 : ui32, handshake.name = "br12"} : <i32>
    %117 = br %result_42 {handshake.bb = 6 : ui32, handshake.name = "br13"} : <>
    %118 = mux %index_47 [%6, %falseResult_41, %116] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_1, %falseResult_39, %117]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %118, %memEnd, %0#1 : <i32>, <>, <>
  }
}

