import sys
# one test .ll per latch op: T computes %u = OP ..., then the bound test reads it
ops = {
 "add": "%u = add nsw i32 %in, 3", "sub": "%u = sub nuw i32 %in, 1", "mul": "%u = mul nsw i32 %in, %in",
 "shl": "%u = shl nuw i32 %in, 2", "lshr": "%u = lshr exact i32 %in, 1", "ashr": "%u = ashr i32 %in, 1",
 "and": "%u = and i32 %in, 255", "or": "%u = or disjoint i32 %in, 0", "xor": "%u = xor i32 %in, 1",
 "select": "%u = select i1 %f, i32 %in, i32 0", "zext": "%w = trunc i32 %in to i16\n  %u = zext i16 %w to i32",
 "sext": "%w = trunc i32 %in to i8\n  %u = sext i8 %w to i32", "icmp2": "%w = icmp ugt i32 %in, 3\n  %u = zext i1 %w to i32",
 "phi1": "%u = phi i32 [ %i, %H ]",
 # must be refused
 "udiv": "%u = udiv i32 %in, %n", "sdiv": "%u = sdiv i32 %in, %n", "urem": "%u = urem i32 %in, %n",
 "srem": "%u = srem i32 %in, %n", "load": "%q = getelementptr inbounds i32, ptr %a, i32 %in\n  %u = load i32, ptr %q, align 4",
 "gep": "%q = getelementptr i32, ptr %a, i32 %in\n  %u = ptrtoint ptr %q to i32", "call": "%u = call i32 @ext(i32 %in)",
 "store": "store i32 %in, ptr %a, align 4\n  %u = add i32 %in, 0", "freeze": "%u = freeze i32 %in",
 "fence": "fence seq_cst\n  %u = add i32 %in, 0", "phi2": None,
}
for name, body in ops.items():
    if name == "phi2":
        continue
    pre = ""
    if name == "phi1":   # the copy must come first in T
        tb = "  %u = phi i32 [ %i, %H ]\n  %in = add nsw i32 %i, 1"
    else:
        tb = "  %in = add nsw i32 %i, 1\n  " + body
    open("lat_%s.ll" % name, "w").write("""declare i32 @ext(i32)

define i32 @lat_%s(i32 %%n, ptr %%a, i32 %%x) {
entry:
  br label %%H

H:
  %%i = phi i32 [ 0, %%entry ], [ %%in, %%T ]
  %%p = getelementptr inbounds i32, ptr %%a, i32 %%i
  %%v = load i32, ptr %%p, align 4
  %%f = icmp eq i32 %%v, %%x
  br i1 %%f, label %%E, label %%T

T:
%s
  %%c = icmp slt i32 %%u, %%n
  br i1 %%c, label %%H, label %%E

E:
  %%r = phi i32 [ %%i, %%H ], [ -1, %%T ]
  ret i32 %%r
}
""" % (name, tb))
    print(name)
