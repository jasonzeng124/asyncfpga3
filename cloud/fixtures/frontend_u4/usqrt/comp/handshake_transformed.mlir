module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i64>
    %2 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %3 = br %2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %4 = extui %3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %5:2 = fork [2] %4 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %6 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %7 = br %6 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %9 = br %0#3 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %10 = mux %20#1 [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %13 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %14 = mux %20#2 [%5#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %20#3 [%5#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %20#0 [%8, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%9, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:12 = fork [12] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:12 = fork [12] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = shli %16, %32#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %34 = shrui %12, %13 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %36 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %38 = extui %37 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %39 = ori %33, %38 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = shli %11#1, %32#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %44 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %45 = shli %15#1, %25#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %47 = shli %15#0, %32#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %48 = ori %47, %25#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %50 = cmpi ult, %40#2, %49#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %52 = subi %40#1, %49#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %53 = ori %46#1, %25#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %54 = select %51#1[%40#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %55 = select %51#0[%46#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %57 = shli %54, %32#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %58 = shrui %43, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %59 = trunci %58 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %60 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %61 = andi %59, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %62 = extui %61 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %63 = ori %57, %62 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %65 = shli %42#1, %32#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %68 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %69 = shli %56#1, %25#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %71 = shli %56#0, %32#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %72 = ori %71, %25#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %73:2 = fork [2] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %74 = cmpi ult, %64#2, %73#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %76 = subi %64#1, %73#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %77 = ori %70#1, %25#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %78 = select %75#1[%64#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %79 = select %75#0[%70#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %81 = shli %78, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %82 = shrui %67, %68 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %83 = trunci %82 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %84 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %85 = andi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %86 = extui %85 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %87 = ori %81, %86 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %89 = shli %66#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %91 = trunci %90#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %92 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %93 = shli %80#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %95 = shli %80#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %96 = ori %95, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %98 = cmpi ult, %88#2, %97#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %100 = subi %88#1, %97#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %101 = ori %94#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %102 = select %99#1[%88#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %103 = select %99#0[%94#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %105 = shli %102, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %106 = shrui %91, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %107 = trunci %106 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %108 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %109 = andi %107, %108 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %110 = extui %109 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %111 = ori %105, %110 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %113 = shli %90#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %114 = shli %104#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %116 = shli %104#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %117 = ori %116, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %119 = cmpi ult, %112#2, %118#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %121 = subi %112#1, %118#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %122 = ori %115#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %123 = select %120#1[%112#0, %121] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %124 = select %120#0[%115#0, %122] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %125 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %127 = trunci %126#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %128 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %129 = cmpi ult, %126#1, %128 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %130:5 = fork [5] %129 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %130#1, %113 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %130#2, %124 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %130#3, %123 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %130#0, %127 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %130#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %131 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %132:2 = fork [2] %131 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %133 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %134 = constant %133 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %135 = shrui %132#1, %134 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %136 = xori %132#0, %135 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %137, %0#2 : <i32>, <>
  }
}

