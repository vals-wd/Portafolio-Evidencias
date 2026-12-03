global str_rev
extern str_len

section .text

str_rev:
	push ebp
	mov ebp, esp
	push ebx
	push esi
	sub esp, 8
	push dword [ebp+8]
	call str_len
	add esp, 4
	cmp eax, 1
	jle .end
	mov dword [ebp-12], 0
	dec eax
	mov [ebp-16], eax
	mov esi, [ebp+8]
.start:
	mov eax, [ebp-12]
	mov ebx, [ebp-16]
	cmp eax, ebx
	jge .end
	mov cl, [esi+eax]
	mov ch, [esi+ebx]
	mov [esi+eax], ch
	mov [esi+ebx], cl
	inc dword [ebp-12]
	dec dword [ebp-16]
	jmp .start
.end:
	add esp, 8
	pop esi
	pop ebx
	mov esp, ebp
	pop ebp
	ret