; ModuleID = '/tmp/bot/tmp/exitmerge/fe_exitmerge_c735czgp/out.ll'
source_filename = "build/frontend/t_ifem/comp/t_ifem.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_ifem(i32 noundef %bdci.0, ptr noundef %bdci.1) #0 {
bdci.2:
  br label %bdci.3

bdci.3:                                           ; preds = %bdci.3, %bdci.2
  %.021 = phi i32 [ 0, %bdci.2 ], [ %bdci.35, %bdci.3 ]
  %.0120 = phi i32 [ 0, %bdci.2 ], [ %.1, %bdci.3 ]
  %.0219 = phi i32 [ 0, %bdci.2 ], [ %.13, %bdci.3 ]
  %.0518 = phi i32 [ 0, %bdci.2 ], [ %.16, %bdci.3 ]
  %.0817 = phi i32 [ 0, %bdci.2 ], [ %.19, %bdci.3 ]
  %bdci.4 = zext i32 %.021 to i64
  %bdci.5 = getelementptr inbounds i32, ptr %bdci.1, i64 %bdci.4
  %bdci.6 = load i32, ptr %bdci.5, align 4
  %bdci.7 = icmp sgt i32 %bdci.6, 0
  %bdci.12 = mul nsw i32 %bdci.6, 3
  %bdci.13 = add nsw i32 %.0219, %bdci.12
  %bdci.14 = add nsw i32 %.0518, 1
  %bdci.15 = add nsw i32 %.0817, 2
  %bdci.19 = xor i32 %.0120, %bdci.6
  %bdci.24 = sub nsw i32 %.0219, %bdci.6
  %bdci.25 = add nsw i32 %bdci.24, 7
  %bdci.26 = add nsw i32 %.0518, 2
  %bdci.27 = add nsw i32 %.0817, -1
  %bdci.31 = add nsw i32 %.0120, %bdci.6
  %.19 = select i1 %bdci.7, i32 %bdci.15, i32 %bdci.27
  %.16 = select i1 %bdci.7, i32 %bdci.14, i32 %bdci.26
  %.13 = select i1 %bdci.7, i32 %bdci.13, i32 %bdci.25
  %.1 = select i1 %bdci.7, i32 %bdci.19, i32 %bdci.31
  %bdci.33 = icmp eq i32 %.13, %bdci.0
  %bdci.35 = add nuw nsw i32 %.021, 1
  %bdci.36 = icmp ult i32 %bdci.35, 64
  %bdcm.go0 = select i1 %bdci.33, i1 false, i1 %bdci.36
  br i1 %bdcm.go0, label %bdci.3, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %bdci.3
  %.012 = select i1 %bdci.33, i32 %.021, i32 64
  %bdci.37 = mul nsw i32 %.13, 5
  %bdci.38 = add nsw i32 %bdci.37, %.012
  %bdci.39 = mul nsw i32 %.16, 7
  %bdci.40 = add nsw i32 %bdci.38, %bdci.39
  %bdci.41 = mul nsw i32 %.19, 11
  %bdci.42 = add nsw i32 %bdci.40, %bdci.41
  %bdci.43 = add nsw i32 %bdci.42, %.1
  ret i32 %bdci.43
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
  br i1 %6, label %2, label %t_ifem.exit, !llvm.loop !8

t_ifem.exit:                                      ; preds = %2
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
