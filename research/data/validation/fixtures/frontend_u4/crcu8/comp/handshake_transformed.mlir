module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i8>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i16>
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %4 = br %3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i3>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %7 = mux %14#1 [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i8>
    %9 = mux %14#2 [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i16>
    %11 = mux %14#0 [%5, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i3> to <i4>
    %13 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 4 : i4} : <>, <i4>
    %result, %index = control_merge [%6, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i16>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i16>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %28 = constant %27#4 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i8>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %32 = trunci %10#2 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %33 = xori %8#1, %32 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %34 = trunci %33 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i8> to <i1>
    %35 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %36 = andi %34, %35 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %37 = shrui %8#0, %29#3 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i8>
    %39 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %40 = cmpi eq, %36, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %42 = xori %10#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %43 = select %41#0[%10#0, %42] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %44 = shrui %43, %22#3 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i16>
    %46 = ori %45#1, %19#3 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %47 = select %41#1[%45#0, %46] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %48:3 = fork [3] %47 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i16>
    %49 = trunci %48#2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %50 = xori %38#1, %49 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %51 = trunci %50 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i8> to <i1>
    %52 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %53 = andi %51, %52 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %54 = shrui %38#0, %29#2 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i8>
    %56 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %57 = cmpi eq, %53, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %58:2 = fork [2] %57 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %59 = xori %48#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %60 = select %58#0[%48#0, %59] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %61 = shrui %60, %22#2 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i16>
    %63 = ori %62#1, %19#2 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %64 = select %58#1[%62#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i16>
    %66 = trunci %65#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %67 = xori %55#1, %66 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i8>
    %68 = trunci %67 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i8> to <i1>
    %69 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %70 = andi %68, %69 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %71 = shrui %55#0, %29#1 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i8>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %73 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %74 = cmpi eq, %70, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i1>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %76 = xori %65#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i16>
    %77 = select %75#0[%65#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %78 = shrui %77, %22#1 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i16>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i16>
    %80 = ori %79#1, %19#1 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i16>
    %81 = select %75#1[%79#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %82:3 = fork [3] %81 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i16>
    %83 = trunci %82#2 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %84 = xori %72#1, %83 {handshake.bb = 1 : ui32, handshake.name = "xori6"} : <i8>
    %85 = trunci %84 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i8> to <i1>
    %86 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %87 = andi %85, %86 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %88 = shrui %72#0, %29#0 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i8>
    %89 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %90 = cmpi eq, %87, %89 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %91:2 = fork [2] %90 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %92 = xori %82#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "xori7"} : <i16>
    %93 = select %91#0[%82#0, %92] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %94 = shrui %93, %22#0 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i16>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i16>
    %96 = ori %95#1, %19#0 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i16>
    %97 = select %91#1[%95#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %98 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i4>
    %100 = trunci %99#0 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %101 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = -8 : i4} : <>, <i4>
    %102 = cmpi ult, %99#1, %101 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i4>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult, %falseResult = cond_br %103#1, %88 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    sink %falseResult {handshake.name = "sink0"} : <i8>
    %trueResult_0, %falseResult_1 = cond_br %103#2, %97 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %103#0, %100 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %trueResult_4, %falseResult_5 = cond_br %103#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    sink %falseResult_5 {handshake.name = "sink2"} : <>
    %104 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i16>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %104, %0#1 : <i16>, <>
  }
}

