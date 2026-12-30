global _start
extern printf

%define newline 0xA
%define nullterm 0

%macro bottles_of_beer 1
	lea rdi, [fmt]		; rdi <- *fmt
	mov rsi, %1		; rsi <- %1
	xor rax, rax		; rax <- 0
	call printf		; printf(*fmt, rsi)
	lea rdi, [fmt2]
	mov rsi, %1
	call printf
	lea rdi, [fmt3]
	call printf
	lea rdi, [fmt]
	mov rsi, %1
	dec rsi
	call printf
%endmacro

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

