.section .data
    # Your initialized data here
    # Example: msg: .asciz "Hello\n"

.section .bss
    # Your uninitialized data here
    # Example: buffer: .space 100

.section .text
.globl _start

_start:
    mov %bl , %al # b to a
    mov $0x25, %al
    lea $0x25, %rsi

    mov $0x9050, %al # LDA
    mov %al, $0x9050 #sta
    mov $0x9050, %ax #lhld
    mov %ax, $0x9050

    xchg %rsi %rdi # data segment CD

    add %al, %bl #al to bl
    sub %al, %bl #al from bl
    sui $0x30, %al #sui #NOTE what is the 0x?
    inc %ax
    dec %bx
    inc %rsi # H NOTE r prefix meaning
    dec %rdi # D

    and %bl, %al
    and $0xF0, %al
    or $0xF0, %bl
    xor $0xF0, %al
    not %al

    # Exit program
    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code
    int $0x80

