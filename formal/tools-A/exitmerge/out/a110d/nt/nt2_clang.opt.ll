define dso_local i32 @nt2(i32 noundef %0, i32 noundef %1) #0 {
  %3 = shl i32 %1, 3
  %4 = add i32 %0, %3
  br label %5

5:                                                ; preds = %16, %2
  %.014 = phi i32 [ %0, %2 ], [ %17, %16 ]
  %.0113 = phi i32 [ 0, %2 ], [ %18, %16 ]
  %6 = shl nuw i32 1, %.0113
  %7 = and i32 %.014, %6
  %.not = icmp eq i32 %7, 0
  br i1 %.not, label %11, label %8

8:                                                ; preds = %11, %5
  %.01.lcssa9 = phi i32 [ %.0113, %5 ], [ %13, %11 ]
  %.0.lcssa7 = phi i32 [ %.014, %5 ], [ %12, %11 ]
  %9 = shl nuw i32 1, %.01.lcssa9
  %10 = and i32 %9, %1
  %.not6 = icmp eq i32 %10, 0
  %. = select i1 %.not6, i32 24, i32 14
  %.10 = select i1 %.not6, i32 230, i32 130
  %.11 = select i1 %.not6, i32 2200, i32 1200
  %.12 = select i1 %.not6, i32 21000, i32 11000
  br label %.loopexit

11:                                               ; preds = %5
  %12 = add nsw i32 %.014, %1
  %13 = add nuw nsw i32 %.0113, 1
  %14 = shl nuw i32 1, %13
  %15 = and i32 %12, %14
  %.not.1 = icmp eq i32 %15, 0
  br i1 %.not.1, label %16, label %8

16:                                               ; preds = %11
  %17 = add nsw i32 %12, %1
  %18 = add nuw nsw i32 %.0113, 2
  %19 = icmp ult i32 %18, 8
  br i1 %19, label %5, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %16, %8
  %.08 = phi i32 [ %.0.lcssa7, %8 ], [ %4, %16 ]
  %.05 = phi i32 [ %., %8 ], [ 0, %16 ]
  %.04 = phi i32 [ %.10, %8 ], [ 0, %16 ]
  %.03 = phi i32 [ %.11, %8 ], [ 0, %16 ]
  %.02 = phi i32 [ %.12, %8 ], [ 0, %16 ]
  %20 = add nuw nsw i32 %.02, %.03
  %21 = add nuw nsw i32 %20, %.04
  %22 = add nuw nsw i32 %21, %.05
  %23 = add nsw i32 %22, %.08
  ret i32 %23
}
