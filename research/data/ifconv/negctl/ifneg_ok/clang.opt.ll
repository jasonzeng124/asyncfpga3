; ModuleID = '/tmp/bot/tmp/ifconv/fe_unroll_52da0cv1/marked.ll'
source_filename = "build/frontend/ifneg/comp/ifneg.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @ifneg(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  br label %4

4:                                                ; preds = %23, %3
  %.03 = phi i32 [ 0, %3 ], [ %24, %23 ]
  %.012 = phi i32 [ 0, %3 ], [ %.1.1, %23 ]
  %5 = zext i32 %.03 to i64
  %6 = getelementptr inbounds i32, ptr %0, i64 %5
  %7 = load i32, ptr %6, align 4
  %8 = icmp sgt i32 %7, %2
  br i1 %8, label %9, label %13

9:                                                ; preds = %4
  %10 = zext i32 %.03 to i64
  %11 = getelementptr inbounds i32, ptr %1, i64 %10
  store i32 %7, ptr %11, align 4
  %12 = add nsw i32 %.012, 1
  br label %13

13:                                               ; preds = %9, %4
  %.1 = phi i32 [ %12, %9 ], [ %.012, %4 ]
  %14 = add nuw nsw i32 %.03, 1
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds i32, ptr %0, i64 %15
  %17 = load i32, ptr %16, align 4
  %18 = icmp sgt i32 %17, %2
  br i1 %18, label %19, label %23

19:                                               ; preds = %13
  %20 = zext i32 %14 to i64
  %21 = getelementptr inbounds i32, ptr %1, i64 %20
  store i32 %17, ptr %21, align 4
  %22 = add nsw i32 %.1, 1
  br label %23

23:                                               ; preds = %19, %13
  %.1.1 = phi i32 [ %22, %19 ], [ %.1, %13 ]
  %24 = add nuw nsw i32 %.03, 2
  %25 = icmp ult i32 %24, 64
  br i1 %25, label %4, label %26, !llvm.loop !6

26:                                               ; preds = %23
  %.01.lcssa = phi i32 [ %.1.1, %23 ]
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
