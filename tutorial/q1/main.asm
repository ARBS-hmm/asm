.section .data
    # Ten numbers at address we'll access via label
    table:  .quad 0x25, 0x30, 0x45, 0x12, 0x78
            .quad 0x56, 0x89, 0x23, 0x67, 0x41
    counter: .quad 10
    format: .asciz "The sum is: %ld\n"    # Format string for printf

.section .text
.globl _start
.extern printf      # Declare printf as external

_start:
    # Calculate sum
    lea table(%rip), %rsi
    mov counter, %rcx
    xor %rax, %rax

next:
    mov (%rsi), %rbx
    add %rbx, %rax
    add $8, %rsi
    loop next

    # Call printf(format, sum)
    mov %rax, %rsi              # Second argument: sum
    lea format(%rip), %rdi      # First argument: format string
    call printf

    # Exit
    mov $60, %rax               # sys_exit
    xor %rdi, %rdi
    syscall
