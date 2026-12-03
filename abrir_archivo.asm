global _start
extern print_str
section .data
    nl db "\n"
    msg db "No se pudo abrir"
section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 4
    mov eax, [ebp+4]
    cmp eax, 2
    jge .abrir_archivo
    push msg
    call print_str
    add esp, 4

.abrir_archivo:
    mov eax, 5
    mov ebx, [ebp+8]
    mov ecx, 0
    mov edx, 0
    cmp eax, 0
    int 0x80

