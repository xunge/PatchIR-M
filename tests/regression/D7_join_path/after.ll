define i32 @f(i32 %x, i1 %c) {
entry:
  br label %left
left:
  br label %right
right:
  ret i32 2
}
