global scan_str

section .text

scan_str:
	push ebp
	mov ebp,esp
	mov eax,3
	mov ebx,0
	mov ecx,[ebp+8]
	mov edx,[ebp+12]
	int 0x80
	mov esp,ebp
	pop ebp
	ret