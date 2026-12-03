extern print_str
extern int_to_str
print_int:
    push ebp
    mov ebp, esp
    sub esp, 12

    mov eax, [ebp+8]
    lea edx, [ebp-12]
    push edx
    call int_to_str
    add esp, 4

    push edx
    call print_str
    add esp, 4

    mov esp, ebp
    pop ebp
    ret
