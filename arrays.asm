;;manejo de arrays.
section .bss
	arr resd 5
section .text
	global _start
_start:
	
	push dword 5
	push arr
	call _f

	mov eax,1
	xor ebx,ebx
	int 0x80
	;;@param a,direccion de memoria de a[0]
	;;@param tam, el tamaño del arreglo
	;;@return no devuelve nada
	;;Argumentos
	;;[ebp+8] = a
	;;[ebp+12] = tam
_f:
	push ebp
	mov ebp,esp
	sub esp,[ebp+20]

	add esp,[ebp+12]
	mov esp,ebp
	pop ebp
	ret