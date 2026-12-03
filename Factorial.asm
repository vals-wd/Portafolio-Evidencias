factorial:
    push ebp
    mov ebp, esp
    push ebx
    mov eax, [ebp+8]
    cmp eax, 0
    jne .rec
    mov eax, 1
    jmp .fin

.rec:
    mov ebx, eax
    dec eax
    push eax
    call factorial
    add esp, 4
    imul eax, ebx

.fin:
    pop ebx
    pop ebp
    ret
