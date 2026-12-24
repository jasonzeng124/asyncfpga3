; ModuleID = '/tmp/fe_exitmerge_puljzein/out.ll'
source_filename = "build/frontend/t_wovf/comp/t_wovf.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_wovf(i32 noundef %bdcm.0, i32 noundef %bdcm.1, ptr noundef %bdcm.2) #0 {
bdcm.3:
  %bdcm.4 = sub nsw i32 46340, %bdcm.1
  %bdcm.5 = mul nsw i32 %bdcm.4, %bdcm.4
  %bdcm.6 = icmp ult i32 %bdcm.5, 2147395601
  br i1 %bdcm.6, label %.lr.ph, label %.loopexit

.lr.ph:                                           ; preds = %.lr.ph, %bdcm.3
  %.03 = phi i32 [ %bdcm.15, %.lr.ph ], [ %bdcm.4, %bdcm.3 ]
  %bdcm.7 = and i32 %.03, 63
  %bdcm.8 = zext i32 %bdcm.7 to i64
  %bdcm.9 = getelementptr inbounds i32, ptr %bdcm.2, i64 %bdcm.8
  %bdcm.10 = load i32, ptr %bdcm.9, align 4
  %bdcm.11 = icmp eq i32 %bdcm.10, %bdcm.0
  %bdcm.12 = icmp sgt i32 %.03, 46339
  %bdcm.13 = or i1 %bdcm.11, %bdcm.12
  %bdcm.15 = add nsw i32 %.03, 1
  %bdcm.16 = mul nsw i32 %bdcm.15, %bdcm.15
  %bdcm.17 = icmp ult i32 %bdcm.16, 2147395601
  %bdcm.go0 = select i1 %bdcm.13, i1 false, i1 %bdcm.17
  br i1 %bdcm.go0, label %.lr.ph, label %bdcm.x0, !llvm.loop !6

bdcm.x0:                                          ; preds = %.lr.ph
  %bdcm.sel0..02 = select i1 %bdcm.13, i32 %.03, i32 %bdcm.15
  br label %.loopexit

.loopexit:                                        ; preds = %bdcm.x0, %bdcm.3
  %.02 = phi i32 [ %bdcm.4, %bdcm.3 ], [ %bdcm.sel0..02, %bdcm.x0 ]
  ret i32 %.02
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
  br i1 %6, label %2, label %t_wovf.exit, !llvm.loop !8

t_wovf.exit:                                      ; preds = %2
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
