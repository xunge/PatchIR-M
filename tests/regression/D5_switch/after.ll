define i32 @f(i32 %x, i1 %c) {
entry:
  switch i32 %x, label %left [ i32 2, label %right ]
left:
  ret i32 %x
right:
  ret i32 2
}
