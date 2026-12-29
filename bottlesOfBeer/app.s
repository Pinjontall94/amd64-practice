global _start
extern printf
extern exit

%define newline 0xA

section .text
_start:	
	lea rdi, [rel fmt]
	lea rsi, [rel flag]
	xor eax, eax
	call printf
	xor rdi, rdi
	call exit

section .bss
section .rodata
fmt:	db 'bona to vada, %s', newline
flag: db "Marsha", 0
