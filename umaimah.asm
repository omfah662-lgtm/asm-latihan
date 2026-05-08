section .data
	namaSaya db "umaimah"
	lNamaSaya equ $-namaSaya

section .text
        global _start
_start: ;32bit x86 arch
        mov eax, 4    			; sys_write
        mov ebx, 1			; std_out
	mov ecx, namaSaya		; call var
	mov edx, lNamaSaya		; call length of var
        int 0x80      			; trigger sys

        ;exiting system
        mov eax, 1
	mov ebx, 0
        int 0x80

section .bss
