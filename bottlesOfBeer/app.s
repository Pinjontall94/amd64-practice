global _start
default abs				; default to absolute addressing
extern printf

%include "include.s"

section .text
_start:	
	lea rax, [bottles]		; rax <- *bottles
	mov byte [rax], 99		; *bottles = 99
	BOTTLES_OF_BEER [bottles]	; bottles_of_beer(bottles)

	EXIT 0

section .bss
bottles:	resb 1	; byte bottles[1]
section .rodata
fmt:	db '%d bottles of beer on the wall', newline, nullterm
fmt2:	db '%d bottles of beer', newline, nullterm
fmt3:	db 'you take one down, pass it around, ', newline, nullterm
