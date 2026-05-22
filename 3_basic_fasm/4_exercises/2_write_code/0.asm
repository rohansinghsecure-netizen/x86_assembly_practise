; #0.  Write a program the receives three numbers and sums those three numbers.
; #    Then output the result.


format PE console

entry start 
include 'win32a.inc'

section '.text' code readable executable

start:
    call read_hex;
    mov ebx,eax; Moves the value of EAX to EBX temporarily 

    xor ebp,ebp; Clears the EBP register
    call read_hex;
    add ebp,eax;
    add ebp,ebx;

    call read_hex;
    add ebp,eax;

    mov eax,ebp;
    call print_eax;

;Exit the process
push 0
call [ExitProcess]
include 'training.inc'