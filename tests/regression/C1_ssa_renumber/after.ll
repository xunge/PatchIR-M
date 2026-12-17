define i32 @f(i32 %arg, i1 %c) {
entry:
  %renamed = add i32 %arg, 1
  ret i32 %renamed
}
