extern print_str
bubble_sort:
    push ebp
    mov ebp, esp
    push edi
    push esi
    push ebx

    mov ebx, [ebp+8]
    mov esi, 0

while1:
    mov edx, [ebp+12]
    dec edx
    cmp esi, edx
    jge end_w1

    mov edi, 0

while2:
    mov ecx, [ebp+12]
    dec ecx
    sub ecx, esi
    cmp edi, ecx
    jge end_w2

    mov eax, 4
    mul edi

    mov edx, [ebx+eax]
    cmp edx, [ebx+eax+4]
    jle end_cmp

    push ecx
    mov ecx, [ebx+eax+4]
    mov [ebx+eax], ecx
    mov [ebx+eax+4], edx
    pop ecx

end_cmp:
    inc edi
    jmp while2

end_w2:
    inc esi
    jmp while1

end_w1:
    pop ebx
    pop esi
    pop edi
    mov esp, ebp
    pop ebp
    ret
