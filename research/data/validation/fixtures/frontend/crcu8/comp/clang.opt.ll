; ModuleID = '/tmp/bot/tmp/fe_unroll_2habwphx/marked.ll'
source_filename = "build/frontend/crcu8/comp/crcu8.c"


; Function Attrs: nounwind uwtable
define dso_local zeroext i16 @crcu8(i8 noundef zeroext %0, i16 noundef zeroext %1) #0 {
  br label %3

3:                                                ; preds = %3, %2
  %.07 = phi i8 [ %0, %2 ], [ %14, %3 ]
  %.016 = phi i16 [ %1, %2 ], [ %.2.1, %3 ]
  %.025 = phi i8 [ 0, %2 ], [ %18, %3 ]
  %4 = trunc i16 %.016 to i8
  %5 = xor i8 %.07, %4
  %6 = and i8 %5, 1
  %7 = lshr i8 %.07, 1
  %.not = icmp eq i8 %6, 0
  %8 = xor i16 %.016, 16386
  %.1 = select i1 %.not, i16 %.016, i16 %8
  %9 = lshr i16 %.1, 1
  %10 = or i16 %9, -32768
  %.2 = select i1 %.not, i16 %9, i16 %10
  %11 = trunc i16 %.2 to i8
  %12 = xor i8 %7, %11
  %13 = and i8 %12, 1
  %14 = lshr i8 %7, 1
  %.not.1 = icmp eq i8 %13, 0
  %15 = xor i16 %.2, 16386
  %.1.1 = select i1 %.not.1, i16 %.2, i16 %15
  %16 = lshr i16 %.1.1, 1
  %17 = or i16 %16, -32768
  %.2.1 = select i1 %.not.1, i16 %16, i16 %17
  %18 = add nuw nsw i8 %.025, 2
  %19 = icmp ult i8 %18, 8
  br i1 %19, label %3, label %20, !llvm.loop !6

20:                                               ; preds = %3
  %.01.lcssa = phi i16 [ %.2.1, %3 ]
  ret i16 %.01.lcssa
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
crcu8.exit:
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
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.mustprogress"}
!8 = !{!"llvm.loop.unroll.disable"}
