;;str.len
global str_len
section .text
;@param str[ebp+8]
;@return len eax
str_len:
	push ebp
	mov ebp,esp
	push esi
	sub esp,4
	mov dword 0,[ebp-8]
	mov esi,[ebp+8]
.start:
	add esi,[ebp-8]
	cmp byte[esi]'\0'
	je .end
	inc dword[ebp-8]
	jmp .start
.end:
	mov eax,[ebp-8]
	add esp,4
	pop esi
	mov esp,ebp
	pop ebp
	ret