.section .data
    table1:  .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
    table2:  .quad 0x25, 0x30, 0x44, 0x12, 0x78 
            .quad 0x56, 0x89, 0x23, 0x67, 0x40
    counter: .quad 10
    format: .asciz "The val is: %ld\n"
    newline: .asciz "\n"

.section .bss
    dest: .space 80

.section .text
.globl _start
.extern printf
.extern fflush

_start:
    lea table1(%rip), %rsi
    lea table2(%rip), %rbx
    lea dest(%rip), %rdi
    mov $10, %rcx
    
next:
    mov (%rsi), %rax      
    mov (%rbx), %rdx     
    cmp %rdx, %rax
    jng skip 

    mov %rax, (%rdi)    
    call display       

skip:
    add $8, %rsi
    add $8, %rbx
    add $8, %rdi
    loop next

    # Flush stdout to ensure output appears
    movq $0, %rdi     
    call fflush

    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code 0
    int $0x80

display:
  push %rbp
  mov %rsp, %rbp
  
  push %rax          
  push %rsi
  push %rdi
  push %rcx

  mov %rax, %rsi    
  lea format(%rip), %rdi 
  xor %eax, %eax    
  call printf

  pop %rcx
  pop %rdi
  pop %rsi
  pop %rax
  
  mov %rbp, %rsp
  pop %rbp
  ret
