%define newline 0xA
%define nullterm 0

%macro BOTTLES_OF_BEER 1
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

%macro EXIT 1
	mov rdi, %1
	mov rax, 60
	syscall
%endmacro
