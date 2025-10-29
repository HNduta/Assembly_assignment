section .text
    global factorial   ; make function visible to C

factorial:
    ; input: integer in edi
    ; output: factorial in eax

    mov eax, 1
    mov ecx, edi

loop_factorial:
    test ecx, ecx
    jz done
    imul eax, ecx
    dec ecx
    jmp loop_factorial

done:
    ret
