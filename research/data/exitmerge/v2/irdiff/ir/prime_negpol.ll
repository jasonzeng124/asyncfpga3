; ModuleID = '/tmp/bot/tmp/exitwide/fe_exitmerge_2_95vn8j/out.ll'
source_filename = "build/frontend/prime/comp/prime.c"

; Function Attrs: nounwind uwtable
define dso_local zeroext i8 @divides(i32 noundef %0, i32 noundef %1) #0 {
  %bdc.urem.q.3 = udiv i32 %1, %0
  %bdc.urem.m.3 = mul i32 %bdc.urem.q.3, %0
  %3 = sub i32 %1, %bdc.urem.m.3
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i8
  ret i8 %5
}

; Function Attrs: nounwind uwtable
define dso_local zeroext i8 @even(i32 noundef %0) #0 {
  %2 = and i32 %0, 1
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i8
  ret i8 %4
}

; Function Attrs: nounwind uwtable
define dso_local zeroext i8 @prime(i32 noundef %bdcm.0) #0 {
bdcm.1:
  %bdcm.2 = and i32 %bdcm.0, 1
  %bdcm.3 = icmp eq i32 %bdcm.2, 0
  br i1 %bdcm.3, label %bdcm.4, label %.preheader

.preheader:                                       ; preds = %bdcm.1
  %.not2 = icmp ugt i32 9, %bdcm.0
  br i1 %.not2, label %._crit_edge, label %.lr.ph

bdcm.4:                                           ; preds = %bdcm.1
  %bdcm.5 = icmp eq i32 %bdcm.0, 2
  br label %.loopexit

.lr.ph:                                           ; preds = %.lr.ph, %.preheader
  %.013 = phi i32 [ %bdcm.10, %.lr.ph ], [ 3, %.preheader ]
  %bdc.urem.q.8 = udiv i32 %bdcm.0, %.013
  %bdc.urem.m.8 = mul i32 %bdc.urem.q.8, %.013
  %bdcm.8 = sub i32 %bdcm.0, %bdc.urem.m.8
  %bdcm.9 = icmp eq i32 %bdcm.8, 0
  %bdcm.10 = add i32 %.013, 2
  %bdcm.7 = mul i32 %bdcm.10, %bdcm.10
  %.not = icmp ugt i32 %bdcm.7, %bdcm.0
  %bdcm.go0 = select i1 %bdcm.9, i1 false, i1 %.not
  br i1 %bdcm.go0, label %bdcm.x0, label %.lr.ph, !llvm.loop !6

bdcm.x0:                                          ; preds = %.lr.ph
  br i1 %bdcm.9, label %.loopexit, label %._crit_edge

._crit_edge:                                      ; preds = %bdcm.x0, %.preheader
  %bdcm.11 = icmp ugt i32 %bdcm.0, 1
  br label %.loopexit

.loopexit:                                        ; preds = %._crit_edge, %bdcm.x0, %bdcm.4
  %.0.shrunk = phi i1 [ %bdcm.5, %bdcm.4 ], [ %bdcm.11, %._crit_edge ], [ false, %bdcm.x0 ]
  %.0 = zext i1 %.0.shrunk to i8
  ret i8 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
.preheader.i:
  br label %.lr.ph.i

0:                                                ; preds = %.lr.ph.i
  %1 = add nuw nsw i32 %.013.i, 2
  %2 = mul i32 %1, %1
  %.not.i = icmp ugt i32 %2, 513239
  br i1 %.not.i, label %prime.exit, label %.lr.ph.i, !llvm.loop !6

.lr.ph.i:                                         ; preds = %0, %.preheader.i
  %.013.i = phi i32 [ %1, %0 ], [ 3, %.preheader.i ]
  %bdc.urem.q.3 = udiv i32 513239, %.013.i
  %bdc.urem.m.3 = mul i32 %bdc.urem.q.3, %.013.i
  %3 = sub i32 513239, %bdc.urem.m.3
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %prime.exit, label %0

prime.exit:                                       ; preds = %.lr.ph.i, %0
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
