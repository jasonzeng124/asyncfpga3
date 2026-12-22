; ModuleID = '/tmp/bot/tmp/exitmerge/fe_exitmerge_iz2fr52e/out.ll'
source_filename = "build/frontend/t_acc/comp/t_acc.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_acc(i32 noundef %bdcm.0, ptr noundef %bdcm.1) #0 {
bdcm.2:
  br label %bdcm.3

bdcm.3:                                           ; preds = %bdcm.3, %bdcm.2
  %.06 = phi i32 [ 0, %bdcm.2 ], [ %bdcm.13, %bdcm.3 ]
  %.015 = phi i32 [ 0, %bdcm.2 ], [ %bdcm.7, %bdcm.3 ]
  %bdcm.4 = zext i32 %.06 to i64
  %bdcm.5 = getelementptr inbounds i32, ptr %bdcm.1, i64 %bdcm.4
  %bdcm.6 = load i32, ptr %bdcm.5, align 4
  %bdcm.7 = add nsw i32 %.015, %bdcm.6
  %bdcm.8 = zext i32 %.06 to i64
  %bdcm.9 = getelementptr inbounds i32, ptr %bdcm.1, i64 %bdcm.8
  %bdcm.10 = load i32, ptr %bdcm.9, align 4
  %bdcm.11 = icmp sgt i32 %bdcm.10, %bdcm.0
  %bdcm.13 = add nuw nsw i32 %.06, 1
  %bdcm.14 = icmp ult i32 %bdcm.13, 64
  %bdcm.go0 = select i1 %bdcm.11, i1 false, i1 %bdcm.14
  br i1 %bdcm.go0, label %bdcm.3, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %bdcm.3
  %.03 = select i1 %bdcm.11, i32 %bdcm.13, i32 64
  %bdcm.15 = mul nsw i32 %bdcm.7, 7
  %bdcm.16 = add nsw i32 %bdcm.15, %.03
  ret i32 %bdcm.16
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [64 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %5, %2 ]
  %3 = zext i32 %.01 to i64
  %4 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %3
  store i32 %.01, ptr %4, align 4
  %5 = add nuw nsw i32 %.01, 1
  %6 = icmp ult i32 %5, 64
  br i1 %6, label %2, label %t_acc.exit, !llvm.loop !8

t_acc.exit:                                       ; preds = %2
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
