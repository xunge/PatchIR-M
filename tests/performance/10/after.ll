define i32 @scale(i32 %x) {
entry:
  %v0 = add i32 %x, 1
  %v1 = add i32 %v0, 1
  %v2 = add i32 %v1, 1
  %v3 = add i32 %v2, 1
  %v4 = add i32 %v3, 1
  %v5 = add i32 %v4, 1
  %v6 = add i32 %v5, 1
  %v7 = add i32 %v6, 1
  %v8 = add i32 %v7, 1
  ret i32 %v8
}
