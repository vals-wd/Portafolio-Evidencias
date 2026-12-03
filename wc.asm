global _start

section .data
    msg1 db "Error fatal: falta de argumentos", 10, 0
    msg2 db "Error: No se pudo abrir el archivo", 10, 0
    msg3 db "Error al leer el archivo", 10, 0
    lbl_lines db "Lineas: ", 0
    lbl_words db "Palabras: ", 0
    lbl_chars db "Caracteres: ", 0
    nl db 10, 0

section .bss
    word_count resd 1
    chars resd 1
    lines resd 1
    in_word resb 1
    num_buf resb 12

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 6
    mov byte [ebp-6], 0
    mov dword [lines], 0
    mov dword [chars], 0
    mov dword [word_count], 0
    mov byte [in_word], 0

    cmp dword [ebp+4], 2
    jl .error_1

    mov eax, 5
    mov ebx, [ebp+12]
    mov ecx, 0
    int 0x80
    mov [ebp-4], eax
    test eax, eax
    js .error_apertura

ciclo_lectura:
    mov eax, 3
    mov ebx, [ebp-4]
    lea ecx, [ebp-5]
    mov edx, 1
    int 0x80

    test eax, eax
    js .error_lectura
    je .fin_ciclo_lectura

    inc dword [chars]

    movzx eax, byte [ebp-5]
    cmp eax, 10
    je .salto_linea
    cmp eax, 32
    je .espacio
    cmp eax, 9
    je .espacio

    cmp byte [in_word], 0
    jne ciclo_lectura
    mov byte [in_word], 1
    inc dword [word_count]
    jmp ciclo_lectura

.espacio:
    mov byte [in_word], 0
    jmp ciclo_lectura

.salto_linea:
    inc dword [lines]
    mov byte [in_word], 0
    jmp ciclo_lectura

.error_lectura:
    push msg3
    call print_str
    add esp, 4
    jmp .cerrar_archivo

.fin_ciclo_lectura:
    push lbl_lines
    call print_str
    add esp, 4
    push dword [lines]
    call print_int
    add esp, 4
    push nl
    call print_str
    add esp, 4

    push lbl_words
    call print_str
    add esp, 4
    push dword [word_count]
    call print_int
    add esp, 4
    push nl
    call print_str
    add esp, 4

    push lbl_chars
    call print_str
    add esp, 4
    push dword [chars]
    call print_int
    add esp, 4
    push nl
    call print_str
    add esp, 4

.cerrar_archivo:
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80
    jmp .salir

.error_apertura:
    push msg2
    call print_str
    add esp, 4
    push dword [ebp+12]
    call print_str
    add esp, 4
    push nl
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

print_str:
    push ebp
    mov ebp, esp
    push ebx
    push ecx
    push edx
    mov ecx, [ebp+8]
    xor edx, edx
.len_loop:
    cmp byte [ecx+edx], 0
    je .do_write
    inc edx
    jmp .len_loop
.do_write:
    mov eax, 4
    mov ebx, 1
    int 0x80
    pop edx
    pop ecx
    pop ebx
    pop ebp
    ret

print_int:
    push ebp
    mov ebp, esp
    push ebx
    push ecx
    push edx
    mov eax, [ebp+8]
    mov ecx, num_buf + 11
    mov byte [ecx], 0
    mov ebx, 10
.div_loop:
    xor edx, edx
    div ebx
    add dl, '0'
    dec ecx
    mov [ecx], dl
    test eax, eax
    jnz .div_loop
    push ecx
    call print_str
    add esp, 4
    pop edx
    pop ecx
    pop ebx
    pop ebp
    ret
