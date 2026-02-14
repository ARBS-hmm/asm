.section .data
    source:  .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
    counter: .quad 10
    format: .asciz "The val is: %ld\n"

.section .bss
    dest: .space 80

.section .text
.globl _start
.extern printf

_start:
    lea source(%rip), %rsi
    lea dest(%rip), %rdi
    mov $10, %rcx
next:
    mov (%rsi), %rax #pointer NOTE brackets

    test $0x20, %rax
    jz fail
    test $0x08, %rax
    jnz fail
    call display 
fail: 
    add $8, %rsi
    add $8, %rdi
    loop next

    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code 0
    int $0x80

display:
  push %rax
  push %rsi
  push %rdi
  push %rcx
  push %rbx
  
  mov %rax, %rsi         # Move the value to print into %rsi (second argument)
  lea format(%rip), %rdi # First argument (format string)
  call printf

  pop %rbx
  pop %rcx
  pop %rdi
  pop %rsi
  pop %rax
  
  ret                    # Add ret to return from display function
