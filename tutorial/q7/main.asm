.section .data
    table1:  .quad 0x0001, 0x00F0, 0x0100, 0xFFFF, 0xFFFFFFFF
             .quad 0x0001, 0x00F0, 0x0100, 0xFFFF, 0xFFFFFFFF
    table2:  .quad 0x0001, 0x0010, 0x0100, 0x0001, 0x00000001
             .quad 0x0001, 0x0010, 0x0100, 0x0001, 0x00000001
    format: .asciz "The val is: %ld (0x%lx)\n"

.section .bss
  .lcomm dest, 80

.section .text
.globl _start

_start:
    lea table1(%rip), %rsi
    lea table2(%rip), %rbx
    lea dest(%rip), %rdi
    mov $5, %rcx
next:
    mov (%rsi), %rax

    add (%rbx), %rax
    add $8, %rdi
    add $8, %rbx
    add $8, %rsi #CURRENT HIGH

    mov (%rsi), %rax
    adc (%rbx), %rax 
    cmp $0x00ff, %rax
    jg store
    mov $0, (%rdi)
    jmp exit
store:
    mov %rax, (%rdi)
    call display

    sub $8, %rdi #NOTE 2 PASS
    sub $8, %rbx #CURRENT LOW
    sub $8, %rsi

    mov (%rsi), %rax
    add (%rbx), %rax
    mov %rax, (%rdi)
    call display
    add $8, %rdi
    add $8, %rbx
    add $8, %rsi # CURRENT high
exit:
    add $8, %rdi
    add $8, %rbx
    add $8, %rsi # NEXT LOWER shift
    loop next

    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code
    int $0x80

display:
    # Push 7 registers (odd number) to get 16-byte alignment
    push %rsi           # +16 from return address (aligned)
    push %rdi           # +24 (not aligned)  
    push %rax           # +32 (aligned)
    push %rbx           # +40 (not aligned)
    push %rcx           # +48 (aligned)
    push %rdx           # +56 (not aligned)
    push %r11           # +64 (aligned!) - 64 mod 16 = 0
    
    mov %rax, %rsi
    lea format(%rip), %rdi
    xor %eax, %eax
    call printf
    
    pop %r11
    pop %rdx
    pop %rcx
    pop %rbx
    pop %rax
    pop %rdi
    pop %rsi
    
    ret
