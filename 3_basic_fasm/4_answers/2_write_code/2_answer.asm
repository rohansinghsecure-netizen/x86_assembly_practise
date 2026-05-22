; 	2.  Write a program that receives a number x as input, and outputs to the
;    	console the following values: x+1, x^2 , x^3, one after another.

format PE console
entry start

include 'win32a.inc'
section '.text' code readable executable

start:
	call read_hex;
	mov ebx, eax; Store the input number in ebx for later use

	; Calculate x + 1
	mov eax, ebx; Move x to eax
	add eax, 1; Calculate x + 1
	call print_eax; Print x + 1

	; Calculate x^2
	mov eax, ebx; Move x to eax
	mul ebx; Calculate x * x (x^2)
	call print_eax; Print x^2

	; Calculate x^3
	mov eax, ebx; Move x to eax
	mul ebx; Calculate x * x (x^2)
	mul ebx; Calculate x^2 * x (x^3)
	call print_eax; Print x^3

	push 0
	call [ExitProcess]
include 'training.inc'