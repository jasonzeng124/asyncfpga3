module {
  handshake.func @share_test_2(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%18, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %result_10 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %7 = mux %16#0 [%5, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %8:5 = fork [5] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %9 = extui %8#2 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %10 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 2 : i8} : <>, <i8>
    %11 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %12 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i8} : <>, <i8>
    %13 = extui %8#4 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i7> to <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %16#1 [%4, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%6, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 456784 : i32} : <>, <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 123456 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 16 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 15 : i32} : <>, <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 14 : i32} : <>, <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 13 : i32} : <>, <i32>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = 9 : i32} : <>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %46 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %47 = constant %46 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = 6 : i32} : <>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant29", value = 18 : i32} : <>, <i32>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %52 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %53 = constant %52 {handshake.bb = 1 : ui32, handshake.name = "constant30", value = 17 : i32} : <>, <i32>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source13"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant31", value = 11 : i32} : <>, <i32>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %58 = source {handshake.bb = 1 : ui32, handshake.name = "source14"} : <>
    %59 = constant %58 {handshake.bb = 1 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source15"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %addressResult, %dataResult = load[%8#1] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %64:14 = fork [14] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %65 = addi %15, %14#0 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %66 = addi %65, %30#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i32>
    %68 = muli %67#2, %14#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %69 = muli %68, %27#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %70 = shli %64#0, %48#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %71 = shli %64#1, %45#1 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %72 = shli %64#2, %42#1 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %73 = addi %71, %72 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %74 = addi %70, %73 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %75 = shli %64#3, %39#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i32>
    %76 = shli %64#4, %36#3 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i32>
    %77 = shli %64#5, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i32>
    %78 = addi %76, %77 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %79 = addi %75, %78 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %80 = addi %74, %79 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %81 = muli %80, %14#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %82 = addi %69, %81 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %83 = shli %64#6, %23#1 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i32>
    %84 = shli %64#7, %63#1 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %86 = shli %64#8, %60#1 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i32>
    %87 = shli %64#9, %57#1 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i32>
    %88 = addi %86, %87 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i32>
    %89 = addi %85, %88 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %90 = shli %64#10, %39#2 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i32>
    %91 = shli %64#11, %36#2 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i32>
    %92 = addi %90, %91 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %93 = shli %64#12, %54#1 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i32>
    %94 = shli %64#13, %51#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %96 = addi %92, %95 {handshake.bb = 1 : ui32, handshake.name = "addi20"} : <i32>
    %97 = addi %89, %96 {handshake.bb = 1 : ui32, handshake.name = "addi21"} : <i32>
    %98 = muli %97, %67#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %99 = addi %82, %98 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %addressResult_0, %dataResult_1 = store[%8#0] %99 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %100 = addi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i8>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i8>
    %102 = extui %101#2 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i8> to <i32>
    %103:3 = fork [3] %102 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %104 = trunci %101#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %105 = trunci %101#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %addressResult_2, %dataResult_3 = load[%105] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %106:14 = fork [14] %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %107 = addi %67#0, %103#0 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %108 = addi %107, %30#0 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %110 = muli %109#2, %103#1 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %111 = muli %110, %27#0 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %112 = shli %106#0, %48#0 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i32>
    %113 = shli %106#1, %45#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i32>
    %114 = shli %106#2, %42#0 {handshake.bb = 1 : ui32, handshake.name = "shli16"} : <i32>
    %115 = addi %113, %114 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i32>
    %116 = addi %112, %115 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %117 = shli %106#3, %39#1 {handshake.bb = 1 : ui32, handshake.name = "shli17"} : <i32>
    %118 = shli %106#4, %36#1 {handshake.bb = 1 : ui32, handshake.name = "shli18"} : <i32>
    %119 = shli %106#5, %33#0 {handshake.bb = 1 : ui32, handshake.name = "shli19"} : <i32>
    %120 = addi %118, %119 {handshake.bb = 1 : ui32, handshake.name = "addi24"} : <i32>
    %121 = addi %117, %120 {handshake.bb = 1 : ui32, handshake.name = "addi25"} : <i32>
    %122 = addi %116, %121 {handshake.bb = 1 : ui32, handshake.name = "addi26"} : <i32>
    %123 = muli %122, %103#2 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %124 = addi %111, %123 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %125 = shli %106#6, %23#0 {handshake.bb = 1 : ui32, handshake.name = "shli20"} : <i32>
    %126 = shli %106#7, %63#0 {handshake.bb = 1 : ui32, handshake.name = "shli21"} : <i32>
    %127 = addi %125, %126 {handshake.bb = 1 : ui32, handshake.name = "addi27"} : <i32>
    %128 = shli %106#8, %60#0 {handshake.bb = 1 : ui32, handshake.name = "shli22"} : <i32>
    %129 = shli %106#9, %57#0 {handshake.bb = 1 : ui32, handshake.name = "shli23"} : <i32>
    %130 = addi %128, %129 {handshake.bb = 1 : ui32, handshake.name = "addi28"} : <i32>
    %131 = addi %127, %130 {handshake.bb = 1 : ui32, handshake.name = "addi29"} : <i32>
    %132 = shli %106#10, %39#0 {handshake.bb = 1 : ui32, handshake.name = "shli24"} : <i32>
    %133 = shli %106#11, %36#0 {handshake.bb = 1 : ui32, handshake.name = "shli25"} : <i32>
    %134 = addi %132, %133 {handshake.bb = 1 : ui32, handshake.name = "addi30"} : <i32>
    %135 = shli %106#12, %54#0 {handshake.bb = 1 : ui32, handshake.name = "shli26"} : <i32>
    %136 = shli %106#13, %51#0 {handshake.bb = 1 : ui32, handshake.name = "shli27"} : <i32>
    %137 = addi %135, %136 {handshake.bb = 1 : ui32, handshake.name = "addi31"} : <i32>
    %138 = addi %134, %137 {handshake.bb = 1 : ui32, handshake.name = "addi32"} : <i32>
    %139 = addi %131, %138 {handshake.bb = 1 : ui32, handshake.name = "addi33"} : <i32>
    %140 = muli %139, %109#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %141 = addi %124, %140 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %addressResult_4, %dataResult_5 = store[%104] %141 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i32>, <i7>, <i32>
    %142 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i8>
    %143:2 = fork [2] %142 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i8>
    %144 = trunci %143#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i8> to <i7>
    %145 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 100 : i8} : <>, <i8>
    %146 = cmpi ult, %143#1, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %147:3 = fork [3] %146 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %147#0, %144 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %147#1, %109#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %147#2, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink2"} : <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

