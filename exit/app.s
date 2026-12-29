global _start
section .text
_start:
	mov rdi, 45h
	mov rax, 60
	syscall

section .bss
	; uninit'd variables

section .data
	; init'd variables
