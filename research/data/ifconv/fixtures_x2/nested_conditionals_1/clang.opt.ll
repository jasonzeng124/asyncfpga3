; ModuleID = '/tmp/bot/tmp/ifconv/fe_ifconv_jqldyyw2/out.ll'
source_filename = "build/frontend/nested_conditionals_1/comp/nested_conditionals_1.c"

@.str = private unnamed_addr constant [4 x i8] c"[2]\00", align 1
@.str.1 = private unnamed_addr constant [6 x i8] c"start\00", align 1
@.str.2 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.3 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.str.4 = private unnamed_addr constant [4 x i8] c"end\00", align 1

; Function Attrs: nounwind uwtable
define dso_local void @nested_conditionals_1(ptr noundef %bdci.0, i32 noundef %bdci.1) #0 {
bdci.2:
  br label %bdci.3

bdci.3:                                           ; preds = %bdci.3, %bdci.2
  %.012 = phi i32 [ 0, %bdci.2 ], [ %bdci.23, %bdci.3 ]
  %bdci.4 = zext i32 %.012 to i64
  %bdci.5 = getelementptr inbounds i32, ptr %bdci.0, i64 %bdci.4
  %bdci.6 = load i32, ptr %bdci.5, align 4
  %bdci.7 = call i32 @__dyn_predict_i(i32 noundef %bdci.6, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, i32 noundef 0, ptr noundef nonnull @.str.2) #2
  %bdci.8 = add nsw i32 %bdci.7, 2
  %bdci.9 = icmp sgt i32 %bdci.7, 8
  %bdci.11 = icmp sgt i32 %bdci.1, 5
  %bdci.12 = shl nsw i32 %bdci.8, 1
  %bdci.13 = add nsw i32 %bdci.8, %bdci.1
  %.0 = select i1 %bdci.11, i32 %bdci.12, i32 %bdci.13
  %bdci.15 = icmp eq i32 %bdci.1, 0
  %bdci.16 = add nsw i32 %bdci.7, -1
  %bdci.17 = mul nsw i32 %bdci.8, %bdci.1
  %.1 = select i1 %bdci.15, i32 %bdci.16, i32 %bdci.17
  %.2 = select i1 %bdci.9, i32 %.0, i32 %.1
  %bdci.19 = add nsw i32 %.2, 3
  %bdci.20 = call i32 @__dyn_predict_i(i32 noundef %bdci.19, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, i32 noundef 0, ptr noundef nonnull @.str.3) #2
  %bdci.21 = zext i32 %.012 to i64
  %bdci.22 = getelementptr inbounds i32, ptr %bdci.0, i64 %bdci.21
  store i32 %bdci.20, ptr %bdci.22, align 4
  %bdci.23 = add nuw nsw i32 %.012, 1
  %bdci.24 = icmp ult i32 %bdci.23, 100
  br i1 %bdci.24, label %bdci.3, label %bdci.25, !llvm.loop !6

bdci.25:                                          ; preds = %bdci.3
  ret void
}

; Function Attrs: noduplicate
declare i32 @__dyn_predict_i(i32 noundef, ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [100 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %5, %2 ]
  %3 = zext i32 %.01 to i64
  %4 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %3
  store i32 10, ptr %4, align 4
  %5 = add nuw nsw i32 %.01, 1
  %6 = icmp ult i32 %5, 100
  br i1 %6, label %2, label %7, !llvm.loop !8

7:                                                ; preds = %2
  call void @nested_conditionals_1(ptr noundef nonnull %1, i32 noundef 7)
  ret i32 0
}

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { noduplicate "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noduplicate nounwind }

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
