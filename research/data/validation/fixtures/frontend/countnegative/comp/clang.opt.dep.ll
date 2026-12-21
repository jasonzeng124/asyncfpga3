; ModuleID = 'build/frontend/countnegative/comp/clang.opt.ll'
source_filename = "build/frontend/countnegative/comp/countnegative.c"

; Function Attrs: nounwind uwtable
define dso_local void @countnegative(ptr noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %27, %2
  %.021 = phi i32 [ 0, %2 ], [ %.1.lcssa, %27 ]
  %.0120 = phi i32 [ 0, %2 ], [ %.12.lcssa, %27 ]
  %.0419 = phi i32 [ 0, %2 ], [ %28, %27 ]
  %.0618 = phi i32 [ 0, %2 ], [ %.17.lcssa, %27 ]
  %.0917 = phi i32 [ 0, %2 ], [ %.110.lcssa, %27 ]
  %4 = zext i32 %.0419 to i64
  br label %5

5:                                                ; preds = %24, %3
  %.116 = phi i32 [ %.021, %3 ], [ %.2, %24 ]
  %.1215 = phi i32 [ %.0120, %3 ], [ %.23, %24 ]
  %.0514 = phi i32 [ 0, %3 ], [ %25, %24 ]
  %.1713 = phi i32 [ %.0618, %3 ], [ %.28, %24 ]
  %.11012 = phi i32 [ %.0917, %3 ], [ %.211, %24 ]
  %6 = zext i32 %.0514 to i64
  %7 = getelementptr inbounds [20 x i32], ptr %0, i64 %4, i64 %6
  %8 = load i32, ptr %7, align 4, !handshake.name !6
  %9 = icmp sgt i32 %8, -1
  br i1 %9, label %10, label %17

10:                                               ; preds = %5
  %11 = zext i32 %.0419 to i64
  %12 = zext i32 %.0514 to i64
  %13 = getelementptr inbounds [20 x i32], ptr %0, i64 %11, i64 %12
  %14 = load i32, ptr %13, align 4, !handshake.name !7
  %15 = add nsw i32 %.1713, %14
  %16 = add nsw i32 %.1215, 1
  br label %24

17:                                               ; preds = %5
  %18 = zext i32 %.0419 to i64
  %19 = zext i32 %.0514 to i64
  %20 = getelementptr inbounds [20 x i32], ptr %0, i64 %18, i64 %19
  %21 = load i32, ptr %20, align 4, !handshake.name !8
  %22 = add nsw i32 %.11012, %21
  %23 = add nsw i32 %.116, 1
  br label %24

24:                                               ; preds = %17, %10
  %.211 = phi i32 [ %.11012, %10 ], [ %22, %17 ]
  %.28 = phi i32 [ %15, %10 ], [ %.1713, %17 ]
  %.23 = phi i32 [ %16, %10 ], [ %.1215, %17 ]
  %.2 = phi i32 [ %.116, %10 ], [ %23, %17 ]
  %25 = add nuw nsw i32 %.0514, 1
  %26 = icmp ult i32 %25, 20
  br i1 %26, label %5, label %27, !llvm.loop !9

27:                                               ; preds = %24
  %.110.lcssa = phi i32 [ %.211, %24 ]
  %.17.lcssa = phi i32 [ %.28, %24 ]
  %.12.lcssa = phi i32 [ %.23, %24 ]
  %.1.lcssa = phi i32 [ %.2, %24 ]
  %28 = add nuw nsw i32 %.0419, 1
  %29 = icmp ult i32 %28, 20
  br i1 %29, label %3, label %30, !llvm.loop !11

30:                                               ; preds = %27
  %.09.lcssa = phi i32 [ %.110.lcssa, %27 ]
  %.06.lcssa = phi i32 [ %.17.lcssa, %27 ]
  %.01.lcssa = phi i32 [ %.12.lcssa, %27 ]
  %.0.lcssa = phi i32 [ %.1.lcssa, %27 ]
  store i32 %.06.lcssa, ptr %1, align 4, !handshake.name !12
  %31 = getelementptr inbounds i32, ptr %1, i64 1
  store i32 %.01.lcssa, ptr %31, align 4, !handshake.name !13
  %32 = getelementptr inbounds i32, ptr %1, i64 2
  store i32 %.09.lcssa, ptr %32, align 4, !handshake.name !14
  %33 = getelementptr inbounds i32, ptr %1, i64 3
  store i32 %.0.lcssa, ptr %33, align 4, !handshake.name !15
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [20 x [20 x i32]], align 16
  br label %2

2:                                                ; preds = %12, %0
  %.016 = phi i32 [ 0, %0 ], [ %.1.lcssa, %12 ]
  %.025 = phi i32 [ 0, %0 ], [ %13, %12 ]
  %3 = zext i32 %.025 to i64
  br label %4

4:                                                ; preds = %4, %2
  %.04 = phi i32 [ 0, %2 ], [ %10, %4 ]
  %.13 = phi i32 [ %.016, %2 ], [ %7, %4 ]
  %5 = mul nsw i32 %.13, 133
  %6 = add nsw i32 %5, 81
  %7 = srem i32 %6, 8095
  %8 = zext i32 %.04 to i64
  %9 = getelementptr inbounds [20 x [20 x i32]], ptr %1, i64 0, i64 %3, i64 %8
  store i32 %7, ptr %9, align 4, !handshake.name !16
  %10 = add nuw nsw i32 %.04, 1
  %11 = icmp ult i32 %10, 20
  br i1 %11, label %4, label %12, !llvm.loop !17

12:                                               ; preds = %4
  %.1.lcssa = phi i32 [ %7, %4 ]
  %13 = add nuw nsw i32 %.025, 1
  %14 = icmp ult i32 %13, 20
  br i1 %14, label %2, label %countnegative.exit, !llvm.loop !18

countnegative.exit:                               ; preds = %12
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
!6 = !{!"load0"}
!7 = !{!"load1"}
!8 = !{!"load2"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = !{!"store3"}
!13 = !{!"store4"}
!14 = !{!"store5"}
!15 = !{!"store6"}
!16 = !{!"store7"}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
