; ModuleID = 'build/frontend/prime/comp/prime.c'
source_filename = "build/frontend/prime/comp/prime.c"



; Function Attrs:  nounwind  uwtable
define dso_local zeroext i8 @divides(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load i32, ptr %3, align 4
  %7 = urem i32 %5, %6
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i32
  %10 = trunc i32 %9 to i8
  ret i8 %10
}

; Function Attrs:  nounwind  uwtable
define dso_local zeroext i8 @even(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = call zeroext i8 @divides(i32 noundef 2, i32 noundef %3)
  ret i8 %4
}

; Function Attrs:  nounwind  uwtable
define dso_local zeroext i8 @prime(i32 noundef %0) #0 {
  %2 = alloca i8, align 1
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  %5 = load i32, ptr %3, align 4
  %6 = call zeroext i8 @even(i32 noundef %5)
  %7 = icmp ne i8 %6, 0
  br i1 %7, label %8, label %13

8:                                                ; preds = %1
  %9 = load i32, ptr %3, align 4
  %10 = icmp eq i32 %9, 2
  %11 = zext i1 %10 to i32
  %12 = trunc i32 %11 to i8
  store i8 %12, ptr %2, align 1
  br label %35

13:                                               ; preds = %1
  store i32 3, ptr %4, align 4
  br label %14

14:                                               ; preds = %27, %13
  %15 = load i32, ptr %4, align 4
  %16 = load i32, ptr %4, align 4
  %17 = mul i32 %15, %16
  %18 = load i32, ptr %3, align 4
  %19 = icmp ule i32 %17, %18
  br i1 %19, label %20, label %30

20:                                               ; preds = %14
  %21 = load i32, ptr %4, align 4
  %22 = load i32, ptr %3, align 4
  %23 = call zeroext i8 @divides(i32 noundef %21, i32 noundef %22)
  %24 = icmp ne i8 %23, 0
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  store i8 0, ptr %2, align 1
  br label %35

26:                                               ; preds = %20
  br label %27

27:                                               ; preds = %26
  %28 = load i32, ptr %4, align 4
  %29 = add i32 %28, 2
  store i32 %29, ptr %4, align 4
  br label %14, !llvm.loop !6

30:                                               ; preds = %14
  %31 = load i32, ptr %3, align 4
  %32 = icmp ugt i32 %31, 1
  %33 = zext i1 %32 to i32
  %34 = trunc i32 %33 to i8
  store i8 %34, ptr %2, align 1
  br label %35

35:                                               ; preds = %30, %25, %8
  %36 = load i8, ptr %2, align 1
  ret i8 %36
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 513239, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = call zeroext i8 @prime(i32 noundef %3)
  ret i32 0
}

attributes #0 = {  nounwind  uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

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
