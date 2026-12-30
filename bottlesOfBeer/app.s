global _start
extern printf

%include "include.s"
section .text
_start:	
	lea rax, [bob]		; rax <- *bob
	mov byte [rax], 99	; *bob = 99
	bottles_of_beer [bob]	; bottles_of_beer(bob)

_exit:
	xor rdi, rdi
	mov rax, 60
	syscall

section .bss
bob:	db
section .rodata
fmt:	db '%d bottles of beer on the wall', newline, nullterm
fmt2:	db '%d bottles of beer', newline, nullterm
fmt3:	db 'you take one down, pass it around, ', newline, nullterm
flag: 	db "Marsha", 0

