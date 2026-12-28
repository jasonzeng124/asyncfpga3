; ModuleID = 'build/frontend/t_wlcg/comp/clang.ll'
source_filename = "build/frontend/t_wlcg/comp/t_wlcg.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_wlcg(i32 noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %2, %13
  %.016 = phi i32 [ 0, %2 ], [ %16, %13 ]
  %.025 = phi i32 [ 1, %2 ], [ %15, %13 ]
  %4 = and i32 %.025, 63
  %5 = zext i32 %4 to i64
  %6 = getelementptr inbounds i32, ptr %1, i64 %5
  %7 = load i32, ptr %6, align 4
  %8 = icmp eq i32 %7, %0
  br i1 %8, label %9, label %13

9:                                                ; preds = %3
  %.02.lcssa4 = phi i32 [ %.025, %3 ]
  %.01.lcssa3 = phi i32 [ %.016, %3 ]
  %10 = mul nsw i32 %.01.lcssa3, 7
  %11 = and i32 %.02.lcssa4, 7
  %12 = add nuw nsw i32 %10, %11
  br label %.loopexit

13:                                               ; preds = %3
  %14 = mul i32 %.025, 5
  %15 = add i32 %14, 3
  %16 = add nuw nsw i32 %.016, 1
  %17 = icmp ult i32 %16, 40
  br i1 %17, label %3, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %13, %9
  %.0 = phi i32 [ %12, %9 ], [ -1, %13 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [64 x i32], align 16
  br label %2

2:                                                ; preds = %0, %2
  %.01 = phi i32 [ 0, %0 ], [ %5, %2 ]
  %3 = zext i32 %.01 to i64
  %4 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %3
  store i32 %.01, ptr %4, align 4
  %5 = add nuw nsw i32 %.01, 1
  %6 = icmp ult i32 %5, 64
  br i1 %6, label %2, label %.preheader, !llvm.loop !8

.preheader:                                       ; preds = %2, %12
  %.016.i = phi i32 [ %15, %12 ], [ 0, %2 ]
  %.025.i = phi i32 [ %14, %12 ], [ 1, %2 ]
  %7 = and i32 %.025.i, 63
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i32, ptr %1, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = icmp eq i32 %10, 3
  br i1 %11, label %t_wlcg.exit, label %12

12:                                               ; preds = %.preheader
  %13 = mul i32 %.025.i, 5
  %14 = add i32 %13, 3
  %15 = add nuw nsw i32 %.016.i, 1
  %16 = icmp ult i32 %.016.i, 39
  br i1 %16, label %.preheader, label %t_wlcg.exit, !llvm.loop !6

t_wlcg.exit:                                      ; preds = %12, %.preheader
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
