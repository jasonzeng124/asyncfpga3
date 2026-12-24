; ModuleID = 'build/frontend/t_wmul/comp/clang.ll'
source_filename = "build/frontend/t_wmul/comp/t_wmul.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_wmul(i32 noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %2, %8
  %.03 = phi i32 [ 0, %2 ], [ %9, %8 ]
  %4 = zext i32 %.03 to i64
  %5 = getelementptr inbounds i32, ptr %1, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = icmp eq i32 %6, %0
  br i1 %7, label %.loopexit, label %8

8:                                                ; preds = %3
  %9 = add nuw nsw i32 %.03, 1
  %10 = mul nsw i32 %9, %9
  %11 = icmp ult i32 %10, 4000
  br i1 %11, label %3, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %8, %3
  %.02 = phi i32 [ %.03, %3 ], [ 64, %8 ]
  ret i32 %.02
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
  br i1 %6, label %2, label %t_wmul.exit, !llvm.loop !8

t_wmul.exit:                                      ; preds = %2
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
