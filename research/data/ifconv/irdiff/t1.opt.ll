; ModuleID = 't1.ll'
source_filename = "t1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind uwtable
define dso_local void @t1(ptr noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %2, %26
  %.0115 = phi i32 [ 0, %2 ], [ %.2, %26 ]
  %.0214 = phi i32 [ 0, %2 ], [ %.24, %26 ]
  %.0513 = phi i32 [ 0, %2 ], [ %.27, %26 ]
  %.0812 = phi i32 [ 0, %2 ], [ %.19, %26 ]
  %indvars.iv11 = phi i64 [ 0, %2 ], [ %indvars.iv.next, %26 ]
  %4 = getelementptr inbounds i32, ptr %0, i64 %indvars.iv11
  %5 = load i32, ptr %4, align 4
  %6 = icmp sgt i32 %5, -1
  br i1 %6, label %7, label %21

7:                                                ; preds = %3
  %8 = getelementptr inbounds i32, ptr %0, i64 %indvars.iv11
  %9 = load i32, ptr %8, align 4
  %10 = icmp sgt i32 %9, 5
  br i1 %10, label %11, label %16

11:                                               ; preds = %7
  %12 = getelementptr inbounds i32, ptr %0, i64 %indvars.iv11
  %13 = load i32, ptr %12, align 4
  %14 = add nsw i32 %.0214, %13
  %15 = add nsw i32 %.0513, 1
  br label %26

16:                                               ; preds = %7
  %17 = getelementptr inbounds i32, ptr %0, i64 %indvars.iv11
  %18 = load i32, ptr %17, align 4
  %19 = sub nsw i32 %.0214, %18
  %20 = add nsw i32 %.0115, 1
  br label %26

21:                                               ; preds = %3
  %22 = getelementptr inbounds i32, ptr %0, i64 %indvars.iv11
  %23 = load i32, ptr %22, align 4
  %24 = add nsw i32 %.0812, %23
  %25 = add nsw i32 %.0115, 2
  br label %26

26:                                               ; preds = %21, %16, %11
  %.19 = phi i32 [ %24, %21 ], [ %.0812, %16 ], [ %.0812, %11 ]
  %.27 = phi i32 [ %.0513, %21 ], [ %15, %11 ], [ %.0513, %16 ]
  %.24 = phi i32 [ %.0214, %21 ], [ %14, %11 ], [ %19, %16 ]
  %.2 = phi i32 [ %25, %21 ], [ %.0115, %11 ], [ %20, %16 ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv11, 1
  %exitcond = icmp ne i64 %indvars.iv.next, 20
  br i1 %exitcond, label %3, label %27, !llvm.loop !6

27:                                               ; preds = %26
  %.08.lcssa = phi i32 [ %.19, %26 ]
  %.05.lcssa = phi i32 [ %.27, %26 ]
  %.02.lcssa = phi i32 [ %.24, %26 ]
  %.01.lcssa = phi i32 [ %.2, %26 ]
  store i32 %.02.lcssa, ptr %1, align 4
  %28 = getelementptr inbounds i32, ptr %1, i64 1
  store i32 %.05.lcssa, ptr %28, align 4
  %29 = getelementptr inbounds i32, ptr %1, i64 2
  store i32 %.08.lcssa, ptr %29, align 4
  %30 = getelementptr inbounds i32, ptr %1, i64 3
  store i32 %.01.lcssa, ptr %30, align 4
  ret void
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
