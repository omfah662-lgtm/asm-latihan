section .data
	inputNama db "masukkan nama kamu: "
	lInputNama equ $-inputNama
	result db "nama anda adalah: "
	lResult equ $-result

section .bss
	num resb 16

section .text
	global _start

_start:
	mov eax, 4
	mov ebx, 1
	mov ecx, inputNama
	mov edx, lInputNama
	int 0x80

	;read
	mov eax, 3
	mov ebx, 2
	mov ecx, num
	mov edx, 16
	int 0x80

	;result
	mov eax, 4
	mov ebx, 1
	mov ecx, result
	mov edx, lResult
	int 0x80

	;output inputan user
	mov eax, 4
	mov ebx, 1
	mov ecx, num
	mov edx, 16
	int 0x80

;exiting sys
	mov eax, 1
	mov ebx, 0
	int 0x80
