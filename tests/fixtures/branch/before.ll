define i32 @choose(i1 %cond) {
entry:
  br i1 %cond, label %left, label %right
left:
  ret i32 1
right:
  ret i32 0
}
