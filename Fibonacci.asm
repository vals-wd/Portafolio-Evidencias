extern print_str
Fibonacci:
    push ebp
    mov ebp, esp
    push ebx
    mov eax, [ebp+8]
    cmp eax, 0
    jne .if_2
    mov eax, 0
    jmp .fin

.if_2:
    cmp eax, 1
    jne .recursion
    mov eax, 1
    jmp .fin

.recursion:
    dec eax
    push eax
    call Fibonacci
    add esp, 4
    mov ebx, eax
    mov eax, [ebp+8]
    sub eax, 2
    push eax
    call Fibonacci
    add esp, 4
    add eax, ebx

.fin:
    pop ebx
    pop ebp
    ret
