; ModuleID = 'build/frontend/t_wshx/comp/clang.ll'
source_filename = "build/frontend/t_wshx/comp/t_wshx.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_wshx(i32 noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %2, %9
  %.015 = phi i32 [ 0, %2 ], [ %17, %9 ]
  %.024 = phi i32 [ 40503, %2 ], [ %16, %9 ]
  %4 = and i32 %.024, 63
  %5 = zext i32 %4 to i64
  %6 = getelementptr inbounds i32, ptr %1, i64 %5
  %7 = load i32, ptr %6, align 4
  %8 = icmp eq i32 %7, %0
  br i1 %8, label %19, label %9

9:                                                ; preds = %3
  %10 = shl i32 %.024, 5
  %11 = xor i32 %.024, %10
  %12 = lshr i32 %11, 3
  %13 = xor i32 %11, %12
  %14 = or i32 %13, 1
  %15 = lshr i32 %13, 7
  %16 = xor i32 %14, %15
  %17 = add nuw nsw i32 %.015, 1
  %18 = icmp ult i32 %17, 60
  br i1 %18, label %3, label %19, !llvm.loop !6

19:                                               ; preds = %9, %3
  %.0 = phi i32 [ %.015, %3 ], [ -1, %9 ]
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
  br i1 %6, label %2, label %t_wshx.exit, !llvm.loop !8

t_wshx.exit:                                      ; preds = %2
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
