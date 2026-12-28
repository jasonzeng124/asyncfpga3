; ModuleID = '/tmp/bot/tmp/ifconv/fe_unroll_rflwgoas/marked.ll'
source_filename = "build/frontend/ifneg/comp/ifneg.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @ifneg(ptr noundef %bdci.0, ptr noundef %bdci.1, i32 noundef %bdci.2) #0 {
bdci.3:
  br label %bdci.4

bdci.4:                                           ; preds = %bdci.4, %bdci.3
  %.03 = phi i32 [ 0, %bdci.3 ], [ %bdci.14.1, %bdci.4 ]
  %.012 = phi i32 [ 0, %bdci.3 ], [ %.1.1, %bdci.4 ]
  %bdci.5 = zext i32 %.03 to i64
  %bdci.6 = getelementptr inbounds i32, ptr %bdci.0, i64 %bdci.5
  %bdci.7 = load i32, ptr %bdci.6, align 4
  %bdci.8 = icmp sgt i32 %bdci.7, %bdci.2
  %bdci.10 = zext i32 %.03 to i64
  %bdci.11 = getelementptr inbounds i32, ptr %bdci.1, i64 %bdci.10
  store i32 %bdci.7, ptr %bdci.11, align 4
  %bdci.12 = add nsw i32 %.012, 1
  %.1 = select i1 %bdci.8, i32 %bdci.12, i32 %.012
  %bdci.14 = add nuw nsw i32 %.03, 1
  %bdci.5.1 = zext i32 %bdci.14 to i64
  %bdci.6.1 = getelementptr inbounds i32, ptr %bdci.0, i64 %bdci.5.1
  %bdci.7.1 = load i32, ptr %bdci.6.1, align 4
  %bdci.8.1 = icmp sgt i32 %bdci.7.1, %bdci.2
  %bdci.10.1 = zext i32 %bdci.14 to i64
  %bdci.11.1 = getelementptr inbounds i32, ptr %bdci.1, i64 %bdci.10.1
  store i32 %bdci.7.1, ptr %bdci.11.1, align 4
  %bdci.12.1 = add nsw i32 %.1, 1
  %.1.1 = select i1 %bdci.8.1, i32 %bdci.12.1, i32 %.1
  %bdci.14.1 = add nuw nsw i32 %.03, 2
  %bdci.15.1 = icmp ult i32 %bdci.14.1, 64
  br i1 %bdci.15.1, label %bdci.4, label %bdci.16, !llvm.loop !6

bdci.16:                                          ; preds = %bdci.4
  %.01.lcssa = phi i32 [ %.1.1, %bdci.4 ]
  ret i32 %.01.lcssa
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [64 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %14, %2 ]
  %3 = mul nuw nsw i32 %.01, 37
  %4 = urem i32 %3, 101
  %5 = add nsw i32 %4, -50
  %6 = zext i32 %.01 to i64
  %7 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %6
  store i32 %5, ptr %7, align 4
  %8 = add nuw nsw i32 %.01, 1
  %9 = mul nuw nsw i32 %8, 37
  %10 = urem i32 %9, 101
  %11 = add nsw i32 %10, -50
  %12 = zext i32 %8 to i64
  %13 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %12
  store i32 %11, ptr %13, align 4
  %14 = add nuw nsw i32 %.01, 2
  %15 = icmp ult i32 %14, 64
  br i1 %15, label %2, label %ifneg.exit, !llvm.loop !9

ifneg.exit:                                       ; preds = %2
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
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.mustprogress"}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !7, !8}
