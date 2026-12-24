; ModuleID = '/tmp/fe_exitmerge_1abtw91_/out.ll'
source_filename = "build/frontend/t_wshx/comp/t_wshx.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_wshx(i32 noundef %bdcm.0, ptr noundef %bdcm.1) #0 {
bdcm.2:
  br label %bdcm.3

bdcm.3:                                           ; preds = %bdcm.3, %bdcm.2
  %.015 = phi i32 [ 0, %bdcm.2 ], [ %bdcm.17, %bdcm.3 ]
  %.024 = phi i32 [ 40503, %bdcm.2 ], [ %bdcm.16, %bdcm.3 ]
  %bdcm.4 = and i32 %.024, 63
  %bdcm.5 = zext i32 %bdcm.4 to i64
  %bdcm.6 = getelementptr inbounds i32, ptr %bdcm.1, i64 %bdcm.5
  %bdcm.7 = load i32, ptr %bdcm.6, align 4
  %bdcm.8 = icmp eq i32 %bdcm.7, %bdcm.0
  %bdcm.10 = shl i32 %.024, 5
  %bdcm.11 = xor i32 %.024, %bdcm.10
  %bdcm.12 = lshr i32 %bdcm.11, 3
  %bdcm.13 = xor i32 %bdcm.11, %bdcm.12
  %bdcm.14 = or i32 %bdcm.13, 1
  %bdcm.15 = lshr i32 %bdcm.13, 7
  %bdcm.16 = xor i32 %bdcm.14, %bdcm.15
  %bdcm.17 = add nuw nsw i32 %.015, 1
  %bdcm.18 = icmp ult i32 %bdcm.17, 60
  %bdcm.go0 = select i1 %bdcm.8, i1 false, i1 %bdcm.18
  br i1 %bdcm.go0, label %bdcm.3, label %bdcm.19, !llvm.loop !6

bdcm.19:                                          ; preds = %bdcm.3
  %.0 = select i1 %bdcm.8, i32 %bdcm.17, i32 -1
  ret i32 %.0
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
