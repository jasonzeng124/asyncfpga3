; ModuleID = '/tmp/bot/tmp/ifconv/fe_ifconv_94cf2_07/out.ll'
source_filename = "build/frontend/test_loop_free/comp/test_loop_free.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @test_loop_free(i32 noundef %bdci.0, i32 noundef %bdci.1, i32 noundef %bdci.2, i32 noundef %bdci.3) #0 {
bdci.4:
  %bdci.5 = icmp sgt i32 %bdci.0, 0
  %bdci.7 = add nsw i32 %bdci.1, %bdci.2
  %bdci.8 = add nsw i32 %bdci.7, %bdci.3
  %bdci.10 = icmp slt i32 %bdci.1, 0
  %bdci.11 = add nsw i32 %bdci.0, %bdci.3
  %spec.select = select i1 %bdci.10, i32 %bdci.11, i32 %bdci.0
  %.0 = select i1 %bdci.5, i32 %bdci.8, i32 %spec.select
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
test_loop_free.exit:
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
