; ModuleID = '/tmp/bot/tmp/ifconv/fe_ifconv_mrxltffk/out.ll'
source_filename = "build/frontend/cmpchain/comp/cmpchain.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @cmpchain(i32 noundef %bdci.0, i32 noundef %bdci.1) #0 {
bdci.2:
  %bdci.3 = icmp eq i32 %bdci.0, %bdci.1
  %.lobit3 = and i32 %bdci.0, %bdci.1
  %.not = icmp sgt i32 %.lobit3, -1
  %bdci.6 = icmp slt i32 %bdci.0, %bdci.1
  %bdci.8 = icmp ugt i32 %bdci.0, %bdci.1
  %bdci.10 = icmp sgt i32 %bdci.0, 999999
  %bdci.11 = icmp ult i32 %bdci.0, 256
  %. = select i1 %bdci.11, i32 1610612736, i32 1879048192
  %.1 = select i1 %bdci.10, i32 1342177280, i32 %.
  %bdcis0..5 = select i1 %bdci.8, i32 1073741824, i32 %.1
  %bdcis1..5 = select i1 %bdci.6, i32 805306368, i32 %bdcis0..5
  %bdcis2..5 = select i1 %.not, i32 %bdcis1..5, i32 536870912
  %.5 = select i1 %bdci.3, i32 268435456, i32 %bdcis2..5
  %bdci.13 = sub i32 %bdci.0, %bdci.1
  %bdci.14 = xor i32 %.5, %bdci.13
  ret i32 %bdci.14
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
cmpchain.exit:
  ret i32 0
}

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 18.0.0 (git@github.com:EPFL-LAP/llvm-project.git b06546b8f001a888f346b38b9f3ae0da11efbff2)"}
