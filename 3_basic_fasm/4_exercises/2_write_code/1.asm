; 1.  Write a program that receives two numbers a,b and calculates their integral
;     average.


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

    ;Currently there sum is stored in EBP, we need to divide it by 2 to get the average,so for dividing by 2 we can just right shift the value by 1 bit
    shr ebp,1; Right shift EBP by 1 bit to divide by 2

    mov eax,ebp; Move the average value from EBP to EAX
    call print_eax; Print the average value

;Exit the process
push 0  
call [ExitProcess]
include 'training.inc'