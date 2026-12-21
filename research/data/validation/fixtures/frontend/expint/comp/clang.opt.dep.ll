; ModuleID = 'build/frontend/expint/comp/clang.opt.ll'
source_filename = "build/frontend/expint/comp/expint.c"

; Function Attrs: nounwind uwtable
define dso_local i64 @foo(i64 noundef %0) #0 {
  %2 = add i64 %0, 8
  %3 = mul i64 %2, %0
  %4 = sub nsw i64 4, %0
  %5 = shl i64 %3, %4
  ret i64 %5
}

; Function Attrs: nounwind uwtable
define dso_local i32 @expint(i32 noundef %0, i64 noundef %1) #0 {
  %3 = add nsw i32 %0, -1
  %4 = icmp sgt i64 %1, 1
  br i1 %4, label %5, label %32

5:                                                ; preds = %2
  %6 = sext i32 %0 to i64
  %7 = add nsw i64 %6, %1
  br label %10

8:                                                ; preds = %10
  %.010 = phi i64 [ %18, %10 ]
  %.09.off0 = phi i32 [ %extract.t, %10 ]
  %.08 = phi i64 [ %15, %10 ]
  %.06 = phi i64 [ %23, %10 ]
  %.03 = phi i32 [ %25, %10 ]
  %9 = icmp ult i32 %.03, 101
  br i1 %9, label %10, label %.loopexit, !llvm.loop !6

10:                                               ; preds = %8, %5
  %.0325 = phi i32 [ 1, %5 ], [ %.03, %8 ]
  %.0624 = phi i64 [ 30000000, %5 ], [ %.06, %8 ]
  %.0823 = phi i64 [ %7, %5 ], [ %.08, %8 ]
  %.09.off022 = phi i32 [ 2000000, %5 ], [ %.09.off0, %8 ]
  %.01021 = phi i64 [ 30000000, %5 ], [ %.010, %8 ]
  %11 = add nsw i32 %3, %.0325
  %12 = mul i32 %.0325, %11
  %13 = sub i32 0, %12
  %14 = sext i32 %13 to i64
  %15 = add nsw i64 %.0823, 2
  %16 = mul nsw i64 %.01021, %14
  %17 = add nsw i64 %16, %15
  %18 = mul nsw i64 %17, 10
  %19 = sdiv i32 %13, %.09.off022
  %20 = sext i32 %19 to i64
  %21 = add nsw i64 %15, %20
  %22 = mul nsw i64 %21, %18
  %23 = mul nsw i64 %.0624, %22
  %24 = icmp slt i64 %22, 10000
  %25 = add nuw nsw i32 %.0325, 1
  %extract.t = trunc i64 %21 to i32
  br i1 %24, label %26, label %8

26:                                               ; preds = %10
  %.lcssa = phi i64 [ %23, %10 ]
  %27 = mul i64 %.lcssa, %1
  %28 = sub i64 0, %27
  %29 = lshr i64 %28, 32
  %30 = xor i64 %29, %28
  %31 = trunc i64 %30 to i32
  br label %64

32:                                               ; preds = %2
  %.not = icmp eq i32 %3, 0
  %33 = select i1 %.not, i32 1000, i32 2
  %34 = zext i32 %33 to i64
  %35 = trunc i64 %1 to i32
  %36 = sub i32 0, %35
  br label %37

37:                                               ; preds = %57, %32
  %.0120 = phi i64 [ %34, %32 ], [ %58, %57 ]
  %.1419 = phi i32 [ 1, %32 ], [ %59, %57 ]
  %.0718 = phi i64 [ 1, %32 ], [ %40, %57 ]
  %38 = sdiv i32 %36, %.1419
  %39 = sext i32 %38 to i64
  %40 = mul nsw i64 %.0718, %39
  %.not12 = icmp eq i32 %.1419, %3
  br i1 %.not12, label %.preheader, label %41

.preheader:                                       ; preds = %37
  %.not13.not15 = icmp slt i32 1, %0
  br i1 %.not13.not15, label %.lr.ph, label %._crit_edge

41:                                               ; preds = %37
  %42 = trunc i64 %40 to i32
  %43 = sub i32 0, %42
  %44 = sub nsw i32 %.1419, %3
  %45 = sdiv i32 %43, %44
  %46 = sext i32 %45 to i64
  br label %57

.lr.ph:                                           ; preds = %.lr.ph, %.preheader
  %.0217 = phi i64 [ %49, %.lr.ph ], [ 255, %.preheader ]
  %.0516 = phi i32 [ %50, %.lr.ph ], [ 1, %.preheader ]
  %47 = add nsw i32 %.0516, %3
  %48 = sext i32 %47 to i64
  %49 = add nsw i64 %.0217, %48
  %50 = add nuw nsw i32 %.0516, 1
  %.not13.not = icmp slt i32 %50, %0
  br i1 %.not13.not, label %.lr.ph, label %._crit_edge, !llvm.loop !8

._crit_edge:                                      ; preds = %.lr.ph, %.preheader
  %.02.lcssa = phi i64 [ 255, %.preheader ], [ %49, %.lr.ph ]
  %51 = add i64 %1, 8
  %52 = mul i64 %51, %1
  %53 = sub nsw i64 4, %1
  %54 = shl i64 %52, %53
  %55 = mul nsw i64 %40, %54
  %56 = add nsw i64 %.02.lcssa, %55
  br label %57

57:                                               ; preds = %._crit_edge, %41
  %.011 = phi i64 [ %46, %41 ], [ %56, %._crit_edge ]
  %58 = add nsw i64 %.0120, %.011
  %59 = add nuw nsw i32 %.1419, 1
  %60 = icmp ult i32 %59, 101
  br i1 %60, label %37, label %.loopexit, !llvm.loop !9

.loopexit:                                        ; preds = %57, %8
  %.1 = phi i64 [ undef, %8 ], [ %58, %57 ]
  %61 = lshr i64 %.1, 32
  %62 = xor i64 %.1, %61
  %63 = trunc i64 %62 to i32
  br label %64

64:                                               ; preds = %.loopexit, %26
  %.0 = phi i32 [ %31, %26 ], [ %63, %.loopexit ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = call i32 @expint(i32 noundef 50, i64 noundef 1)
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
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
