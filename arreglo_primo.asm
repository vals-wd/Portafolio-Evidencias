extern es_Primo

push ebp
mov ebp, esp
push esi

mov esi, 0
mov eax, [ebp + 8]
.L1:
cmp esi, eax
jge .fin

mov ebx, [ebp + 12]
mov eax, [ebx + esi * 4]
push eax
call es_Primo
add esp, 4

cmp eax, 0
je .L2

mov ebx, [ebp + 12]
mov eax, [ebx + esi * 4]
push eax
call print_int
add esp, 4

.L2:
inc esi
jmp .L1

.fin:
pop esi
add esp, 4
mov esp, ebp
pop ebp
ret
