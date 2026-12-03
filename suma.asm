;;suma
global _suma

section .text

_suma:
	push ebp
	mov ebp,esp
	add eax,ebx
	mov [ebp-4],eax
	mov [ebp-6],eax
	mov esp, ebp
	pop ebp
	ret