; ModuleID = '/tmp/bot/tmp/fe_unroll_p4u3tei5/marked.ll'
source_filename = "build/frontend/usqrt/comp/usqrt.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @usqrt(i64 noundef %0) #0 {
  br label %2

2:                                                ; preds = %2, %1
  %.08 = phi i64 [ %0, %1 ], [ %17, %2 ]
  %.017 = phi i64 [ 0, %1 ], [ %.1.1, %2 ]
  %.026 = phi i64 [ 0, %1 ], [ %.13.1, %2 ]
  %.045 = phi i32 [ 0, %1 ], [ %23, %2 ]
  %3 = shl i64 %.026, 2
  %4 = lshr i64 %.08, 30
  %5 = and i64 %4, 3
  %6 = or i64 %3, %5
  %7 = shl i64 %.08, 2
  %8 = shl i64 %.017, 1
  %9 = shl i64 %.017, 2
  %10 = or i64 %9, 1
  %.not = icmp ult i64 %6, %10
  %11 = sub i64 %6, %10
  %12 = or i64 %8, 1
  %.13 = select i1 %.not, i64 %6, i64 %11
  %.1 = select i1 %.not, i64 %8, i64 %12
  %13 = shl i64 %.13, 2
  %14 = lshr i64 %7, 30
  %15 = and i64 %14, 3
  %16 = or i64 %13, %15
  %17 = shl i64 %7, 2
  %18 = shl i64 %.1, 1
  %19 = shl i64 %.1, 2
  %20 = or i64 %19, 1
  %.not.1 = icmp ult i64 %16, %20
  %21 = sub i64 %16, %20
  %22 = or i64 %18, 1
  %.13.1 = select i1 %.not.1, i64 %16, i64 %21
  %.1.1 = select i1 %.not.1, i64 %18, i64 %22
  %23 = add nuw nsw i32 %.045, 2
  %24 = icmp ult i32 %23, 32
  br i1 %24, label %2, label %25, !llvm.loop !6

25:                                               ; preds = %2
  %.01.lcssa = phi i64 [ %.1.1, %2 ]
  %26 = lshr i64 %.01.lcssa, 32
  %27 = xor i64 %.01.lcssa, %26
  %28 = trunc i64 %27 to i32
  ret i32 %28
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
usqrt.exit:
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
