define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %left, label %right
left:
  ret i32 %x
right:
  ret i32 2
}
