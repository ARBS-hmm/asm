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
    mov (%rsi), %rax
    cmp $0, %rax
    js skip
    
    mov %rax, (%rdi)        # Store to dest
    mov %rax, %rbx           # Save value in RBX for display (ADD THIS LINE)
    call display            # Call display
    
skip:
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
    push %rbx               # Save RBX
    push %rcx
    
    mov %rbx, %rsi          # Use saved value from RBX
    lea format(%rip), %rdi
    call printf
    
    pop %rcx
    pop %rbx                # Restore in reverse order
    pop %rdi
    pop %rsi
    pop %rax
    ret
