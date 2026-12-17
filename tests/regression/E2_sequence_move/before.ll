define i32 @f(i32 %x, i1 %c) {
entry:
  %a = add i32 %x, 1
  %b = mul i32 %a, 2
  br label %tail
tail:
  ret i32 %b
}
