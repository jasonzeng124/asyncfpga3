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
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 8 : i6} : <>, <i6>
    %result, %index = control_merge [%9, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:24 = fork [24] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:8 = fork [8] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:8 = fork [8] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:24 = fork [24] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = shli %16, %32#23 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %34 = shrui %12, %13 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %36 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %38 = extui %37 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %39 = ori %33, %38 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = shli %11#1, %32#22 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %44 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %45 = shli %15#1, %25#23 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %47 = shli %15#0, %32#21 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %48 = ori %47, %25#22 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %50 = cmpi ult, %40#2, %49#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %52 = subi %40#1, %49#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %53 = ori %46#1, %25#21 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %54 = select %51#1[%40#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %55 = select %51#0[%46#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %57 = shli %54, %32#20 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %58 = shrui %43, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %59 = trunci %58 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %60 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %61 = andi %59, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %62 = extui %61 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %63 = ori %57, %62 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %65 = shli %42#1, %32#19 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %67 = trunci %66#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %68 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %69 = shli %56#1, %25#20 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %71 = shli %56#0, %32#18 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %72 = ori %71, %25#19 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %73:2 = fork [2] %72 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %74 = cmpi ult, %64#2, %73#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %76 = subi %64#1, %73#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %77 = ori %70#1, %25#18 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %78 = select %75#1[%64#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %79 = select %75#0[%70#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %81 = shli %78, %32#17 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %82 = shrui %67, %68 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %83 = trunci %82 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %84 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %85 = andi %83, %84 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %86 = extui %85 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %87 = ori %81, %86 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %88:3 = fork [3] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %89 = shli %66#1, %32#16 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %91 = trunci %90#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %92 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %93 = shli %80#1, %25#17 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %95 = shli %80#0, %32#15 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %96 = ori %95, %25#16 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %98 = cmpi ult, %88#2, %97#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %100 = subi %88#1, %97#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %101 = ori %94#1, %25#15 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %102 = select %99#1[%88#0, %100] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %103 = select %99#0[%94#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %105 = shli %102, %32#14 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %106 = shrui %91, %92 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %107 = trunci %106 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %108 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %109 = andi %107, %108 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %110 = extui %109 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %111 = ori %105, %110 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %112:3 = fork [3] %111 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %113 = shli %90#1, %32#13 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %115 = trunci %114#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i64> to <i32>
    %116 = constant %29#4 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 30 : i32} : <>, <i32>
    %117 = shli %104#1, %25#14 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %119 = shli %104#0, %32#12 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %120 = ori %119, %25#13 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i64>
    %122 = cmpi ult, %112#2, %121#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %123:2 = fork [2] %122 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %124 = subi %112#1, %121#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %125 = ori %118#1, %25#12 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %126 = select %123#1[%112#0, %124] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %127 = select %123#0[%118#0, %125] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %128:2 = fork [2] %127 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i64>
    %129 = shli %126, %32#11 {handshake.bb = 1 : ui32, handshake.name = "shli16"} : <i64>
    %130 = shrui %115, %116 {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i32>
    %131 = trunci %130 {handshake.bb = 1 : ui32, handshake.name = "trunci10"} : <i32> to <i2>
    %132 = constant %27#4 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = -1 : i2} : <>, <i2>
    %133 = andi %131, %132 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i2>
    %134 = extui %133 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i2> to <i64>
    %135 = ori %129, %134 {handshake.bb = 1 : ui32, handshake.name = "ori12"} : <i64>
    %136:3 = fork [3] %135 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i64>
    %137 = shli %114#1, %32#10 {handshake.bb = 1 : ui32, handshake.name = "shli17"} : <i64>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i64>
    %139 = trunci %138#0 {handshake.bb = 1 : ui32, handshake.name = "trunci11"} : <i64> to <i32>
    %140 = constant %29#5 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 30 : i32} : <>, <i32>
    %141 = shli %128#1, %25#11 {handshake.bb = 1 : ui32, handshake.name = "shli18"} : <i64>
    %142:2 = fork [2] %141 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i64>
    %143 = shli %128#0, %32#9 {handshake.bb = 1 : ui32, handshake.name = "shli19"} : <i64>
    %144 = ori %143, %25#10 {handshake.bb = 1 : ui32, handshake.name = "ori13"} : <i64>
    %145:2 = fork [2] %144 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i64>
    %146 = cmpi ult, %136#2, %145#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %147:2 = fork [2] %146 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i1>
    %148 = subi %136#1, %145#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i64>
    %149 = ori %142#1, %25#9 {handshake.bb = 1 : ui32, handshake.name = "ori14"} : <i64>
    %150 = select %147#1[%136#0, %148] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i64>
    %151 = select %147#0[%142#0, %149] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i64>
    %152:2 = fork [2] %151 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i64>
    %153 = shli %150, %32#8 {handshake.bb = 1 : ui32, handshake.name = "shli20"} : <i64>
    %154 = shrui %139, %140 {handshake.bb = 1 : ui32, handshake.name = "shrui5"} : <i32>
    %155 = trunci %154 {handshake.bb = 1 : ui32, handshake.name = "trunci12"} : <i32> to <i2>
    %156 = constant %27#5 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = -1 : i2} : <>, <i2>
    %157 = andi %155, %156 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i2>
    %158 = extui %157 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i2> to <i64>
    %159 = ori %153, %158 {handshake.bb = 1 : ui32, handshake.name = "ori15"} : <i64>
    %160:3 = fork [3] %159 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i64>
    %161 = shli %138#1, %32#7 {handshake.bb = 1 : ui32, handshake.name = "shli21"} : <i64>
    %162:2 = fork [2] %161 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i64>
    %163 = trunci %162#0 {handshake.bb = 1 : ui32, handshake.name = "trunci13"} : <i64> to <i32>
    %164 = constant %29#6 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %165 = shli %152#1, %25#8 {handshake.bb = 1 : ui32, handshake.name = "shli22"} : <i64>
    %166:2 = fork [2] %165 {handshake.bb = 1 : ui32, handshake.name = "fork41"} : <i64>
    %167 = shli %152#0, %32#6 {handshake.bb = 1 : ui32, handshake.name = "shli23"} : <i64>
    %168 = ori %167, %25#7 {handshake.bb = 1 : ui32, handshake.name = "ori16"} : <i64>
    %169:2 = fork [2] %168 {handshake.bb = 1 : ui32, handshake.name = "fork42"} : <i64>
    %170 = cmpi ult, %160#2, %169#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %171:2 = fork [2] %170 {handshake.bb = 1 : ui32, handshake.name = "fork43"} : <i1>
    %172 = subi %160#1, %169#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i64>
    %173 = ori %166#1, %25#6 {handshake.bb = 1 : ui32, handshake.name = "ori17"} : <i64>
    %174 = select %171#1[%160#0, %172] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %175 = select %171#0[%166#0, %173] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i64>
    %176:2 = fork [2] %175 {handshake.bb = 1 : ui32, handshake.name = "fork44"} : <i64>
    %177 = shli %174, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli24"} : <i64>
    %178 = shrui %163, %164 {handshake.bb = 1 : ui32, handshake.name = "shrui6"} : <i32>
    %179 = trunci %178 {handshake.bb = 1 : ui32, handshake.name = "trunci14"} : <i32> to <i2>
    %180 = constant %27#6 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = -1 : i2} : <>, <i2>
    %181 = andi %179, %180 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i2>
    %182 = extui %181 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i2> to <i64>
    %183 = ori %177, %182 {handshake.bb = 1 : ui32, handshake.name = "ori18"} : <i64>
    %184:3 = fork [3] %183 {handshake.bb = 1 : ui32, handshake.name = "fork45"} : <i64>
    %185 = shli %162#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli25"} : <i64>
    %186:2 = fork [2] %185 {handshake.bb = 1 : ui32, handshake.name = "fork46"} : <i64>
    %187 = trunci %186#0 {handshake.bb = 1 : ui32, handshake.name = "trunci15"} : <i64> to <i32>
    %188 = constant %29#7 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 30 : i32} : <>, <i32>
    %189 = shli %176#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli26"} : <i64>
    %190:2 = fork [2] %189 {handshake.bb = 1 : ui32, handshake.name = "fork47"} : <i64>
    %191 = shli %176#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli27"} : <i64>
    %192 = ori %191, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori19"} : <i64>
    %193:2 = fork [2] %192 {handshake.bb = 1 : ui32, handshake.name = "fork48"} : <i64>
    %194 = cmpi ult, %184#2, %193#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %195:2 = fork [2] %194 {handshake.bb = 1 : ui32, handshake.name = "fork49"} : <i1>
    %196 = subi %184#1, %193#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i64>
    %197 = ori %190#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori20"} : <i64>
    %198 = select %195#1[%184#0, %196] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i64>
    %199 = select %195#0[%190#0, %197] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %200:2 = fork [2] %199 {handshake.bb = 1 : ui32, handshake.name = "fork50"} : <i64>
    %201 = shli %198, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli28"} : <i64>
    %202 = shrui %187, %188 {handshake.bb = 1 : ui32, handshake.name = "shrui7"} : <i32>
    %203 = trunci %202 {handshake.bb = 1 : ui32, handshake.name = "trunci16"} : <i32> to <i2>
    %204 = constant %27#7 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -1 : i2} : <>, <i2>
    %205 = andi %203, %204 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i2>
    %206 = extui %205 {handshake.bb = 1 : ui32, handshake.name = "extui10"} : <i2> to <i64>
    %207 = ori %201, %206 {handshake.bb = 1 : ui32, handshake.name = "ori21"} : <i64>
    %208:3 = fork [3] %207 {handshake.bb = 1 : ui32, handshake.name = "fork51"} : <i64>
    %209 = shli %186#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli29"} : <i64>
    %210 = shli %200#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli30"} : <i64>
    %211:2 = fork [2] %210 {handshake.bb = 1 : ui32, handshake.name = "fork52"} : <i64>
    %212 = shli %200#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli31"} : <i64>
    %213 = ori %212, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori22"} : <i64>
    %214:2 = fork [2] %213 {handshake.bb = 1 : ui32, handshake.name = "fork53"} : <i64>
    %215 = cmpi ult, %208#2, %214#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %216:2 = fork [2] %215 {handshake.bb = 1 : ui32, handshake.name = "fork54"} : <i1>
    %217 = subi %208#1, %214#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i64>
    %218 = ori %211#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori23"} : <i64>
    %219 = select %216#1[%208#0, %217] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i64>
    %220 = select %216#0[%211#0, %218] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i64>
    %221 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %222:2 = fork [2] %221 {handshake.bb = 1 : ui32, handshake.name = "fork55"} : <i6>
    %223 = trunci %222#0 {handshake.bb = 1 : ui32, handshake.name = "trunci17"} : <i6> to <i5>
    %224 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant28", value = -32 : i6} : <>, <i6>
    %225 = cmpi ult, %222#1, %224 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i6>
    %226:5 = fork [5] %225 {handshake.bb = 1 : ui32, handshake.name = "fork56"} : <i1>
    %trueResult, %falseResult = cond_br %226#1, %209 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %226#2, %220 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %226#3, %219 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %226#0, %223 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %226#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %227 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %228:2 = fork [2] %227 {handshake.bb = 2 : ui32, handshake.name = "fork57"} : <i64>
    %229 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %230 = constant %229 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %231 = shrui %228#1, %230 {handshake.bb = 2 : ui32, handshake.name = "shrui8"} : <i64>
    %232 = xori %228#0, %231 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %233 = trunci %232 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %233, %0#2 : <i32>, <>
  }
}

