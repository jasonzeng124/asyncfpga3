; ModuleID = 'build/frontend/xbingcd/comp/clang.opt.ll'
source_filename = "build/frontend/xbingcd/comp/xbingcd.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @xbingcd(i64 noundef %0, i64 noundef %1) #0 {
  %.not4 = icmp eq i64 %0, 0
  br i1 %.not4, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %15, %2
  %.07 = phi i64 [ %16, %15 ], [ %0, %2 ]
  %.016 = phi i64 [ %.1, %15 ], [ 0, %2 ]
  %.025 = phi i64 [ %.13, %15 ], [ 1, %2 ]
  %3 = and i64 %.025, 1
  %4 = icmp eq i64 %3, 0
  br i1 %4, label %5, label %8

5:                                                ; preds = %.lr.ph
  %6 = lshr i64 %.025, 1
  %7 = lshr i64 %.016, 1
  br label %15

8:                                                ; preds = %.lr.ph
  %9 = xor i64 %.025, %1
  %10 = lshr i64 %9, 1
  %11 = and i64 %.025, %1
  %12 = add i64 %10, %11
  %13 = lshr i64 %.016, 1
  %14 = add i64 %13, %0
  br label %15

15:                                               ; preds = %8, %5
  %.13 = phi i64 [ %6, %5 ], [ %12, %8 ]
  %.1 = phi i64 [ %7, %5 ], [ %14, %8 ]
  %16 = lshr i64 %.07, 1
  %.not = icmp eq i64 %16, 0
  br i1 %.not, label %._crit_edge, label %.lr.ph, !llvm.loop !6

._crit_edge:                                      ; preds = %15, %2
  %.02.lcssa = phi i64 [ 1, %2 ], [ %.13, %15 ]
  %.01.lcssa = phi i64 [ 0, %2 ], [ %.1, %15 ]
  %17 = xor i64 %.02.lcssa, %.01.lcssa
  %18 = lshr i64 %17, 32
  %19 = xor i64 %.01.lcssa, %18
  %20 = xor i64 %19, %.02.lcssa
  %21 = trunc i64 %20 to i32
  ret i32 %21
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
.lr.ph.i.preheader:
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
