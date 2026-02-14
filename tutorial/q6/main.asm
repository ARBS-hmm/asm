 .section .data
    table1:  .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
            .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
    table2:  .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
            .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
    counter: .quad 20
    format: .asciz "The val is: %ld\n"  

.section .bss
  dest: .space 160

.section .text
.globl _start

_start:
    lea table1(%rip), %rsi
    lea table2(%rip), %rbx
    lea dest(%rip), %rdi
    mov $0, %rax
    mov $10, %rcx
    mov $0, %rdx
next:
    mov (%rsi), %rax
    add (%rbx), %rax
    jnc skip1
    inc %rdx
skip1:
    mov %rax, (%rdi)
    add $8, %rdi
    add $8, %rsi
    add $8, %rbx

    mov (%rsi),%rax
    adc (%rbx),%rax
    mov %rax, (%rdi)
    
    add $8, %rdi
    add $8, %rsi
    add $8, %rbx

    loop next

    mov $10, %rcx
    lea dest(%rip), %rdi
displayloop:
    mov (%rdi), %rax
    call display
    add $8, %rdi

    mov (%rdi), %rax
    call display
    add $8, %rdi

    loop displayloop

    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code
    int $0x80

 display:
  push %rdi
  push %rcx
  push %rdx
  push %rsi
  mov %rax, %rsi
  lea format(%rip), %rdi
  xor %eax, %eax
  call printf
  pop %rsi
  pop %rdx
  pop %rcx
  pop %rdi
  ret
