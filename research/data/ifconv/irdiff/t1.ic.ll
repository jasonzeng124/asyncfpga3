; ModuleID = '/tmp/bot/tmp/ifconv/fe_ifconv_75ifksq4/out.ll'
source_filename = "t1.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind uwtable
define dso_local void @t1(ptr noundef %bdci.0, ptr noundef %bdci.1) #0 {
bdci.2:
  br label %bdci.3

bdci.3:                                           ; preds = %bdci.3, %bdci.2
  %.0115 = phi i32 [ 0, %bdci.2 ], [ %.2, %bdci.3 ]
  %.0214 = phi i32 [ 0, %bdci.2 ], [ %.24, %bdci.3 ]
  %.0513 = phi i32 [ 0, %bdci.2 ], [ %.27, %bdci.3 ]
  %.0812 = phi i32 [ 0, %bdci.2 ], [ %.19, %bdci.3 ]
  %indvars.iv11 = phi i64 [ 0, %bdci.2 ], [ %indvars.iv.next, %bdci.3 ]
  %bdci.4 = getelementptr inbounds i32, ptr %bdci.0, i64 %indvars.iv11
  %bdci.5 = load i32, ptr %bdci.4, align 4
  %bdci.6 = icmp sgt i32 %bdci.5, -1
  %bdci.10 = icmp sgt i32 %bdci.5, 5
  %bdci.14 = add nsw i32 %.0214, %bdci.5
  %bdci.15 = add nsw i32 %.0513, 1
  %bdci.19 = sub nsw i32 %.0214, %bdci.5
  %bdci.20 = add nsw i32 %.0115, 1
  %bdcis0..27 = select i1 %bdci.10, i32 %bdci.15, i32 %.0513
  %bdcis0..24 = select i1 %bdci.10, i32 %bdci.14, i32 %bdci.19
  %bdcis0..2 = select i1 %bdci.10, i32 %.0115, i32 %bdci.20
  %bdci.24 = add nsw i32 %.0812, %bdci.5
  %bdci.25 = add nsw i32 %.0115, 2
  %.19 = select i1 %bdci.6, i32 %.0812, i32 %bdci.24
  %.27 = select i1 %bdci.6, i32 %bdcis0..27, i32 %.0513
  %.24 = select i1 %bdci.6, i32 %bdcis0..24, i32 %.0214
  %.2 = select i1 %bdci.6, i32 %bdcis0..2, i32 %bdci.25
  %indvars.iv.next = add nuw nsw i64 %indvars.iv11, 1
  %exitcond = icmp ne i64 %indvars.iv.next, 20
  br i1 %exitcond, label %bdci.3, label %bdci.27, !llvm.loop !6

bdci.27:                                          ; preds = %bdci.3
  %.08.lcssa = phi i32 [ %.19, %bdci.3 ]
  %.05.lcssa = phi i32 [ %.27, %bdci.3 ]
  %.02.lcssa = phi i32 [ %.24, %bdci.3 ]
  %.01.lcssa = phi i32 [ %.2, %bdci.3 ]
  store i32 %.02.lcssa, ptr %bdci.1, align 4
  %bdci.28 = getelementptr inbounds i32, ptr %bdci.1, i64 1
  store i32 %.05.lcssa, ptr %bdci.28, align 4
  %bdci.29 = getelementptr inbounds i32, ptr %bdci.1, i64 2
  store i32 %.08.lcssa, ptr %bdci.29, align 4
  %bdci.30 = getelementptr inbounds i32, ptr %bdci.1, i64 3
  store i32 %.01.lcssa, ptr %bdci.30, align 4
  ret void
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
