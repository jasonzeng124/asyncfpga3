define i32 @sw(i32 %n, ptr %a, i32 %x, i32 %s) {
entry:
  switch i32 %s, label %pre [
    i32 7, label %E
  ]

pre:
  br label %H

H:
  %i = phi i32 [ 0, %pre ], [ %in, %T ]
  %p = getelementptr inbounds i32, ptr %a, i32 %i
  %v = load i32, ptr %p, align 4
  %f = icmp eq i32 %v, %x
  br i1 %f, label %E, label %T

T:
  %in = add nsw i32 %i, 1
  %c = icmp slt i32 %in, %n
  br i1 %c, label %H, label %E

E:
  %r = phi i32 [ 5, %H ], [ 5, %T ], [ 9, %entry ]
  ret i32 %r
}
