; 	3.  Write a program that receives two numbers a,b as input, and outputs the
;		remainder of dividing a by b.


format PE console
entry start

include 'win32a.inc'
section '.text' code readable executable


start:
	call read_hex ;Read a number and store it in eax
	mov edx,eax; Move the first number to edx for later use

	call read_hex ;Read a number and store it in eax
	mov ebx,eax; Move the second number to ebx for later use

	;Now perform division: a / b, remainder in edx
	mov eax, edx  ; dividend in eax
	xor edx, edx  ; clear edx for 64-bit dividend
	idiv ebx      ; divide edx:eax by ebx, remainder in edx
	mov eax, edx  ; move remainder to eax for output

	call print_eax ;Print the remainder

	push 0
	call [ExitProcess]

include 'training.inc'
