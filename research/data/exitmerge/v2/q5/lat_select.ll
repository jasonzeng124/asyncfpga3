declare i32 @ext(i32)

define i32 @lat_select(i32 %n, ptr %a, i32 %x) {
entry:
  br label %H

H:
  %i = phi i32 [ 0, %entry ], [ %in, %T ]
  %p = getelementptr inbounds i32, ptr %a, i32 %i
  %v = load i32, ptr %p, align 4
  %f = icmp eq i32 %v, %x
  br i1 %f, label %E, label %T

T:
  %in = add nsw i32 %i, 1
  %s1 = add i32 %in, 1
  %w = icmp ugt i32 %in, 30
  %s2 = select i1 %f, i32 0, i32 %s1
  %u = select i1 %w, i32 %s2, i32 %in
  %c = icmp slt i32 %u, %n
  br i1 %c, label %H, label %E

E:
  %r = phi i32 [ %i, %H ], [ -1, %T ]
  ret i32 %r
}
