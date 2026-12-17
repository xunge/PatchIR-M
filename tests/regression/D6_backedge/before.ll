define i32 @f(i32 %x, i1 %c) {
entry:
  br label %head
head:
  br label %loop
loop:
  br i1 %c, label %loop, label %exit
exit:
  ret i32 %x
}
