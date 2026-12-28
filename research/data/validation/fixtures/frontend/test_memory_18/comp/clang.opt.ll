; ModuleID = 'build/frontend/test_memory_18/comp/clang.ll'
source_filename = "build/frontend/test_memory_18/comp/test_memory_18.c"

; Function Attrs: nounwind uwtable
define dso_local void @test_memory_18(ptr noundef %0, ptr noundef %1) #0 {
  br label %3

3:                                                ; preds = %2, %3
  %.01 = phi i32 [ 1, %2 ], [ %15, %3 ]
  %4 = zext i32 %.01 to i64
  %5 = getelementptr inbounds i32, ptr %0, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = zext i32 %.01 to i64
  %8 = getelementptr inbounds i32, ptr %1, i64 %7
  %9 = load i32, ptr %8, align 4
  %10 = mul nsw i32 %6, %9
  %11 = load i32, ptr %0, align 4
  %12 = add nsw i32 %10, %11
  %13 = zext i32 %.01 to i64
  %14 = getelementptr inbounds i32, ptr %0, i64 %13
  store i32 %12, ptr %14, align 4
  %15 = add nuw nsw i32 %.01, 1
  %16 = icmp ult i32 %15, 4
  br i1 %16, label %3, label %17, !llvm.loop !6

17:                                               ; preds = %3
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [4 x i32], align 16
  %2 = alloca [4 x i32], align 16
  br label %3

3:                                                ; preds = %0, %3
  %.01 = phi i32 [ 0, %0 ], [ %12, %3 ]
  %4 = call i32 @rand() #2
  %5 = srem i32 %4, 100
  %6 = zext i32 %.01 to i64
  %7 = getelementptr inbounds [4 x i32], ptr %1, i64 0, i64 %6
  store i32 %5, ptr %7, align 4
  %8 = call i32 @rand() #2
  %9 = srem i32 %8, 100
  %10 = zext i32 %.01 to i64
  %11 = getelementptr inbounds [4 x i32], ptr %2, i64 0, i64 %10
  store i32 %9, ptr %11, align 4
  %12 = add nuw nsw i32 %.01, 1
  %13 = icmp ult i32 %12, 4
  br i1 %13, label %3, label %14, !llvm.loop !8

14:                                               ; preds = %3
  %15 = load i32, ptr %1, align 4
  br label %16

16:                                               ; preds = %16, %14
  %.01.i = phi i32 [ 1, %14 ], [ %27, %16 ]
  %17 = zext i32 %.01.i to i64
  %18 = getelementptr inbounds i32, ptr %1, i64 %17
  %19 = load i32, ptr %18, align 4
  %20 = zext i32 %.01.i to i64
  %21 = getelementptr inbounds i32, ptr %2, i64 %20
  %22 = load i32, ptr %21, align 4
  %23 = mul nsw i32 %19, %22
  %24 = add nsw i32 %23, %15
  %25 = zext i32 %.01.i to i64
  %26 = getelementptr inbounds i32, ptr %1, i64 %25
  store i32 %24, ptr %26, align 4
  %27 = add nuw nsw i32 %.01.i, 1
  %28 = icmp ult i32 %.01.i, 3
  br i1 %28, label %16, label %test_memory_18.exit, !llvm.loop !6

test_memory_18.exit:                              ; preds = %16
  ret i32 0
}

; Function Attrs: nounwind
declare i32 @rand() #1

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind }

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
