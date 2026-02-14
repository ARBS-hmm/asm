.section .data
msg:    .asciz "Hello, World!\n"

.section .text
.globl main

main:
    movl $4, %eax        # sys_write
    movl $1, %ebx        # file descriptor: stdout
    movl $msg, %ecx      # message address
    movl $14, %edx       # message length
    int $0x80            # kernel interrupt

    # Exit system call
    movl $1, %eax        # sys_exit
    movl $0, %ebx        # exit code 0
    int $0x80
