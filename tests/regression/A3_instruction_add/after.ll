define i32 @f(i32 %x, i1 %c) {
entry:
  %a = add i32 %x, 1
  %unused = mul i32 %x, 7
  ret i32 %a
}
