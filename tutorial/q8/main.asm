.section .data
  table1: 
        # First 5 elements (low, high pairs)
        .quad 0x0001, 0x0000      # element1
        .quad 0x00F0, 0x0000      # element2
        .quad 0x0100, 0x0000      # element3
        .quad 0xFFFF, 0x0000      # element4
        .quad 0xFFFFFFFF, 0x0000  # element5
        # Next 5 elements
        .quad 0x0001, 0x0001      # element6
        .quad 0x00F0, 0x00F0      # element7
        .quad 0x0100, 0x0100      # element8
        .quad 0xFFFF, 0xFFFF      # element9
        .quad 0xFFFFFFFF, 0xFFFFFFFF # element10

  table2: 
        # First 5 elements (low, high pairs)
        .quad 0x0001, 0x0000      # element1
        .quad 0x0010, 0x0000      # element2
        .quad 0x0100, 0x0000      # element3
        .quad 0x0001, 0x0000      # element4
        .quad 0x00000001, 0x0000  # element5
        # Next 5 elements
        .quad 0x0001, 0x0000      # element6
        .quad 0x0010, 0x0000      # element7
        .quad 0x0100, 0x0000      # element8
        .quad 0x0001, 0x0000      # element9
        .quad 0x00000001, 0x0000  # element10

format: .asciz "The val is: %ld (0x%lx)\n"

.section .bss
  .lcomm dest, 160        # 10 elements * 16 bytes = 160

.section .text
.globl _start

_start:
    lea table1(%rip), %rsi
    lea table2(%rip), %rbx
    lea dest(%rip), %rdi
    mov $10, %rcx
next:
    mov (%rsi), %rax
    sub (%rbx), %rax
    mov %rax, (%rdi) # NOTE lower
    call display #lower

    add $8,%rbx
    add $8,%rdi
    add $8,%rsi #note to higher

    mov (%rsi), %rax
    sbb (%rbx),%rax
    mov %rax, (%rdi)
    call display #upper

    add $8,%rbx
    add $8,%rdi
    add $8,%rsi #note to higher

    loop next

    mov $60, %rax        # sys_exit
    xor %rdi, %rdi       # exit code 0
    syscall

display:
    push %rbp 
    push %rsi
    push %rdi
    push %rax 
    push %rbx  
    push %rcx   
    push %rdx    
    
    mov %rax, %rsi
    lea format(%rip), %rdi 
    xor %eax, %eax
    call printf
    
    pop %rdx
    pop %rcx
    pop %rbx
    pop %rax
    pop %rdi
    pop %rsi
    pop %rbp
    
    ret
