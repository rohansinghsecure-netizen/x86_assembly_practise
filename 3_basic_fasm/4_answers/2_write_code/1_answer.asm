;	1.  Write a program that receives two numbers a,b and calculates their integral
;		average.


format PE console
entry start

include 'win32a.inc'
section '.text' code readable executable

start:
    call read_hex ;Read a number and store it in eax
    mov ebx, eax ; Move the first number to ebx for later use

    call read_hex ;Read a number and store it in eax
    add ebx, eax ; Add the second number to the first number in ebx
    
    xor edx, edx ; Clear edx for division
    mov eax, ebx ; Move the sum to eax for division

    mov ecx, 2 ; We want to divide by 2 to get the average
    idiv ecx ; Divide eax by 2, result in eax
    call print_eax ; Print the average

    push 0
    call [ExitProcess]
include 'training.inc'
