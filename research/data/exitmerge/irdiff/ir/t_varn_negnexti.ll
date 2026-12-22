; ModuleID = '/tmp/bot/tmp/exitmerge/fe_exitmerge_jup1202n/out.ll'
source_filename = "build/frontend/t_varn/comp/t_varn.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @t_varn(i32 noundef %bdcm.0, i32 noundef %bdcm.1, ptr noundef %bdcm.2) #0 {
bdcm.3:
  %bdcm.4 = icmp slt i32 0, %bdcm.1
  br i1 %bdcm.4, label %.lr.ph, label %.loopexit

.lr.ph:                                           ; preds = %.lr.ph, %bdcm.3
  %.013 = phi i32 [ %bdcm.13, %.lr.ph ], [ 0, %bdcm.3 ]
  %bdcm.5 = zext i32 %.013 to i64
  %bdcm.6 = getelementptr inbounds i32, ptr %bdcm.2, i64 %bdcm.5
  %bdcm.7 = load i32, ptr %bdcm.6, align 4
  %bdcm.8 = icmp eq i32 %bdcm.7, %bdcm.0
  %bdcm.13 = add nuw nsw i32 %.013, 1
  %bdcm.14 = icmp slt i32 %bdcm.13, %bdcm.1
  %bdcm.go0 = select i1 %bdcm.8, i1 false, i1 %bdcm.14
  br i1 %bdcm.go0, label %.lr.ph, label %bdcm.x0, !llvm.loop !6

bdcm.x0:                                          ; preds = %.lr.ph
  br i1 %bdcm.8, label %bdcm.9, label %.loopexit

bdcm.9:                                           ; preds = %bdcm.x0
  %.01.lcssa2 = phi i32 [ %bdcm.13, %bdcm.x0 ]
  %bdcm.10 = shl nuw nsw i32 %.01.lcssa2, 1
  %bdcm.11 = or i32 %bdcm.10, 1
  br label %.loopexit

.loopexit:                                        ; preds = %bdcm.9, %bdcm.x0, %bdcm.3
  %.0 = phi i32 [ %bdcm.11, %bdcm.9 ], [ -5, %bdcm.x0 ], [ -5, %bdcm.3 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [64 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.02 = phi i32 [ 0, %0 ], [ %5, %2 ]
  %3 = zext i32 %.02 to i64
  %4 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %3
  store i32 %.02, ptr %4, align 4
  %5 = add nuw nsw i32 %.02, 1
  %6 = icmp ult i32 %5, 64
  br i1 %6, label %2, label %.lr.ph.i, !llvm.loop !8

.lr.ph.i:                                         ; preds = %.lr.ph.i, %2
  %.013.i = phi i32 [ %11, %.lr.ph.i ], [ 0, %2 ]
  %7 = zext i32 %.013.i to i64
  %8 = getelementptr inbounds i32, ptr %1, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = icmp ne i32 %9, 3
  %11 = add nuw nsw i32 %.013.i, 1
  %12 = icmp ult i32 %.013.i, 63
  %or.cond = and i1 %10, %12
  br i1 %or.cond, label %.lr.ph.i, label %t_varn.exit, !llvm.loop !6

t_varn.exit:                                      ; preds = %.lr.ph.i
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
