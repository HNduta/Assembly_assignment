; Adds numbers from 15 to 25
section .data
    result db 0

section .text
    global _start

_start:
    mov cx, 15      ; Start number
    mov ax, 0       ; Store sum here

loop_add:
    add ax, cx
    inc cx
    cmp cx, 26      ; Loop until 25
    jne loop_add

    ; Exit program (Linux syscall)
    mov rax, 60
    xor rdi, rdi
    syscall
