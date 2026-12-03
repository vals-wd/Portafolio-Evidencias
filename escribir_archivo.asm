global _start
    msg1 db "Error fatal: falta de argumentos", 10, 0
    msg2 db "Error: No se pudo abrir el archivo", 0
    nombre db "printf('nombre')"
    len equ $-nombre

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 6
    mov byte [ebp-6], 0
    cmp dword [ebp+4], 2
    jl .error_1
    mov eax, 5
    mov ebx, [ebp+12]
    mov ecx, 3
    int 0x80
    mov [ebp-4], eax
    test eax, eax
    js .error_apertura
ciclo_escritura:
    mov eax, 4
    mov ebx, [ebp-4]
    mov ecx, nombre
    mov edx, len
    int 0x80
    test eax, eax
    js .error_lectura
    jz .fin_ciclo_escritura
    lea ebp, [ebp-5]
    push ebx
    call print_str
    add esp, 4
    jmp ciclo_lectura
.error_lectura:
.fin_ciclo_escritura:
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80
    jmp .salir
.error_apertura:
    push msg2
    call print_str
    add esp, 4
    push [ebp+12]
    call print_str
    add esp, 4
    jmp .salir
.error_1:
    push msg1
    call print_str
    add esp, 4
.salir:
    add esp, 6
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
