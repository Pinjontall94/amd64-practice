global _start

%define newline 10

%macro exit 1
	mov rdi, %1
	mov rax, 60
	syscall
%endmacro

%macro write 2
	mov rdx, %2	; arg3 int length
	mov rsi, %1	; arg2 char* msg
	mov rdi, 1	; arg1 int fd 1 aka stdout
	mov rax, 1	; syscall 4 aka write
	syscall		; fire syscall
%endmacro


section .text
_start: write msg, msg_len
_exit: exit 0	


section .bss ; uninit'd vars

section .rodata ; init'd vars
msg: db 'hello world!', newline	; ascii 10 = \n
msg_len: equ $-msg 		; $ = org at position
