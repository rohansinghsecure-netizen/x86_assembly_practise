;	0.  Write a program the receives three numbers and sums those three numbers.
;		Then output the result.

include 'win32a.inc'

format PE console

entry start

section '.text' code readable executable

start:
	call read_hex
	mov edx, eax ;store the first number in edx

	call read_hex
	add edx, eax ; add the second number to edx

	call read_hex
	add edx, eax ; add the third number to edx

	mov eax, edx ; move the result to eax for printing
	call print_eax ; print the result

	; Exit the process:
	push 0
	call [ExitProcess]

include 'training.inc'