; ModuleID = 'build/frontend/bit_count/comp/clang.opt.ll'
source_filename = "build/frontend/bit_count/comp/bit_count.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @bit_count(i64 noundef %0) #0 {
  %.not = icmp eq i64 %0, 0
  br i1 %.not, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %.preheader, %1
  %.01 = phi i32 [ %bdch4.2, %.preheader ], [ 0, %1 ]
  %.0 = phi i64 [ %bdch4.4, %.preheader ], [ %0, %1 ]
  %2 = add nuw nsw i32 %.01, 1
  %3 = add nsw i64 %.0, -1
  %4 = and i64 %.0, %3
  %.not2 = icmp eq i64 %4, 0
  %bdcp2.2 = add nuw nsw i32 %2, 1
  %bdcp2.3 = add nsw i64 %4, -1
  %bdcp2.4 = and i64 %4, %bdcp2.3
  %bdcp2..not2 = icmp eq i64 %bdcp2.4, 0
  %bdch2.2 = select i1 %.not2, i32 %2, i32 %bdcp2.2
  %bdch2.4 = select i1 %.not2, i64 %4, i64 %bdcp2.4
  %bdcg2..preheader = select i1 %.not2, i1 true, i1 %bdcp2..not2
  %bdcp3.2 = add nuw nsw i32 %bdcp2.2, 1
  %bdcp3.3 = add nsw i64 %bdcp2.4, -1
  %bdcp3.4 = and i64 %bdcp2.4, %bdcp3.3
  %bdcp3..not2 = icmp eq i64 %bdcp3.4, 0
  %bdch3.2 = select i1 %bdcg2..preheader, i32 %bdch2.2, i32 %bdcp3.2
  %bdch3.4 = select i1 %bdcg2..preheader, i64 %bdch2.4, i64 %bdcp3.4
  %bdcg3..preheader = select i1 %bdcg2..preheader, i1 true, i1 %bdcp3..not2
  %bdcp4.2 = add nuw nsw i32 %bdcp3.2, 1
  %bdcp4.3 = add nsw i64 %bdcp3.4, -1
  %bdcp4.4 = and i64 %bdcp3.4, %bdcp4.3
  %bdcp4..not2 = icmp eq i64 %bdcp4.4, 0
  %bdch4.2 = select i1 %bdcg3..preheader, i32 %bdch3.2, i32 %bdcp4.2
  %bdch4.4 = select i1 %bdcg3..preheader, i64 %bdch3.4, i64 %bdcp4.4
  %bdcg4..preheader = select i1 %bdcg3..preheader, i1 true, i1 %bdcp4..not2
  br i1 %bdcg4..preheader, label %.loopexit, label %.preheader, !llvm.loop !6

.loopexit:                                        ; preds = %.preheader, %1
  %.1 = phi i32 [ 0, %1 ], [ %bdch4.2, %.preheader ]
  ret i32 %.1
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
.preheader.i.preheader:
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
