; ModuleID = 'build/frontend/countnegative/comp/clang.opt.ll'
source_filename = "build/frontend/countnegative/comp/countnegative.c"

; Function Attrs: nounwind uwtable
define dso_local void @countnegative(ptr noundef %bdci.0, ptr noundef %bdci.1) #0 {
bdci.2:
  br label %bdci.3

bdci.3:                                           ; preds = %bdci.27, %bdci.2
  %.021 = phi i32 [ 0, %bdci.2 ], [ %.1.lcssa, %bdci.27 ]
  %.0120 = phi i32 [ 0, %bdci.2 ], [ %.12.lcssa, %bdci.27 ]
  %.0419 = phi i32 [ 0, %bdci.2 ], [ %bdci.28, %bdci.27 ]
  %.0618 = phi i32 [ 0, %bdci.2 ], [ %.17.lcssa, %bdci.27 ]
  %.0917 = phi i32 [ 0, %bdci.2 ], [ %.110.lcssa, %bdci.27 ]
  %bdci.4 = zext i32 %.0419 to i64
  br label %bdci.5

bdci.5:                                           ; preds = %bdci.5, %bdci.3
  %.116 = phi i32 [ %.021, %bdci.3 ], [ %.2, %bdci.5 ]
  %.1215 = phi i32 [ %.0120, %bdci.3 ], [ %.23, %bdci.5 ]
  %.0514 = phi i32 [ 0, %bdci.3 ], [ %bdci.25, %bdci.5 ]
  %.1713 = phi i32 [ %.0618, %bdci.3 ], [ %.28, %bdci.5 ]
  %.11012 = phi i32 [ %.0917, %bdci.3 ], [ %.211, %bdci.5 ]
  %bdci.6 = zext i32 %.0514 to i64
  %bdci.7 = getelementptr inbounds [20 x i32], ptr %bdci.0, i64 %bdci.4, i64 %bdci.6
  %bdci.8 = load i32, ptr %bdci.7, align 4, !handshake.name !6
  %bdci.9 = icmp sgt i32 %bdci.8, -1
  %bdci.15 = add nsw i32 %.1713, %bdci.8
  %bdci.16 = add nsw i32 %.1215, 1
  %bdci.22 = add nsw i32 %.11012, %bdci.8
  %bdci.23 = add nsw i32 %.116, 1
  %.211 = select i1 %bdci.9, i32 %.11012, i32 %bdci.22
  %.28 = select i1 %bdci.9, i32 %bdci.15, i32 %.1713
  %.23 = select i1 %bdci.9, i32 %bdci.16, i32 %.1215
  %.2 = select i1 %bdci.9, i32 %.116, i32 %bdci.23
  %bdci.25 = add nuw nsw i32 %.0514, 1
  %bdci.26 = icmp ult i32 %bdci.25, 20
  br i1 %bdci.26, label %bdci.5, label %bdci.27, !llvm.loop !7

bdci.27:                                          ; preds = %bdci.5
  %.110.lcssa = phi i32 [ %.211, %bdci.5 ]
  %.17.lcssa = phi i32 [ %.28, %bdci.5 ]
  %.12.lcssa = phi i32 [ %.23, %bdci.5 ]
  %.1.lcssa = phi i32 [ %.2, %bdci.5 ]
  %bdci.28 = add nuw nsw i32 %.0419, 1
  %bdci.29 = icmp ult i32 %bdci.28, 20
  br i1 %bdci.29, label %bdci.3, label %bdci.30, !llvm.loop !9

bdci.30:                                          ; preds = %bdci.27
  %.09.lcssa = phi i32 [ %.110.lcssa, %bdci.27 ]
  %.06.lcssa = phi i32 [ %.17.lcssa, %bdci.27 ]
  %.01.lcssa = phi i32 [ %.12.lcssa, %bdci.27 ]
  %.0.lcssa = phi i32 [ %.1.lcssa, %bdci.27 ]
  store i32 %.06.lcssa, ptr %bdci.1, align 4, !handshake.name !10
  %bdci.31 = getelementptr inbounds i32, ptr %bdci.1, i64 1
  store i32 %.01.lcssa, ptr %bdci.31, align 4, !handshake.name !11
  %bdci.32 = getelementptr inbounds i32, ptr %bdci.1, i64 2
  store i32 %.09.lcssa, ptr %bdci.32, align 4, !handshake.name !12
  %bdci.33 = getelementptr inbounds i32, ptr %bdci.1, i64 3
  store i32 %.0.lcssa, ptr %bdci.33, align 4, !handshake.name !13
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
  store i32 %7, ptr %9, align 4, !handshake.name !14
  %10 = add nuw nsw i32 %.04, 1
  %11 = icmp ult i32 %10, 20
  br i1 %11, label %4, label %12, !llvm.loop !15

12:                                               ; preds = %4
  %.1.lcssa = phi i32 [ %7, %4 ]
  %13 = add nuw nsw i32 %.025, 1
  %14 = icmp ult i32 %13, 20
  br i1 %14, label %2, label %countnegative.exit, !llvm.loop !16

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
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.mustprogress"}
!9 = distinct !{!9, !8}
!10 = !{!"store1"}
!11 = !{!"store2"}
!12 = !{!"store3"}
!13 = !{!"store4"}
!14 = !{!"store5"}
!15 = distinct !{!15, !8}
!16 = distinct !{!16, !8}
