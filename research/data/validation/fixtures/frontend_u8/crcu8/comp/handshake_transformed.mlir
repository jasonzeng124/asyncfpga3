module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <i16>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i8>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3:9 = fork [9] %2 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <>
    %4 = constant %3#8 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i8} : <>, <i8>
    %5:7 = fork [7] %4 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i8>
    %6 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %7:8 = fork [8] %6 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <>
    %8 = source {handshake.bb = 0 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 16386 : i16} : <>, <i16>
    %10:8 = fork [8] %9 {handshake.bb = 0 : ui32, handshake.name = "fork5"} : <i16>
    %11 = source {handshake.bb = 0 : ui32, handshake.name = "source3"} : <>
    %12 = constant %11 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 1 : i16} : <>, <i16>
    %13:8 = fork [8] %12 {handshake.bb = 0 : ui32, handshake.name = "fork6"} : <i16>
    %14 = source {handshake.bb = 0 : ui32, handshake.name = "source4"} : <>
    %15 = constant %14 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = -32768 : i16} : <>, <i16>
    %16:8 = fork [8] %15 {handshake.bb = 0 : ui32, handshake.name = "fork7"} : <i16>
    %17 = trunci %0#2 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %18 = xori %1#1, %17 {handshake.bb = 0 : ui32, handshake.name = "xori0"} : <i8>
    %19 = trunci %18 {handshake.bb = 0 : ui32, handshake.name = "trunci8"} : <i8> to <i1>
    %20 = constant %3#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %21 = andi %19, %20 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i1>
    %22 = shrui %1#0, %5#6 {handshake.bb = 0 : ui32, handshake.name = "shrui0"} : <i8>
    %23:2 = fork [2] %22 {handshake.bb = 0 : ui32, handshake.name = "fork8"} : <i8>
    %24 = constant %7#0 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %25 = cmpi eq, %21, %24 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i1>
    %26:2 = fork [2] %25 {handshake.bb = 0 : ui32, handshake.name = "fork9"} : <i1>
    %27 = xori %0#1, %10#7 {handshake.bb = 0 : ui32, handshake.name = "xori1"} : <i16>
    %28 = select %26#0[%0#0, %27] {handshake.bb = 0 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %29 = shrui %28, %13#7 {handshake.bb = 0 : ui32, handshake.name = "shrui1"} : <i16>
    %30:2 = fork [2] %29 {handshake.bb = 0 : ui32, handshake.name = "fork10"} : <i16>
    %31 = ori %30#1, %16#7 {handshake.bb = 0 : ui32, handshake.name = "ori0"} : <i16>
    %32 = select %26#1[%30#0, %31] {handshake.bb = 0 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %33:3 = fork [3] %32 {handshake.bb = 0 : ui32, handshake.name = "fork11"} : <i16>
    %34 = trunci %33#2 {handshake.bb = 0 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %35 = xori %23#1, %34 {handshake.bb = 0 : ui32, handshake.name = "xori2"} : <i8>
    %36 = trunci %35 {handshake.bb = 0 : ui32, handshake.name = "trunci9"} : <i8> to <i1>
    %37 = constant %3#1 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = true} : <>, <i1>
    %38 = andi %36, %37 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i1>
    %39 = shrui %23#0, %5#5 {handshake.bb = 0 : ui32, handshake.name = "shrui2"} : <i8>
    %40:2 = fork [2] %39 {handshake.bb = 0 : ui32, handshake.name = "fork12"} : <i8>
    %41 = constant %7#1 {handshake.bb = 0 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %42 = cmpi eq, %38, %41 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i1>
    %43:2 = fork [2] %42 {handshake.bb = 0 : ui32, handshake.name = "fork13"} : <i1>
    %44 = xori %33#1, %10#6 {handshake.bb = 0 : ui32, handshake.name = "xori3"} : <i16>
    %45 = select %43#0[%33#0, %44] {handshake.bb = 0 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %46 = shrui %45, %13#6 {handshake.bb = 0 : ui32, handshake.name = "shrui3"} : <i16>
    %47:2 = fork [2] %46 {handshake.bb = 0 : ui32, handshake.name = "fork14"} : <i16>
    %48 = ori %47#1, %16#6 {handshake.bb = 0 : ui32, handshake.name = "ori1"} : <i16>
    %49 = select %43#1[%47#0, %48] {handshake.bb = 0 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %50:3 = fork [3] %49 {handshake.bb = 0 : ui32, handshake.name = "fork15"} : <i16>
    %51 = trunci %50#2 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i16> to <i8>
    %52 = xori %40#1, %51 {handshake.bb = 0 : ui32, handshake.name = "xori4"} : <i8>
    %53 = trunci %52 {handshake.bb = 0 : ui32, handshake.name = "trunci10"} : <i8> to <i1>
    %54 = constant %3#2 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %55 = andi %53, %54 {handshake.bb = 0 : ui32, handshake.name = "andi2"} : <i1>
    %56 = shrui %40#0, %5#4 {handshake.bb = 0 : ui32, handshake.name = "shrui4"} : <i8>
    %57:2 = fork [2] %56 {handshake.bb = 0 : ui32, handshake.name = "fork16"} : <i8>
    %58 = constant %7#2 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %59 = cmpi eq, %55, %58 {handshake.bb = 0 : ui32, handshake.name = "cmpi2"} : <i1>
    %60:2 = fork [2] %59 {handshake.bb = 0 : ui32, handshake.name = "fork17"} : <i1>
    %61 = xori %50#1, %10#5 {handshake.bb = 0 : ui32, handshake.name = "xori5"} : <i16>
    %62 = select %60#0[%50#0, %61] {handshake.bb = 0 : ui32, handshake.name = "select4"} : <i1>, <i16>
    %63 = shrui %62, %13#5 {handshake.bb = 0 : ui32, handshake.name = "shrui5"} : <i16>
    %64:2 = fork [2] %63 {handshake.bb = 0 : ui32, handshake.name = "fork18"} : <i16>
    %65 = ori %64#1, %16#5 {handshake.bb = 0 : ui32, handshake.name = "ori2"} : <i16>
    %66 = select %60#1[%64#0, %65] {handshake.bb = 0 : ui32, handshake.name = "select5"} : <i1>, <i16>
    %67:3 = fork [3] %66 {handshake.bb = 0 : ui32, handshake.name = "fork19"} : <i16>
    %68 = trunci %67#2 {handshake.bb = 0 : ui32, handshake.name = "trunci3"} : <i16> to <i8>
    %69 = xori %57#1, %68 {handshake.bb = 0 : ui32, handshake.name = "xori6"} : <i8>
    %70 = trunci %69 {handshake.bb = 0 : ui32, handshake.name = "trunci11"} : <i8> to <i1>
    %71 = constant %3#3 {handshake.bb = 0 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %72 = andi %70, %71 {handshake.bb = 0 : ui32, handshake.name = "andi3"} : <i1>
    %73 = shrui %57#0, %5#3 {handshake.bb = 0 : ui32, handshake.name = "shrui6"} : <i8>
    %74:2 = fork [2] %73 {handshake.bb = 0 : ui32, handshake.name = "fork20"} : <i8>
    %75 = constant %7#3 {handshake.bb = 0 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %76 = cmpi eq, %72, %75 {handshake.bb = 0 : ui32, handshake.name = "cmpi3"} : <i1>
    %77:2 = fork [2] %76 {handshake.bb = 0 : ui32, handshake.name = "fork21"} : <i1>
    %78 = xori %67#1, %10#4 {handshake.bb = 0 : ui32, handshake.name = "xori7"} : <i16>
    %79 = select %77#0[%67#0, %78] {handshake.bb = 0 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %80 = shrui %79, %13#4 {handshake.bb = 0 : ui32, handshake.name = "shrui7"} : <i16>
    %81:2 = fork [2] %80 {handshake.bb = 0 : ui32, handshake.name = "fork22"} : <i16>
    %82 = ori %81#1, %16#4 {handshake.bb = 0 : ui32, handshake.name = "ori3"} : <i16>
    %83 = select %77#1[%81#0, %82] {handshake.bb = 0 : ui32, handshake.name = "select7"} : <i1>, <i16>
    %84:3 = fork [3] %83 {handshake.bb = 0 : ui32, handshake.name = "fork23"} : <i16>
    %85 = trunci %84#2 {handshake.bb = 0 : ui32, handshake.name = "trunci4"} : <i16> to <i8>
    %86 = xori %74#1, %85 {handshake.bb = 0 : ui32, handshake.name = "xori8"} : <i8>
    %87 = trunci %86 {handshake.bb = 0 : ui32, handshake.name = "trunci12"} : <i8> to <i1>
    %88 = constant %3#4 {handshake.bb = 0 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %89 = andi %87, %88 {handshake.bb = 0 : ui32, handshake.name = "andi4"} : <i1>
    %90 = shrui %74#0, %5#2 {handshake.bb = 0 : ui32, handshake.name = "shrui8"} : <i8>
    %91:2 = fork [2] %90 {handshake.bb = 0 : ui32, handshake.name = "fork24"} : <i8>
    %92 = constant %7#4 {handshake.bb = 0 : ui32, handshake.name = "constant14", value = false} : <>, <i1>
    %93 = cmpi eq, %89, %92 {handshake.bb = 0 : ui32, handshake.name = "cmpi4"} : <i1>
    %94:2 = fork [2] %93 {handshake.bb = 0 : ui32, handshake.name = "fork25"} : <i1>
    %95 = xori %84#1, %10#3 {handshake.bb = 0 : ui32, handshake.name = "xori9"} : <i16>
    %96 = select %94#0[%84#0, %95] {handshake.bb = 0 : ui32, handshake.name = "select8"} : <i1>, <i16>
    %97 = shrui %96, %13#3 {handshake.bb = 0 : ui32, handshake.name = "shrui9"} : <i16>
    %98:2 = fork [2] %97 {handshake.bb = 0 : ui32, handshake.name = "fork26"} : <i16>
    %99 = ori %98#1, %16#3 {handshake.bb = 0 : ui32, handshake.name = "ori4"} : <i16>
    %100 = select %94#1[%98#0, %99] {handshake.bb = 0 : ui32, handshake.name = "select9"} : <i1>, <i16>
    %101:3 = fork [3] %100 {handshake.bb = 0 : ui32, handshake.name = "fork27"} : <i16>
    %102 = trunci %101#2 {handshake.bb = 0 : ui32, handshake.name = "trunci5"} : <i16> to <i8>
    %103 = xori %91#1, %102 {handshake.bb = 0 : ui32, handshake.name = "xori10"} : <i8>
    %104 = trunci %103 {handshake.bb = 0 : ui32, handshake.name = "trunci13"} : <i8> to <i1>
    %105 = constant %3#5 {handshake.bb = 0 : ui32, handshake.name = "constant15", value = true} : <>, <i1>
    %106 = andi %104, %105 {handshake.bb = 0 : ui32, handshake.name = "andi5"} : <i1>
    %107 = shrui %91#0, %5#1 {handshake.bb = 0 : ui32, handshake.name = "shrui10"} : <i8>
    %108:2 = fork [2] %107 {handshake.bb = 0 : ui32, handshake.name = "fork28"} : <i8>
    %109 = constant %7#5 {handshake.bb = 0 : ui32, handshake.name = "constant16", value = false} : <>, <i1>
    %110 = cmpi eq, %106, %109 {handshake.bb = 0 : ui32, handshake.name = "cmpi5"} : <i1>
    %111:2 = fork [2] %110 {handshake.bb = 0 : ui32, handshake.name = "fork29"} : <i1>
    %112 = xori %101#1, %10#2 {handshake.bb = 0 : ui32, handshake.name = "xori11"} : <i16>
    %113 = select %111#0[%101#0, %112] {handshake.bb = 0 : ui32, handshake.name = "select10"} : <i1>, <i16>
    %114 = shrui %113, %13#2 {handshake.bb = 0 : ui32, handshake.name = "shrui11"} : <i16>
    %115:2 = fork [2] %114 {handshake.bb = 0 : ui32, handshake.name = "fork30"} : <i16>
    %116 = ori %115#1, %16#2 {handshake.bb = 0 : ui32, handshake.name = "ori5"} : <i16>
    %117 = select %111#1[%115#0, %116] {handshake.bb = 0 : ui32, handshake.name = "select11"} : <i1>, <i16>
    %118:3 = fork [3] %117 {handshake.bb = 0 : ui32, handshake.name = "fork31"} : <i16>
    %119 = trunci %118#2 {handshake.bb = 0 : ui32, handshake.name = "trunci6"} : <i16> to <i8>
    %120 = xori %108#1, %119 {handshake.bb = 0 : ui32, handshake.name = "xori12"} : <i8>
    %121 = trunci %120 {handshake.bb = 0 : ui32, handshake.name = "trunci14"} : <i8> to <i1>
    %122 = constant %3#6 {handshake.bb = 0 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %123 = andi %121, %122 {handshake.bb = 0 : ui32, handshake.name = "andi6"} : <i1>
    %124 = shrui %108#0, %5#0 {handshake.bb = 0 : ui32, handshake.name = "shrui12"} : <i8>
    %125 = constant %7#6 {handshake.bb = 0 : ui32, handshake.name = "constant18", value = false} : <>, <i1>
    %126 = cmpi eq, %123, %125 {handshake.bb = 0 : ui32, handshake.name = "cmpi6"} : <i1>
    %127:2 = fork [2] %126 {handshake.bb = 0 : ui32, handshake.name = "fork32"} : <i1>
    %128 = xori %118#1, %10#1 {handshake.bb = 0 : ui32, handshake.name = "xori13"} : <i16>
    %129 = select %127#0[%118#0, %128] {handshake.bb = 0 : ui32, handshake.name = "select12"} : <i1>, <i16>
    %130 = shrui %129, %13#1 {handshake.bb = 0 : ui32, handshake.name = "shrui13"} : <i16>
    %131:2 = fork [2] %130 {handshake.bb = 0 : ui32, handshake.name = "fork33"} : <i16>
    %132 = ori %131#1, %16#1 {handshake.bb = 0 : ui32, handshake.name = "ori6"} : <i16>
    %133 = select %127#1[%131#0, %132] {handshake.bb = 0 : ui32, handshake.name = "select13"} : <i1>, <i16>
    %134:3 = fork [3] %133 {handshake.bb = 0 : ui32, handshake.name = "fork34"} : <i16>
    %135 = trunci %134#2 {handshake.bb = 0 : ui32, handshake.name = "trunci7"} : <i16> to <i8>
    %136 = xori %124, %135 {handshake.bb = 0 : ui32, handshake.name = "xori14"} : <i8>
    %137 = trunci %136 {handshake.bb = 0 : ui32, handshake.name = "trunci15"} : <i8> to <i1>
    %138 = constant %3#7 {handshake.bb = 0 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %139 = andi %137, %138 {handshake.bb = 0 : ui32, handshake.name = "andi7"} : <i1>
    %140 = constant %7#7 {handshake.bb = 0 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %141 = cmpi eq, %139, %140 {handshake.bb = 0 : ui32, handshake.name = "cmpi7"} : <i1>
    %142:2 = fork [2] %141 {handshake.bb = 0 : ui32, handshake.name = "fork35"} : <i1>
    %143 = xori %134#1, %10#0 {handshake.bb = 0 : ui32, handshake.name = "xori15"} : <i16>
    %144 = select %142#0[%134#0, %143] {handshake.bb = 0 : ui32, handshake.name = "select14"} : <i1>, <i16>
    %145 = shrui %144, %13#0 {handshake.bb = 0 : ui32, handshake.name = "shrui14"} : <i16>
    %146:2 = fork [2] %145 {handshake.bb = 0 : ui32, handshake.name = "fork36"} : <i16>
    %147 = ori %146#1, %16#0 {handshake.bb = 0 : ui32, handshake.name = "ori7"} : <i16>
    %148 = select %142#1[%146#0, %147] {handshake.bb = 0 : ui32, handshake.name = "select15"} : <i1>, <i16>
    end {handshake.bb = 0 : ui32, handshake.name = "end0"} %148, %arg2 : <i16>, <>
  }
}

