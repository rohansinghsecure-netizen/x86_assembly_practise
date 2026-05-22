; 1.  Write a program that receives two numbers a,b and calculates their integral
;     average.


format PE console

entry start
include 'win32a.inc'

section '.text' code readable executable

start:
    call read_hex;
    mov ebx,eax; store first input in EBX

    call read_hex;
    add eax,ebx; sum both inputs in EAX

    ;For division, we need to clear EDX and divide the sum by 2
    xor edx,edx; Clear EDX for division
    mov ecx,2; divisor

    idiv ecx; EAX now contains the quotient of the division
    call print_eax;


;Exit the process
push 0  
call [ExitProcess]
include 'training.inc'