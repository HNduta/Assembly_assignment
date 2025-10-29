; Adds numbers from 25 down to 15
section .data
    result db 0

section .text
    global _start

_start:
    mov cx, 25      ; Start number
    mov ax, 0       ; Store sum here

loop_dec:
    add ax, cx
    dec cx
    cmp cx, 14
    jne loop_dec

    ; Exit program
    mov rax, 60
    xor rdi, rdi
    syscall
