;; @details: Evaluar si un número es primo
;; @brief
;; @param: n, número entero positivo
;; @return: true si el número es primo; false si no es primo
extern print_str
Es_Primo:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4

    mov dword [ebp+8], 1

    cmp dword [ebp+12], 1
    jg .l1
    mov dword [ebp+8], 0
    jmp .end

.l1:
    mov esi, 2

.l2:
    mov eax, [ebp+12]
    xor edx, edx
    mov ecx, 2
    div ecx

    cmp esi, eax
    jg .end

    mov eax, [ebp+12]
    xor edx, edx
    div esi

    cmp edx, 0
    jne .siguiente

    mov dword [ebp+8], 0
    jmp .end

.siguiente:
    inc esi
    jmp .l2

.end:
    add esp, 4
    pop esi
    mov esp, ebp
    pop ebp
    ret
